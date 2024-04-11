From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] sparrow : 1.8.4 -> 1.9.0
Date: Thu, 11 Apr 2024 16:06:26 +0000
Message-ID: <303393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303393
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR contains three commits:

1. Version bump of sparrow from 1.8.4 to 1.9.0.
2. Migration from stdenv to stdenvNoCC
3. GPG verification of upstream tarball package.
4. Removal of the Nix package updater.

### Version bump

The 1.8.5 version bump is trivial. The only thing which is not obvious is that upstream updated to HWI 3.0.0. This Nix package doesn't use the bundled HWI from upstream, and instead uses HWI from Nixpkgs. However, this PR applies the commits on a version of Nixpkgs which does include HWI 3.0.0, therefore it means the application's expectations.

Version 1.9.0 removes the Samurai Whirlpool functionality.

Release notes:

- https://github.com/sparrowwallet/sparrow/releases/tag/1.8.5
- https://github.com/sparrowwallet/sparrow/releases/tag/1.9.0

### stdenvNoCC

This package contains a number of derivations, yet only one of them needs a C compiler. And that single derivation needs a library which comes with the compiler, not the compiler itself. Therefore, the 2nd commit replaces `stdenv` with `stdenvNoCC`, except for that one instance mentioned.

### GPG verification

It's quite common for developers of Bitcoin-related applications to provide GPG signatures of their releases. Up to this point, the updater script for this package has had GPG verification.  But a downside to verification via an update script is that there's no proof that the script was used to update the package.

The 3rd commit in this PR adds GPG verification within the use of `fetchurl`, leading to build-time verification. In short, if the Nix package builds, then it's also GPG verified.

The verification provided by the update script differs from the build-time verification in the fact that the updater gets the signer's public key from a URL, while the build-time verification uses a copy of the signer's key included in this repo (added by this PR).

If the signer's public key ever changes, then it could lead to a situation where the updater successfully produces a verified update, but the build fails because the build-time verification will attempt to verify with the wrong public key. Such a situation will require my manual intervention to resolve.

### Removal of package updater

I removed the package updater because GPG verification requires additional hashes to be updated, and the updater won't be able to do that.

## Things done

- Built on platform(s)
  - [X] x86_64-linux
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
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/303393
base-commit: 1c708f7d391ce88a88d148702418eb3e9c4d7f7a
