From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ./maintainers/scripts/check-by-name.sh: delete broken -I argument
Date: Sat, 20 Jan 2024 05:06:02 +0000
Message-ID: <282226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282226
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running CI locally is broken becauses the `-I` argument:

- Clobbers $NIX_PATH
- Is wrong for two reasons:
  - Has too many `..` elements, relative to the script's location
  - Isn't relative to the script's location (as with *.nix files),     since shell scripts and POSIX in general interpret paths     relative to the current working directory, not the canonical     path of argv[0]
- Is inconsistent, since this script has symlinks pointing at it   from different depths in the repository

There is no way to set this flag statically in a way that will work everywhere.  The caller needs to use $NIX_PATH, or the script needs to take the `-I` value as an argument.

This commit deletes the static `-I` flag.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/282226
base-commit: 03f1db8cea9fe882e3159635fd583adf931a2eb7
