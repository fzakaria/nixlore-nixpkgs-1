From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] wrapCC, wrapBintools: correctly cross-compile if buildPlatform != hostPlatform
Date: Wed, 17 Apr 2024 18:21:00 +0000
Message-ID: <304861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304861
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

The wrapper scripts have two main dependencies (aside from `cc` and `bintools` which are a given):

- The shell used for executing the scripts, known as `shell` thus far.
- `expand-response-params`, a small C program which requires a *wrapped* compiler to be built.

Previously, these programs would be essentially taken from/built with the package set used to build the package set that the wrapper itself is a part of (usually `buildPackages`). This is incorrect, as it only “works” if `hostPlatform == buildPlatform` (relative to the wrapper) or it will be impossible to execute the dependencies.

This has the consequence that if you e.g. build `pkgsCross.aarch64-multiplatform.gcc`, it will be impossible to execute the resulting (wrapped) compiler due to exec format errors.

This weird situation stems from the stdenv bootstrapping process where we have the concrete problem that building a shell and C program requires a wrapped C compiler, but we also require these to build the wrapper. The solution is to either do without the dependencies or take them from the previous bootstrapping stage and, ultimately, `bootstrapTools`. These is sound in this situation since during (initial) stdenv bootstrapping `buildPlatform == hostPlatform == targetPlatform`. It is, however, incorrect to have this leak into the main package set where cross compilation may happen.

The solution to this problem is to make the wrappers behave correctly in the main package set (taking cross into account) and worry about bootstrapping later. This is exactly what I've done:

- Instead of `shell` which defaults to `stdenvNoCC.shell` (which is usually equivalent to `buildPackages.runtimeShell`), we use `runtimeShell` which is an attribute that exposes the default shell we use on the host platform.
- Instead of ad hoc building `expand-response-params` inline in the wrapper derivation by trying to pull a `stdenv` out of `buildPackages` (so that we are effectively using `buildPackages.buildPackages.gcc/clang`), we just take it as an ordinary input (which works perfectly in the main package set) and let the caller worry about bootstrapping.

In a second step I've reflected these changes in the darwin and linux stdenvs, making sure that no derivation hash changes by inserting extra bootstrapping instructions where necessary (the single rebuild is caused by the newly added `expand-response-params` attribute). Some of these may actually be unnecessary (i.e. we may be able to build a proper `runtimeShell` earlier etc.), but this will have to be investigated separately as that would cause a stdenv rebuild.

This change is best reviewed commit by commit.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/304861
base-commit: 23b0c99bcfc6924a9cd66a69c00d9f75e49e5456
