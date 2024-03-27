From: "physics-enthusiast" <physics-enthusiast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv: Add stdenv-wide override of all derivations
Date: Wed, 27 Mar 2024 05:34:15 +0000
Message-ID: <299416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299416
X-GitHub-Login: physics-enthusiast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
Add the optional attribute `derivationArgTransform` to all stages in the `stdenv` bootstrap. `derivationArgTransform` should be a function that takes an attrset containing the arguments passed to `builtins.derivation` and returns its modified version. It will be placed between the original inputs and the actual call to `derivation` for (assuming I found them all) every single non-builtin derivation involved in building and using a `stdenv`, including the earliest stages of the bootstrap process. The initial intended usecase is for something like #296787, where the userspace emulator is called on a per-derivation basis rather than installed globally. Since Nix will outright refuse to build a derivation with the wrong `system` (even if it would otherwise work), and `mkDerivation` sets the `system` based on `buildPlatform`, this creates a conflict between the need to set `system` to the native arch (for the build to work) and the need to set `buildPlatform` to the foreign arch (the whole point of using an emulated packageset rather than `pkgsCross` is to avoid the complications of `buildPlatform` != `hostPlatform`). The idea is that there is a generic mechanism for the emulated stage (and any other stages in the future requiring this capability) to call one of the native bootstraps and pass a function that transparently replaces `system`s and wraps `builder`s in `binfmt_misc` registration calls so that it can get a foreign arch `stdenv` that is as close as possible to what it would be if it were built natively without making invasive changes to the native bootstrap process. A scope this large is necessary because if even one foreign binary is executed without the wrapper (including the builder itself) the whole build will fail. Other than function signatures nothing about the native `stdenv`s should change.

I suspect there's some kind of stable API I'm breaking or best practice I'm violating in this PR so I expect it not get merged, but if I get the impression that people are actually fine with it I'll add more proper documentation then.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/299416
base-commit: 8cb260087ac59ec54d3171c7b74b81b3acca670f
