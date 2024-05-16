From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] The great python3.8 purge [0] (python < 3.5)
Date: Thu, 16 May 2024 18:16:17 +0000
Message-ID: <312281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312281
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

part of: https://github.com/NixOS/nixpkgs/issues/312288

This series of pull requests aim to drop support for old python 3 version that have reached end of life (python3 < `3.8`). The goal of this maneuver is to simplify some python packages from theses outdated conditionals behaviors. It would also mean dropping packages that were mean for theses version such as `functools32` or `enum34`

In the current state, there is many affected packages that needs the mentioned cleanup:

| **python version** | 3.0  | 3.2  | 3.3  | 3.4  | 3.5  | 3.6  | 3.7  |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| **packages affected** | 3 | 2 | 17 | 28 | 106 | 554 | 2001 |

Meanwhile, nixpkgs does not support `python38Packages` at top level, and only the support for Python `3.11` and `3.12` is continuously guaranteed (at the date of writing).

As i discussed with @wegank, we came to the conclusion that it would be better to split this pull requests into manageable chunks that affects < 200 files each.

![image](https://github.com/NixOS/nixpkgs/assets/53050011/bbc7372a-7a8d-49d5-b43d-f65a33ccce36)

> see: [Status of Python versions](https://devguide.python.org/versions/)

from `PyPI` website, they also *currently support python 3.10, 3.9, and 2.7.*

I am unsure on how to treat python 2.7 packages, and open for discussions about it.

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
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/312281
base-commit: d1d1cc2c9fc87b76c3ec0cd233911a8a574292af
