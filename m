From: "lukash" <lukash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gcc-arm-embedded-13
Date: Tue, 10 Dec 2024 12:40:43 +0000
Message-ID: <363902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363902
X-GitHub-Login: lukash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure this qualifies as a build failure for `gcc-arm-embedded-13`, the system-path derivation fails to build when I have it in `environment.systemPackages`.

## Steps To Reproduce

Steps to reproduce the behavior:

1. put `gcc-arm-embedded-13` into `environment.systemPackages`

2. run `nixos-rebuild switch`:
```shell
$ nixos-rebuild switch
building the system configuration...
error: builder for '/nix/store/min3gwcfsvpmxadwbmzclnf9aw6g1ins-system-path.drv' failed with exit code 1;
       last 2 log lines:
       > created 16990 symlinks in user environment
       > install-info: START-INFO-DIR-ENTRY without matching END-INFO-DIR-ENTRY
       For full logs, run 'nix log /nix/store/min3gwcfsvpmxadwbmzclnf9aw6g1ins-system-path.drv'.
error: 1 dependencies of derivation '/nix/store/2kmly7mfkxb10lgd49fxvxhwnlkpkndr-nixos-system-pc-24.11.20241207.e2605d0.drv' failed to build
```
## Build log

Build Log
```shell
$ nix log /nix/store/min3gwcfsvpmxadwbmzclnf9aw6g1ins-system-path.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/min3gwcfsvpmxadwbmzclnf9aw6g1ins-system-path.drv^*'
created 16990 symlinks in user environment
install-info: START-INFO-DIR-ENTRY without matching END-INFO-DIR-ENTRY
```
## Additional context

`gcc-arm-embedded` (version 12) works fine. Version 13 also worked up to some point in 24.11 beta.

## Metadata
```shell
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.20241207.e2605d0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/sqmn1ky3k66661h32djyjvsr8l99330z-source`
```
## Notify maintainers

@prusnak
@prtzl

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363902
