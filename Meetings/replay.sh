#!/bin/bash
# 議事録（Logs の中の .md）から、再生画面のデータ replay.js を作り直します。
# 使い方：本社のフォルダで  bash Meetings/replay.sh
# 読むのは Logs の中だけ、書くのは replay.js だけです。
cd "$(dirname "$0")" || exit 1
ls Logs/*.md >/dev/null 2>&1 || { echo "議事録がまだありません"; exit 1; }
{
  echo '// 会議の再生画面が読むデータです。/Meeting の最後に、秘書が議事録から作り直します。'
  echo 'window.MEETING_LOGS = `'
  for f in Logs/*.md; do sed 's/[\\`$]/\\&/g' "$f"; echo; done
  echo '`;'
} > replay.js
echo "再生画面のデータを作りました：$(ls Logs/*.md | wc -l | tr -d ' ')回分"
