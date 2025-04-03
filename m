From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Merge "master-with-treewide-nixfmt" into haskell-updates
Date: Thu, 03 Apr 2025 21:42:07 +0000
Message-ID: <395864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395864
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#371032 currently has quite some merge conflicts after the treewide nixfmt run in #380990.

I tried to merge the current merge base of master and staging back into haskell-updates, but this isn't easy. The approaches in #395247 are targeting smaller branches and rebases, but not a merge of this size:
- The auto-rebase script doesn't apply here.
- The "mergetool" approach is currently buggy in terms of correctness (https://github.com/NixOS/nixfmt/pull/291), but with the number of conflicts in this case, it just hangs and never finishes, anyway.

Thus, I used a better approach: I wrote a [custom git merge driver](https://git-scm.com/docs/gitattributes#_defining_a_custom_merge_driver). This kicks in **before** the conflicts arise, runs nixfmt on all sides, then merges the files. The result is applied here.

The merge-driver consists of:
- Addition to `.git/config`:
  ```
  [merge "nixfmt"]
  	driver = ./merge-driver.sh %A %O %B -L %X -L %S -L %Y
  ```
- Addition to `.gitattributes`:
  ```
  *.nix merge=nixfmt
  ```
- `merge-driver.sh`:
  ```bash
  #!/usr/bin/env nix-shell
  #!nix-shell -i bash -p bash moreutils nixfmt-rfc-style
  set -euxo pipefail

  cat $1 | nixfmt | sponge $1
  cat $2 | nixfmt | sponge $2
  cat $3 | nixfmt | sponge $3

  git merge-file "$@"
  ```

This gave me zero merge conflicts, except for a true conflict in the release notes. I am quite confident in the result, but a second pair of eyes would be good.

---

Additionally, there is the question of how to deal with the auto-generated `hackage-packages.nix` file. I'm not sure whether that was explicitly discussed as part of the treewide formatting effort or just happened to be formatted, too.

Here, I took the pragmatic approach and added a `nixfmt` call to the script generating this file. (Can't currently test this, because the regeneration script has broken haskell dependencies on the branch currently.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/395864
base-commit: 646c26ebd028cf8a50d25d7c54f3f548708d4de2
