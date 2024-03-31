From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openjfx{11,17,19,20,21,22}: fix build when withWebKit is enabled
Date: Sun, 31 Mar 2024 22:29:26 +0000
Message-ID: <300573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300573
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Continuation of https://github.com/NixOS/nixpkgs/pull/216611 and https://github.com/NixOS/nixpkgs/pull/222971
Also based off of https://github.com/NixOS/nixpkgs/pull/232391 and https://github.com/NixOS/nixpkgs/pull/287454

This PR fixes the build of almost all `openjfx` packages (except `openjfx15`) to enable building with `withWebKit = true`.
(The PR title/commit name is not exactly true, because `openjfx17` was already fixed, but I still made changes to it.)

I have temporarily set all versions to build with it enabled by default to check if it builds on CI.

Note that compiling the package with the flag enabled will take more than 30 minutes (at least it did for me).

I originally encountered this issue when working on https://github.com/NixOS/nixpkgs/pull/300075

The changes are mostly based on combining `openjfx17`'s existing fix and shortening it a bit.

The main issue is that `icu` data used by `openjfx` is fetched at build time from https://github.com/unicode-org/icu/releases/.
We could technically include the fetched `icu` data in the IFD, however that would over-complicate the patching process too much. Instead we pre-fetch the data file and recreate the GitHub download API using `file://` and a specially crafted repository.

There were also `gcc13` based errors, I included those in `postPatch` (unconditionally, like in `opnejfx17`). This wasn't needed in `openjfx22`.

I also removed the `icu` dependencies from `buildInputs` as it looks like those weren't actually used.

While I was at it, I added `--console=plain` to the `gradle` calls to have readable console logs (it gets rid of the fixed position, colored percentage indicator)

## Things done

- Built on platform(s)
  - [x] x86_64-linux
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/300573
base-commit: 0b3487168462acfd2b0a8b4433d08f3182e68bf5
