From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/34] cudaPackages: enable cross-compilation (take two)
Date: Wed, 10 Jan 2024 02:36:41 +0000
Message-ID: <279952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!Important]
>
> This PR includes changes which have not yet been merged into `master`. It should not be merged prior to them:
>
> - #296219
>   - NOTE: This PR targeted `staging` and must be merged into `master` before merging.
> - #281371

## Description of changes

#275560 brings in a bunch of additional work that I thought needed to be coupled with support for cross-compilation, but over the break I decided to revisit this. Maybe it doesn't need to be coupled -- this is a second attempt at enabled cross-compilation for cudaPackages.

Of note, both `cuda-modules/setup-hooks/extension.nix` and `cuda-modules/cuda/overrides.nix` have been refactored. They are now attribute sets of functions which are invoked with `callPackage` to create setup hooks and package overrides, respectively. The move to using `final.callPackage` rather than retrieving required packages directly from `final` allows us to use the `__spliced` attribute on derivations when cross-compiling to ensure we're selecting the correct version of a package.

When adding packages to `nativeBuildInputs` or `buildInputs`, splicing (largely) happens automatically. That is, there is no need to manually specify which splice a package should be drawn from. Additionally, the default package set the `callPackage` arguments are drawn from, `pkgs` (aka `pkgsHostTarget`), helps minimize breakage. However, there are places where we *do* need to specify the splice to use:

- Using specific package outputs: splices must be manually inserted prior to using a particular output of a package, as otherwise the output will be drawn from the splice corresponding to `pkgs` (which is to say `pkgsHostTarget`).
- Phases: any usage of a package supplied by `nativeBuildInputs` in `pre/post` phases should be spliced so the correct package is made available.
- Flags: any usage of a package supplied by `nativeBuildInputs` in a `*Flags`-style argument should be spliced, again to ensure the correct package is made available and that the default (`pkgs`) splice isn't used instead.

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
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/279952
base-commit: d729632b6fce2883fbe8ef839caf5a7ce63ef3fe
