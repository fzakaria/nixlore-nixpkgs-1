From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] Single package fixpoint step 2: introduce `mkPackage`
Date: Sun, 17 Mar 2024 21:58:21 +0000
Message-ID: <296769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296769
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This provides an alternative to `mkDerivation` - a different interface which solves a significant number of problems.

- Proposal: #273815

- Includes: #158781

- Follows #295378

Features and problems solved:
- Remove the buggy separation between
- Decouple [derivations](https://nix.dev/manual/nix/2.25/glossary#gloss-derivation) from [package attrsets](https://nix.dev/manual/nix/2.25/glossary#package-attribute-set) (specifically `mkPackage` will be usable with alternatives to `layers.derivation`)
  - Facilitate multi-derivation packages, e.g. separate `doc` output to improve bootstrapping and avoid some rebuilds
  - Facilitate [RFC 92 dynamic derivations](https://github.com/NixOS/rfcs/blob/master/rfcs/0092-plan-dynamism.md) packages
  - https://github.com/NixOS/nix/issues/6507
- Clean up the interface of packages
  - Make attributes more relevant
  - Incentivize more explicit interfaces, more knowable public interface
  - Successor of https://github.com/NixOS/nixpkgs/pull/217243
- Ability to have overridable package variables that do not affect the derivation and aren't in `passthru`
  - Makes derivation attributes intentional
- Modularity
  - Language integrations in `layers` can be combined, e.g. python + javascript in a single derivation

TODO
- [ ] Port this [fileset layer](https://github.com/NixOS/nix/pull/10995/files#diff-1904adb2564cf5e20a791943a2f426eb6c9525ef341476e729c9325797e8c96bR16-R37). It will be nicer, not having to "unset" things for `derivation`.
- [ ] rename `setup`, i.e. where known stdenv/setup/mkDerivation arguments go
- [ ] rebase the old `mkDerivation` interface on top of this?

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
GitHub: https://github.com/NixOS/nixpkgs/pull/296769
base-commit: 1d8a3e9ac5f4b752332521d5f0dfeb647fb40f57
