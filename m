From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] _1password-gui: Add passthru.updateScript
Date: Thu, 12 Jun 2025 08:14:07 +0000
Message-ID: <416072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416072
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace most of my maintainer work with two scripts, so r-ryantm can detect the changes and send the PRs.

### How do we detect new releases?
- For Linux updates we use Repology API to observe 1Password's Arch User Repository.
- For Darwin updates, 1Password for Mac 8's autoupdate feed URL.

### Known Issues:
- 1P's app-updates feed for Darwin betas move to the stable version once it gets released. This isn't a bug in update.sh, but an artifact from upstream.

### Known Unknowns:
- `update-sources.py` uses `nix store prefetch-url` to download artifacts to the store and get their hashes. I'm not certain if `nix-command` experimental feature is enabled for r-ryantm runner.

### Manual Testing:
It seems to work.
```
~nixpkgs% nix-shell ~nixpkgs/maintainers/scripts/update.nix --argstr package _1password-gui --argstr commit true --argstr skip-prompt true
this derivation will be built:
  /nix/store/qidwnfdsxkfrg0jnvbmr9lxgmxicv3iv-packages.json.drv
these 4 paths will be fetched (7.66 MiB download, 37.78 MiB unpacked):
  /nix/store/3bx3x52ypbdiw4mmnmhm4pqg6jcb9r0s-libgit2-1.9.1-lib
  /nix/store/0g0h3gbbybal9l6nkyr9r8pz0hngkmda-nix-2.28.3
  /nix/store/j6s32bfmddnx28xp216af8fj5s2dsglp-nix-2.28.3-dev
  /nix/store/90s45p0f4wh1k3s4ka74czsnx7cb4030-nix-2.28.3-man
copying path '/nix/store/90s45p0f4wh1k3s4ka74czsnx7cb4030-nix-2.28.3-man' from 'https://cache.nixos.org'...
building '/nix/store/qidwnfdsxkfrg0jnvbmr9lxgmxicv3iv-packages.json.drv'...
copying path '/nix/store/3bx3x52ypbdiw4mmnmhm4pqg6jcb9r0s-libgit2-1.9.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/0g0h3gbbybal9l6nkyr9r8pz0hngkmda-nix-2.28.3' from 'https://cache.nixos.org'...
copying path '/nix/store/j6s32bfmddnx28xp216af8fj5s2dsglp-nix-2.28.3-dev' from 'https://cache.nixos.org'...

Going to be running update for following packages:
 - 1password-8.10.78


Running update for:
Preparing worktree (new branch 'update-tmpsvh9jxuo')
Updating files: 100% (48237/48237), done.
HEAD is now at 092c80392e14 _1password-gui: Add passthru.updateScript
Enqueuing group of 1 packages
 - 1password-8.10.78: UPDATING ...
[_1password-gui_updateScript 87c8f4e91224] _1password-gui: 8.10.78 -> 8.10.80
 Date: Thu Jun 12 08:12:05 2025 +0000
 1 file changed, 10 insertions(+), 10 deletions(-)
Deleted branch update-tmpsvh9jxuo (was 87c8f4e91224).

Packages updated!
~nixpkgs% git show
commit 87c8f4e91224e2f858663c23f16bed27736d4ac6 (HEAD -> _1password-gui_updateScript)
Author: Berk D. Demir <bdd@mindcast.org>
Date:   Thu Jun 12 08:12:05 2025 +0000

    _1password-gui: 8.10.78 -> 8.10.80

diff --git a/pkgs/by-name/_1/_1password-gui/sources.json b/pkgs/by-name/_1/_1password-gui/sources.json
index 89962dc25dbe..a6c5c66f07bf 100644
--- a/pkgs/by-name/_1/_1password-gui/sources.json
+++ b/pkgs/by-name/_1/_1password-gui/sources.json
@@ -1,28 +1,28 @@
 {
   "stable": {
     "linux": {
-      "version": "8.10.78",
+      "version": "8.10.80",
       "sources": {
         "x86_64": {
-          "url": "https://downloads.1password.com/linux/tar/stable/x86_64/1password-8.10.78.x64.tar.gz",
-          "hash": "sha256-COmXSjbCetPsbm40OrWGVtULPheEgnHEO0ZcIgWaG1w="
+          "url": "https://downloads.1password.com/linux/tar/stable/x86_64/1password-8.10.80.x64.tar.gz",
+          "hash": "sha256-fxhLeeJzzbIhRZcrLnkBvrwAA+jzGeOhnmiH3ErlDTE="
         },
         "aarch64": {
-          "url": "https://downloads.1password.com/linux/tar/stable/aarch64/1password-8.10.78.arm64.tar.gz",
-          "hash": "sha256-diy7VhKRluSnVSR35Ogamf9RDHdqxSJifLOOYmMrJHE="
+          "url": "https://downloads.1password.com/linux/tar/stable/aarch64/1password-8.10.80.arm64.tar.gz",
+          "hash": "sha256-Ffr7Xow6ZMGE4Spf3QfDoSydR3OXasMpM3ttiiPup+Q="
         }
       }
     },
     "darwin": {
-      "version": "8.10.78",
+      "version": "8.10.80",
       "sources": {
         "x86_64": {
-          "url": "https://downloads.1password.com/mac/1Password-8.10.78-x86_64.zip",
-          "hash": "sha256-8fbjEc/Z0xCdXq/uHp4bQE5Js5hNLbVCRZxnepUdLUs="
+          "url": "https://downloads.1password.com/mac/1Password-8.10.80-x86_64.zip",
+          "hash": "sha256-4b7mocNt/H9xiai9E9pqT5LWNsRi6Skr+F1vctfmU3k="
         },
         "aarch64": {
-          "url": "https://downloads.1password.com/mac/1Password-8.10.78-aarch64.zip",
-          "hash": "sha256-x03dZ/eVrvFcbese1cBAvyJKwtWe6rOcgytn0OsEFDQ="
+          "url": "https://downloads.1password.com/mac/1Password-8.10.80-aarch64.zip",
+          "hash": "sha256-8PJq6VVTAMQWLP9rLwOhtK02KZckn7ps4evDPL6EvYs="
         }
       }
     }
~nixpkgs% nix-shell ~nixpkgs/maintainers/scripts/update.nix --argstr package _1password-gui-beta --argstr commit true --argstr skip-prompt true
this derivation will be built:
  /nix/store/dv1qdx3c58r5wb3imk6b7g7q5bi0nx69-packages.json.drv
building '/nix/store/dv1qdx3c58r5wb3imk6b7g7q5bi0nx69-packages.json.drv'...

Going to be running update for following packages:
 - 1password-8.10.80-18.BETA


Running update for:
Preparing worktree (new branch 'update-tmpy_j6x9gr')
Updating files: 100% (48237/48237), done.
HEAD is now at 87c8f4e91224 _1password-gui: 8.10.78 -> 8.10.80
Enqueuing group of 1 packages
 - 1password-8.10.80-18.BETA: UPDATING ...
[_1password-gui_updateScript 3f177977d5af] _1password-gui-beta: 8.10.80-18.BETA -> 8.10.82-27.BETA
 Date: Thu Jun 12 08:12:55 2025 +0000
 1 file changed, 10 insertions(+), 10 deletions(-)
Deleted branch update-tmpy_j6x9gr (was 3f177977d5af).

Packages updated!
~nixpkgs% git show
commit 3f177977d5af9e8c43d1742a824e4cfc7b6615ce (HEAD -> _1password-gui_updateScript)
Author: Berk D. Demir <bdd@mindcast.org>
Date:   Thu Jun 12 08:12:55 2025 +0000

    _1password-gui-beta: 8.10.80-18.BETA -> 8.10.82-27.BETA

diff --git a/pkgs/by-name/_1/_1password-gui/sources.json b/pkgs/by-name/_1/_1password-gui/sources.json
index a6c5c66f07bf..2946ddd7a3ed 100644
--- a/pkgs/by-name/_1/_1password-gui/sources.json
+++ b/pkgs/by-name/_1/_1password-gui/sources.json
@@ -29,28 +29,28 @@
   },
   "beta": {
     "linux": {
-      "version": "8.10.80-18.BETA",
+      "version": "8.10.82-27.BETA",
       "sources": {
         "x86_64": {
-          "url": "https://downloads.1password.com/linux/tar/beta/x86_64/1password-8.10.80-18.BETA.x64.tar.gz",
-          "hash": "sha256-X2Wu/dQQ7fv+tTAU2/70S38wL6WdJuc/DXWoiHZvSP4="
+          "url": "https://downloads.1password.com/linux/tar/beta/x86_64/1password-8.10.82-27.BETA.x64.tar.gz",
+          "hash": "sha256-6ncTm+rgEPGRwMquOCWH8sXin9CrjiHsUDLKo3CrLIM="
         },
         "aarch64": {
-          "url": "https://downloads.1password.com/linux/tar/beta/aarch64/1password-8.10.80-18.BETA.arm64.tar.gz",
-          "hash": "sha256-52aRg6QD/fKOzOHoG88q8VNJIizxnISFnpxek7bJ05w="
+          "url": "https://downloads.1password.com/linux/tar/beta/aarch64/1password-8.10.82-27.BETA.arm64.tar.gz",
+          "hash": "sha256-fRgTfZjQRrPbYUKIub+y9iYSBvsElN90ag0maPKTM2g="
         }
       }
     },
     "darwin": {
-      "version": "8.10.80-18.BETA",
+      "version": "8.10.82-27.BETA",
       "sources": {
         "x86_64": {
-          "url": "https://downloads.1password.com/mac/1Password-8.10.80-18.BETA-x86_64.zip",
-          "hash": "sha256-kUU+nm19DmdY8ZG6d+EJFQXcCy/BOauXh83suQLSvz0="
+          "url": "https://downloads.1password.com/mac/1Password-8.10.82-27.BETA-x86_64.zip",
+          "hash": "sha256-jCxzPxRvb7gjhDeZVcTcuED4N436aJsivpfgae9dVc0="
         },
         "aarch64": {
-          "url": "https://downloads.1password.com/mac/1Password-8.10.80-18.BETA-aarch64.zip",
-          "hash": "sha256-eZG0QaB5NRwRCYcmlfZA/HTceLq7eUzR+AvzDeOrzAY="
+          "url": "https://downloads.1password.com/mac/1Password-8.10.82-27.BETA-aarch64.zip",
+          "hash": "sha256-PibtIpKpyp0+jkzZ9odNow6Gew/fjWy9EvdIgeewpA4="
         }
       }
     }
```
## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/416072
base-commit: 3aeed175de80009f0f5a035407faecc911c0f428
