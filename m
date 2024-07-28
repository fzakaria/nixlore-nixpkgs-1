From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wireshark-qt: Fix plugins on darwin
Date: Sun, 28 Jul 2024 22:53:25 +0000
Message-ID: <330742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330742
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

When running graphical Wireshark on Darwin, the window hangs and then spits out a bunch of warnings like `The plugin 'profinet.so' has no "plugin_version" symbol`.

The first issue is due to the linker failing to load extcap plugins because Wireshark libraries are searched for using rpath; I borrowed code from [circt-llvm](https://github.com/NixOS/nixpkgs/blob/6668b98f2805c67177f9acdf7801ca8cfb7af1be/pkgs/development/compilers/circt/circt-llvm.nix#L72-L84) to just use the store paths instead.

The second issue is because plugins under Wireshark.app are being wrapped when they shouldn't be (they are meant to be directly loaded by Wireshark). I thought this wrapping came from [wrapQtApps](https://github.com/NixOS/nixpkgs/blob/f27b62e789ceae5531852d8a015bae05ada145de/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh#L79), but it looks like they ignore Mach-O so maybe not.
I fixed this by copying over the "untainted" plugins from `$out/lib` instead of just deleting the wrappers under `$out/Applications`, primarily because I was originally trying to get rid of as many paths inside the application bundle and use paths from `$out/lib` instead. However, these paths are deeply entangled in the Wireshark runtime [itself](https://gitlab.com/wireshark/wireshark/-/blob/254b74b9748cfc915cae1b44b6e2fd045cc7819d/wsutil/filesystem.c#L237), so this isn't really possible without a refactor upstream.

This should fix https://github.com/NixOS/nixpkgs/issues/103944 and https://github.com/NixOS/nixpkgs/issues/217303.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/330742
base-commit: 1bd4d2fb42d1e6e8b4820fbbe62a3393a60d3d86
