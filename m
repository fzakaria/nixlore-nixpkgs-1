From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/41] nixos-rebuild-ng: implement the remaining missing features
Date: Fri, 29 Nov 2024 20:13:47 +0000
Message-ID: <360215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360215
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this PR we have basically the first version of `nixos-rebuild-ng` that should have feature parity with `nixos-rebuild`. This PR implements:

- `--build-host`
- `nixos-rebuild-ng repl`
- `_NIXOS_REBUILD_EXEC` (edit: disabled for now: https://github.com/NixOS/nixpkgs/pull/360215#discussion_r1865002051)

There are also lots of refactorings to improve the code quality, for example the introduction of a `BuildAttr` dataclass that is the equivalent to the `Flake` one, making the logic for classic Nix simpler and more inline with the remaining of the code. Also Nix classic has a full refactoring using the full attribute names instead of the short ones (so for example `config.system.build.toplevel` instead of `system` alias), making the whole code simpler and easier to understand.

Another focus of this PR is to make debugging easier. If you use `--verbose` flag now you can see what the code is doing since we log every command that is executed (similar to the old `nixos-rebuild`).

This PR should be the last big PR for code changes in the Python part of `nixos-rebuild-ng`. The future PRs from now will focus in the infrastructure part instead (e.g.: changing the module system, adding NixOS VM tests from `nixos-rebuild`, etc.).

~~**Note for testers**: now that this PR implements `_NIXOS_REBUILD_REEXEC` you need to use `--fast` flag to test the changes, otherwise it will try to find the `nixos-rebuild-ng` from your configuration and it will run the older version.~~

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/360215
base-commit: 1c26355e02ea8aa9bef6a7b3f59d74bd3c504c11
