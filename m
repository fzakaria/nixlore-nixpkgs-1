From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] pythonRelaxBuildDepsHook: init
Date: Fri, 14 Feb 2025 19:39:20 +0000
Message-ID: <382125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382125
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `pythonRelaxBuildDepsHook`: init
  new setup hooks which rewrites `pyproject.toml`'s `build-system.requires`
  - [x] implementation comments
  - [x] documentation
  - [ ] tests
- [x] `mkPythonDerivation`: add `pythonRelaxBuildDepsHook` when its attributes are set
  analoguous to the existing `pythonRelaxDepsHook`
- [x] `ansible`: cleanup using the new hook

## Rationale

This was first devised in #381523, to replace regex-based `pyproject.toml` rewrites:
- using actual parsers for TOML and PEP 508 dependencies specifications, is a lot more robust ;
- a quick search through nixpkgs finds a huge number of derivations which could be cleaned up this way ;
  there are also many dependencies performing other types of rewrites in `pyproject.toml`,
  but this may best be left to another tool (or extending this hook in a future PR)

Regarding implementation choices:
- `tomlkit` was chosen as it preserves formatting and comments, making diff-based inspection simpler ;
- comments on substituted `build-system.requires` entries aren't preserved, to keep the implementation simpler.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of `pythonRelaxBuildDepsHook`
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/382125
base-commit: 4ad504735ad405c619b5889ca645bae9ff455c7a
