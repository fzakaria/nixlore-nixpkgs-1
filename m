From: "PedroRegisPOAR" <PedroRegisPOAR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Removes extra backtick from manual
Date: Fri, 07 Jun 2024 18:02:01 +0000
Message-ID: <318061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318061
X-GitHub-Login: PedroRegisPOAR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

## Things done

Removed an extra backtick from manual.

Was reading this section: https://nixos.org/manual/nixos/stable/index.html#sec-nixos-test-shell-access

Note the ` in the end of last line in the image:
![extra-backtick](https://github.com/NixOS/nixpkgs/assets/20312381/62a88a1f-322f-43c9-9512-820108673217)

Tested it with my local nixpkgs after removing it:
```bash
nix-build nixos/release.nix -A manual.x86_64-linux
```
Resulting path:
```bash
/nix/store/fa5vs0mbkd5xdjdn5qxj45vy9nrzf3ad-nixos-manual-html
```
Tested using flakes and remote branch:
```bash
EXPR_NIX='
  let
    nixpkgs = (builtins.getFlake "github:PedroRegisPOAR/nixpkgs/015e29a742b6b59946f947d65300e8c524e1f88b"); 
    pkgs = import nixpkgs {};

    manual = (import "${pkgs.path}/nixos/release.nix" {}).manual;
  in
    manual.x86_64-linux
'

nix \
build \
--impure \
--print-out-paths \
--expr \
"$EXPR_NIX"
```
Resulting path:
```bash
/nix/store/fa5vs0mbkd5xdjdn5qxj45vy9nrzf3ad-nixos-manual-html
```
Edits: had to force push to change commit message.

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/318061
base-commit: 5b3b5d79aad1183a6ba800d5e3e0496cad22ddb6
