From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hol: kananaskis-14 -> trindemossen-1
Date: Fri, 12 Jul 2024 01:25:24 +0000
Message-ID: <326420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326420
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR updates HOL4 from version `kananaskis-14` to `trindemossen-1`.

The following changes were also made:

* Removed `aarch64-linux` as a broken platform, as it is no longer broken
* Added `mlton` as a build dependency on platforms where it is supported. Presumably, this should make some HOL binaries faster on those platforms, since HOL4's configure script recognizes it and the build system uses it when available
* Added some code to respect `enableParallelBuilding`, including the configured `$NIX_BUILD_CORES` value and enabled the former by default
* Split `buildCommand` into `buildPhase` and `installPhase` (as well as an implicit `unpackPhase`), as is standard in other derivations. That said, the build still happens inside the installation directory (due to built objects whose absolute paths become hardcoded IIRC)
* Removed (apparently) obsolete substitutions
* Changed the HOL directory to be `$out/src` rather than `$out/src/${holsubdir}`. The additional directory nesting appears to be superfluous and it can lead to scripts, the HOL config and/or the vim plugin breaking whenever HOL is upgraded, since the directory name would change with each version upgrade
* Updated URL in the `meta.homepage` attribute

## Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [X] i686-linux
  - [X] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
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
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

cc @laMudri

---
GitHub: https://github.com/NixOS/nixpkgs/pull/326420
base-commit: c9ed026def59fe978203a2b28eccdbaa7e5fadc9
