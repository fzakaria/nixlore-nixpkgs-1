From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.24 -> 0.4.28
Date: Mon, 26 Feb 2024 23:24:43 +0000
Message-ID: <291705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291705
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- `python311Packages.jaxlib[-bin]`:
  - 0.4.24 -> 0.4.28 (https://jax.readthedocs.io/en/latest/changelog.html#jaxlib-0-4-28)
  - switch from `cudaPackagesGoogle` to `cudaPackages`
- `python311Packages.jax`:
  - 0.4.25 -> 0.4.28 (https://jax.readthedocs.io/en/latest/changelog.html#jax-0-4-28)
- Deprecate `cudaPackagesGoogle` as it is now only used by `tensorflow`
- `python311Packages.jaxopt`:
  - disable broken tests (failures reported upstream: https://github.com/google/jaxopt/issues/593)
- `python311Packages.flax`:
  - 0.8.2 -> 0.8.3 (https://github.com/google/flax/releases/tag/v0.8.3)
- `python311Packages.equinox`:
  - skip failing tests (failures reported upstream: https://github.com/patrick-kidger/equinox/issues/716
- `python311Packages.blackjax`:
  - 1.2.0 -> 1.2.1 (https://github.com/blackjax-devs/blackjax/releases/tag/1.2.1)
  - Disable now broken test on `aarch64-linux` (failure reported upstream: https://github.com/blackjax-devs/blackjax/issues/668)
- `python311Packages.objax`:
  - patch deprecated `device_buffers` code (also reported upstream: https://github.com/google/objax/issues/270)
-  `python311Packages.nanobind`:
   - temporarily remove jax from test dependencies to fix build (reported upstream: https://github.com/wjakob/nanobind/issues/578)

cc @samuela

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/291705
base-commit: fbc8eb34d0083d35a227f32fbfcf7e49b60e533c
