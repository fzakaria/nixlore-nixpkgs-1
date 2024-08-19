From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nautilus-typeahead: init at 46.2
Date: Mon, 19 Aug 2024 10:03:36 +0000
Message-ID: <335779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335779
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- AUR package: https://aur.archlinux.org/packages/nautilus-typeahead
- Also, this revives: #8704 but for gtk4

This package provides a popular variant of the Nautilus file browser that restores the removed "typeahead"-find feature.

In newer versions of Nautilus, typing in the files view will trigger a recursive search under the current directory, which may be rather slow and unintuitive. `nautilus-typeahead` restores the traditional behavior, where typing simply focuses on a matching file under the current view.

This package is an unofficial fork of the official GNOME Nautilus app, published in the Arch User Repository (AUR). To maximize coherence and auditability, we first generate a human-readable patch against the official source, and then apply the patch by overriding the official nautilus package in nixpkgs. More specially,

- `patch.nix` is a fixed output derivation to generate a small, human-readable patch between the nixpkgs nautilus source and the AUR fork.
- `package.nix` applies the patch to the official source by overriding the `nautilus` derivation.
- `update.sh` is used as `passthru.updateScript` to automate the update process.

As an unofficial package, `nautilus-typeahead` is obviously prone to breakages due to upstream API changes. I have hence set myself as the sole maintainer of this package. In particular, gnome and nautilus maintainers need not be responsible for possible (likely) future breakages of this package. However, due to its popularity, I do believe it would be nice to have it in nixpkgs.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/335779
base-commit: 23f814f4230f71b30dc1f4c08b8e8137f77891bb
