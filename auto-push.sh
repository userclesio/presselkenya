#!/usr/bin/env bash
# Auto-commit and push script for /Users/macbook/Downloads/pressel
# Usage: ./auto-push.sh [interval_seconds]

set -u

INTERVAL="${1:-10}"
BRANCH="$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo main)"

echo "Monitorando alterações em $(pwd) (branch: $BRANCH) a cada ${INTERVAL}s..."
echo "Pressione Ctrl+C para parar."

while true; do
  if [ -n "$(git status --porcelain)" ]; then
    TIMESTAMP="$(date '+%Y-%m-%d %H:%M:%S')"
    echo "[$TIMESTAMP] Alterações detectadas. Fazendo commit e push..."

    git add -A
    if ! git diff --cached --quiet; then
      if git commit -m "auto: $TIMESTAMP"; then
        if git push -u origin "$BRANCH"; then
          echo "[$TIMESTAMP] Push concluído com sucesso."
        else
          echo "[$TIMESTAMP] Erro no push. Verifique autenticação ou conexão."
        fi
      fi
    fi
  fi

  sleep "$INTERVAL"
done
