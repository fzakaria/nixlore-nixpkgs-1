From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.riscv64.wipe
Date: Tue, 07 Jan 2025 12:48:43 +0000
Message-ID: <371785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371785
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build `nix build .#pkgsCross.riscv64.wipe`

## Build log

Build Log
```
wipe-riscv64-unknown-linux-gnu> riscv64-unknown-linux-gnu-gcc  *.o -o wipe
wipe-riscv64-unknown-linux-gnu> Running phase: installPhase
wipe-riscv64-unknown-linux-gnu> install flags: SHELL=/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash install
wipe-riscv64-unknown-linux-gnu> /nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin/install -c -m 0755 -d /nix/store/3xdbhp6bnqbcflb22b4rs2s0z6gk4h21-wipe-riscv64-unknown-linux-gnu-2.3.1/bin
wipe-riscv64-unknown-linux-gnu> /nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin/install -c -m 0755 -s ./wipe /nix/store/3xdbhp6bnqbcflb22b4rs2s0z6gk4h21-wipe-riscv64-unknown-linux-gnu-2.3.1/bin
wipe-riscv64-unknown-linux-gnu> /nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin/install: cannot run 'strip': No such file or directory
wipe-riscv64-unknown-linux-gnu> /nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin/install: strip process terminated abnormally
wipe-riscv64-unknown-linux-gnu> make: *** [Makefile:61: install] Error 1

```
## Additional context

Somehow the binary `strip` seems to be missing when cross compiling to RISCV

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.5, NixOS, 24.11 (Vicuna), 24.11.20241216.3945713`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/wj2qla569hnxwqfc26imv5hqbxc1rc27-source`
```## Notify maintainers

@abbradar

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371785
