From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Git output uncolored, unscrollable
Date: Thu, 28 Nov 2024 11:44:28 +0000
Message-ID: <359826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359826
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

If I `cd` into any project that has a Flake whose environment I activate with [`nix-direnv`](https://github.com/nix-community/nix-direnv), and I run `git log -p`, the output no longer shows any colors, nor is it scrollable. In other words, it seems to either not use `less` or `less` isn't configured properly.

This only happens in projects where the `nixpkgs` Flake input is up to date.

Here's one such example.

`.envrc`
```text
use flake

path_add PATH ./node_modules/typescript/bin
path_add PATH ./node_modules/.bin
```
Working `flake.lock`
```text
{
  "nodes": {
    "flake-utils": {
      "inputs": {
        "systems": "systems"
      },
      "locked": {
        "lastModified": 1726560853,
        "narHash": "sha256-X6rJYSESBVr3hBoH0WbKE5KvhPU5bloyZ2L4K60/fPQ=",
        "owner": "numtide",
        "repo": "flake-utils",
        "rev": "c1dfcf08411b08f6b8615f7d8971a2bfa81d5e8a",
        "type": "github"
      },
      "original": {
        "owner": "numtide",
        "repo": "flake-utils",
        "type": "github"
      }
    },
    "nixpkgs": {
      "locked": {
        "lastModified": 1728979988,
        "narHash": "sha256-GBJRnbFLDg0y7ridWJHAP4Nn7oss50/VNgqoXaf/RVk=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "7881fbfd2e3ed1dfa315fca889b2cfd94be39337",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixpkgs-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "flake-utils": "flake-utils",
        "nixpkgs": "nixpkgs"
      }
    },
    "systems": {
      "locked": {
        "lastModified": 1681028828,
        "narHash": "sha256-Vy1rq5AaRuLzOxct8nz4T6wlgyUR7zLU309k9mBC768=",
        "owner": "nix-systems",
        "repo": "default",
        "rev": "da67096a3b9bf56a91d16901293e51ba5b49a27e",
        "type": "github"
      },
      "original": {
        "owner": "nix-systems",
        "repo": "default",
        "type": "github"
      }
    }
  },
  "root": "root",
  "version": 7
}
```
Output of `git config --local -l`
```text
core.repositoryformatversion=0
core.filemode=true
core.bare=false
core.logallrefupdates=true
core.ignorecase=true
core.precomposeunicode=true
```
Output of `git config --global -l`
```text
push.default=simple
diff.algorithm=histogram
diff.colorwords=true
diff.colormoved=default
diff.noprefix=true
diff.wordregex=\w+|.
diff.lockb.binary=true
diff.lockb.textconv=/nix/store/0hxh6hmzkpg56l11vsnyb287jynhf5f4-bun-1.1.34/bin/bun
pull.rebase=true
merge.tool=nvimdiff1
merge.conflictstyle=zdiff3
mergetool.keepbackup=false
mergetool.nvimdiff1.hideresolved=true
mergetool.nvimdiff1.keepbackup=false
mergetool.nvimdiff1.prompt=false
alias.mt=mergetool
core.editor=nvim
core.excludesfile=~/.gitignore
filter.lfs.clean=git-lfs clean -- %f
filter.lfs.smudge=git-lfs smudge -- %f
filter.lfs.process=git-lfs filter-process
filter.lfs.required=true
url.git@github.com:.insteadof=https://github.com/
```
**Broken `nixpkgs` revision (not bisected)**
```diff
@@ -20,11 +20,11 @@
     },
     "nixpkgs": {
       "locked": {
-        "lastModified": 1728979988,
-        "narHash": "sha256-GBJRnbFLDg0y7ridWJHAP4Nn7oss50/VNgqoXaf/RVk=",
+        "lastModified": 1732617236,
+        "narHash": "sha256-PYkz6U0bSEaEB1al7O1XsqVNeSNS+s3NVclJw7YC43w=",
         "owner": "NixOS",
         "repo": "nixpkgs",
-        "rev": "7881fbfd2e3ed1dfa315fca889b2cfd94be39337",
+        "rev": "af51545ec9a44eadf3fe3547610a5cdd882bc34e",
         "type": "github"
       },
       "original": {
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. `nix flake update`
2. `git log -p`

## Expected behavior

Colored, scrollable output using `less`

## Metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `not found`
 ```
## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359826
