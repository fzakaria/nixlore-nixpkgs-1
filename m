From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] jetbrains: Add Minecraft plugins
Date: Wed, 13 Dec 2023 16:00:35 +0000
Message-ID: <274006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274006
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Updated plugins and added three Minecraft-related plugins:

- [Minecraft Development](https://plugins.jetbrains.com/plugin/8327-minecraft-development)
- [Architectury](https://plugins.jetbrains.com/plugin/16210-architectury)
- [Minecraft NBT Support](https://plugins.jetbrains.com/plugin/12839-minecraft-nbt-support)

This being my first PR to nixpkgs, I'm somewhat unfamiliar with building/testing on master. [This](https://nixos.wiki/wiki/Nixpkgs/Create_and_debug_packages#How_to_install_from_the_local_repository) looks like the relevant documentation?

I've done `nix-build --attr jetbrains.idea-community`, which builds fine, however when I try to run binaries in `./result` the shell script appears to be launching intellij installed on my system (2023.2.2) rather than the one built from this branch (2023.3).

If I try to build using `nix-build --expr` (to test `plugins.addPlugins`) I get "undefined variable" errors - I'm not sure how I should be passing an expression such as `pkgs.jetbrains.plugins.addPlugins pkgs.jetbrains.idea-community [ "minecraft-development" ]` so that `pkgs` is defined...?

I'm not going to check the box below until I'm confident I'm doing this correctly.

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

## Maintainers

Tagging @GenericNerdyUsername, @wegank & @pbsds as they seem to be active recently
And also the listed maintainers:  @edwtjo @gytis-ivaskevicius @steinybot @AnatolyPopov @tymscar

(Is tagging maintainers like this this the _done thing_?)

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/274006
base-commit: 87057f834acbea25da9f23c4d9f09efdc3f4218c
