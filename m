From: "imlonghao" <imlonghao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] borgmatic: 1.8.1 -> 1.8.8
Date: Sun, 29 Oct 2023 05:56:29 +0000
Message-ID: <264104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264104
X-GitHub-Login: imlonghao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Release note:

- https://github.com/borgmatic-collective/borgmatic/releases/tag/1.8.8
- https://github.com/borgmatic-collective/borgmatic/releases/tag/1.8.7
- https://github.com/borgmatic-collective/borgmatic/releases/tag/1.8.6
- https://github.com/borgmatic-collective/borgmatic/releases/tag/1.8.5
- https://github.com/borgmatic-collective/borgmatic/releases/tag/1.8.4
- https://github.com/borgmatic-collective/borgmatic/releases/tag/1.8.3
- https://github.com/borgmatic-collective/borgmatic/releases/tag/1.8.2

There is a new hook using [apprise](https://torsion.org/borgmatic/docs/how-to/monitor-your-backups/#apprise-hook), which is an [optional](https://github.com/borgmatic-collective/borgmatic/blob/1.8.8/setup.py#L39) dependency.

So I add a `passthru.optional-dependencies.apprise` parameter for people who want to use Apprise as a hook.

`apprise` is added to `nativeCheckInputs` because there are [tests](https://github.com/borgmatic-collective/borgmatic/blob/1.8.8/tests/unit/hooks/test_apprise.py) for apprise

The new ./result/bin/borgmatic are tested with my previous config

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/264104
base-commit: 137d77959a9fd664052969374318d79de75381ca
