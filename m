From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Documentation for the builders (renamed: build helpers)
Date: Sun, 22 Oct 2023 00:41:34 +0000
Message-ID: <262648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262648
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

In Nixpkgs, we have several functions that helps defining a derivation. Such function is currently called "builders", and are document in the [Builders](https://nixos.org/manual/nixpkgs/unstable/#part-builders) part in the Nixpkgs manual.

This PR aims to

1. Define and introduce the builders in the Nixpkgs manual.
2. Properly document the function-based attribute recursion (`finalAttrs: { }`) to distinguish it from the recursive attribute (`rec { }`).
3. ~~Document the new approach to define a builder that supports function-based attribute recursion and add such support to existing builder implementations through `lib.extendMkDerivation` and `lib.extendMkDerivationModified` introduced in #234651.~~ (Split out of this PR)
3. Discuss if we wouldike to rename the term "builder" to something else. (Previous discussion: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1210849842) (candidate: build helper)

This PR also
* Moves Nixpkgs manual section `darwin.linux-builder` from chapter Special build helper to chapter Packages, and emphasize that it is about *remote builder* bootstrap instead of build helpers.
* Moves `doc/build-helpers/packages/` -> `doc/packages/` to make it parallel to `doc/hooks/` and prepare for future migration. (The Packages chapter is mostly not about build helpers.)

Closes #235858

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
GitHub: https://github.com/NixOS/nixpkgs/pull/262648
base-commit: 2962158b12ccfaec9fc37562f66a1c7f95e1c82e
