From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] [WIP] devShellTools.buildShellEnv
Date: Mon, 29 Jul 2024 08:32:53 +0000
Message-ID: <330822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330822
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Note: this is currently draft, because it does not have sufficient tests and documentation for a number of features.
Help wanted :) This is a `NixOS/nixpkgs` branch, where all maintainers can push, but maybe sync with me first.

Implement build shells and development shells in Nixpkgs for greater flexibility and evolution of the _Nix shell_ concept.

- This is a Nixpkgs-native implementation of https://github.com/NixOS/nixpkgs/pull/206728
- To be used with (TBD) https://github.com/NixOS/nix/issues/7501
  - or e.g. `nix run -f shell.nix --arg nixpkgs ./. devShell`  (ie like running the output of `nix-build shell.nix -A devShell`)
- Actually solve https://github.com/NixOS/nixpkgs/issues/196753
- Actually solve https://github.com/NixOS/nixpkgs/pull/132617 by allowing you to implement the `devShell` interface yourself.
  - `passthru.devShell = something custom;`
- Builds upon https://github.com/NixOS/nixpkgs/pull/324789

Terminology cheat sheet
- **Nix shell**: the general concept of launch a shell with Nix-provided stuff in its environment
- **`nix shell`**: [`nix env shell`](https://nix.dev/manual/nix/latest/command-ref/new-cli/nix3-env-shell)
- **build shell**: a stdenv-based environment that's automatically derived from a derivation (see `make-derivation.nix`), useful for troubleshooting a build
- **dev shell**: an environment for development. This may be constructed with stdenv-based infra with `mkShell`, or with other projects like `cachix/devenv`, `numtide/devshell`, etc, provided they'll implement the `devShell` interface

TODO
- [ ] enable impure `PATH` by default?
- [ ] more tests
- [ ] docs
  - specifically the `devShell` attribute and the interface of its output
  - example of customizing the `devShell`
  - (a small part of it will also be a Nix interface: the [proposed, extra](https://github.com/NixOS/nix/issues/7501) `nix develop` and `nix print-dev-env` behaviors. This is very small and ok to duplicate.)
- [ ] structuredAttrs support (maybe, or omit its `devShell` attr for now)
- [ ] fine tune the terminology
- [ ] make `mkShell` return an impure shell by default, because it's for dev shells?
- [ ] validate in practice with an implementation of https://github.com/NixOS/nix/issues/7501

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/330822
base-commit: 258f6ee408d7a0e3fc6d7cf86e8f72c743025e54
