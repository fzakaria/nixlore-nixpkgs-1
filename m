From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] scalene: 1.5.49 -> 1.5.51
Date: Fri, 24 Jan 2025 16:47:15 +0000
Message-ID: <376439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376439
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Changes

1. Bump version via update script
2. Limit platforms to x86_64-Linux as this isn't building correctly for other platforms.

### Why this is justified

Adding back the other platforms will require major changes to the derivation and some help from upstream. Since it's only been building for x86_64-Linux all along, we'll mark that as the only supported platform for now.

## Release update

### Improved GPU/Neuron profiling; fixed encoding issue [Latest](https://github.com/plasma-umass/scalene/releases/latest)

[ v1.5.50](https://github.com/plasma-umass/scalene/tree/v1.5.50)
https://github.com/plasma-umass/scalene/commit/2493277395fa81e161eda955a21d7a6a64efde54
What's Changed
Don't change JIT behavior on Neuron by @emeryberger in https://github.com/plasma-umass/scalene/pull/896
Optimized implementation to use IOKit directly by @emeryberger in https://github.com/plasma-umass/scalene/pull/897
Fix UTF-8 encoding issue, resolving https://github.com/plasma-umass/scalene/issues/899 by @emeryberger in https://github.com/plasma-umass/scalene/pull/900
Full Changelog: https://github.com/plasma-umass/scalene/compare/v1.5.49...v1.5.50

1.5.51 Adds Python 3.13 support

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux -- tried and failed
  - [ ] x86_64-darwin  -- tried and failed
  - [ ] aarch64-darwin  -- tried and failed
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/376439
base-commit: 94488fa6e521bf8242e7766f32cdcd114e278e2e
