From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/19] treewide: Use `genericBuild` or `runPhase` to run phases manually whenever appropriate
Date: Mon, 25 Mar 2024 23:26:22 +0000
Message-ID: <299045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299045
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

`stdenv.mkDerivation` phases may come to the builder as a environment[shell variable containing the build command, an empty environment/shell variable, or a bash function. The bash function are generally provided by `stdenv/generic/setup.sh` or setup hooks, and the regular variable from the Nix Language attributes, while setup hooks may still provide string-like phases to refer to another phase implementation, such as `configurePhase=cmakeConfigurePhase` and `buildPhase="ninjaBuildPhase"`.

However, developers sometimes forgot about that, and assume that phases like `unpackPhase`, `patchPhase`, `configurePhase`, `buildPhase` to always be functions and `fixupPhase` strings. Even if it was specified that way, it could be later overridden via `<pkg>.overrideAttrs` into another form.

This PR aims to fix such issues tree-wide, by searching with regular expression `Phase$` and replacing direct call/direct `eval` with `phases="..." genericBuild`, `runPhase` whenever appropriate.

As `runPhase unpackPhase` additionally change the CWD to `$sourceRoot`, `eval "${unpackPhase:-unpackPhase}"` is used when such `cd "$sourceRoot"` is not desired.

This was an initial effort for #298838, in which I originally plan to change some phases implementation provided by `stdenv/generic/setup.sh` to string form (something like `: "${buildPhase:=makeBuildPhase}"`).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/299045
base-commit: 7f09da0f22011112c3df4dc9fcab0e39c1512b7d
