From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] qt5.qtbase: ignore hook propagated from buildPlatform
Date: Thu, 02 Nov 2023 07:33:12 +0000
Message-ID: <264964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264964
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes

- https://github.com/NixOS/nixpkgs/pull/220518

## Description of changes

The main headache with cross-compiling QT is that our QT derivations go bananas with `propagatedInputs`.  Unfortunately this means that both `buildPackages.qtbase` and `pkgs.qtbase` get propagated into the dependencies of every cross-compiled build, which triggers the hook check:

https://github.com/NixOS/nixpkgs/blob/feaa219f3988126d4241055df129f322ae63dcdf/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh#L1-L9

Previously in https://github.com/NixOS/nixpkgs/pull/227900 I simply disabled the check outright for cross-compiled builds.  This is a more refined solution, where we skip the hook if has a different `stdenv.outPath` than the derivation being built.

This works because the outpath of `stdenv` is written into the environment of *every* derivation.  There's nothing else we can use that's guaranteed to be in *every* derivation that `qtbase-setup-hook.sh` is propagated into.

We should stop using `propagatedBuildInputs`.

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
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/264964
base-commit: 12fe8f044b104617281b24c1029c0fb5994d179e
