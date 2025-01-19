From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: Format `nixfmt` command prominently
Date: Sun, 19 Jan 2025 23:29:03 +0000
Message-ID: <373939.c2601066548@nixpkgs.nixlore.dev>
In-Reply-To: <373939@nixpkgs.nixlore.dev>
References: <373939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373939#issuecomment-2601066548
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> eventually, when all files have been formatted once.

In `nix` we use a [massive list of exclusions](https://github.com/NixOS/nix/blob/bcb92a5fa00463067701e7d7d9c5c41ce2bb7088/maintainers/flake-module.nix#L47) so that new files and moved or refactored files are formatted.

I'm trying this now. It requires the arguments from the formatting error to be passed to the new script:
```bash
#!/usr/bin/env bash

help='
Usage: format-commits <UPSTREAM> -- FILES...

Format the commits between the current branch and <UPSTREAM>.
'

parse_args() {
  while [ $# -gt 0 ]; do
    case "$1" in
      -h|--help)
        echo "$help"
        exit 0
        ;;
      --)
        shift
        break
        ;;
      *)
        break
        ;;
    esac
    shift
  done
  if [ $# -lt 2 ]; then
    echo "$help"
    exit 1
  fi
  upstream="$1"
  shift
  files=( "$@" )
}

get_commits() {
  git log --oneline "$merge_base"..HEAD -- ${files[@]}
}

checks() {
  if ! type nixfmt &>/dev/null; then
    echo "nixfmt is not on PATH. Try again in nix-shell or nix develop."
    exit 1
  fi
}

main() {
  parse_args "$@"
  # set -x

  checks

  merge_base=$(git merge-base HEAD "$upstream")

  echo "The merge base is $merge_base."

  commits=$(get_commits)

  if [ -z "$commits" ]; then
    echo "No commits to format."
    exit 0
  fi

  if [ -z "$files" ]; then
    echo "No files to format. Pass the files to format as arguments."
    exit 0
  fi

  echo "The commits between $upstream and HEAD will be formatted:"
  # This way git shows it in color
  get_commits

  read -p "Continue? [y/N] "

  if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo
    echo "Aborted."
    exit 1
  fi

  # FIXME: Add `--ignore-missing` to nixfmt
  # cp $(dirname ${BASH_SOURCE[0]})/format-commits-helper-optionally.sh /tmp/format-commits-helper-optionally.sh

  FILTER_BRANCH_SQUELCH_WARNING=1 \
  git filter-branch --tree-filter "/tmp/format-commits-helper-optionally.sh ${files[*]@Q}" "$merge_base"..HEAD

}

main "$@"

```
