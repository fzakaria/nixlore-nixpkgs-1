From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_00/33]_rocmPackages.*_5.7.1=E2=86=92_6.0.2?=
Date: Sat, 10 Feb 2024 19:13:46 +0000
Message-ID: <287846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287846
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

CC https://github.com/NixOS/nixpkgs/issues/197885

This adds ROCm 6.0.2 alongside ROCm 5.7.

This PR
* copies the version 5 folder and creates a new one for version 6
  - version 5 is still available as `rocmPackages_5`
* use nix-update and some manual updates to get the package sources up to date
* fixes the resulting build issues, including a few contributions from https://github.com/NixOS/nixpkgs/pull/289187

#### Remaining issues

* `migraphx`does not build (https://github.com/ROCm/AMDMIGraphX/issues/2892)
* ~look at output sizes (since there seems to be a 3 GB limit if you want caching from cache.nixos.org)~
* look at https://github.com/NixOS/nixpkgs/issues/276846 and checked if that issue is still present.
* mark ROCm 5.7 as deprecated
*  ~look through the packages marked as broken and remove them if they became irrelevant~
* ~redo file copying to preserve history (see https://stackoverflow.com/a/46484848)~
* ~add myself as a maintainer~
* ´composable_kernel´ profiler does not build, so it is skipped
* still uses GCC 12 to build LLVM

#### Related work

I was not able to take the changes from https://github.com/Madouura/nixpkgs/tree/dev/rocm-rework,
because that branch has a large amount of changes which I felt would have taken me a long time review and understand, especially since I did not know how solid those changes are already.

Closes https://github.com/NixOS/nixpkgs/issues/280927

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
GitHub: https://github.com/NixOS/nixpkgs/pull/287846
base-commit: 477a8ad4320c926ec2d1aa038b7e7d4aa34c1958
