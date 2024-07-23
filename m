From: "Mange" <Mange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rofi-emoji: 3.4.0 -> 3.4.1 + 4.0.0; rofi-emoji-wayland: init
Date: Tue, 23 Jul 2024 23:08:17 +0000
Message-ID: <329531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329531
X-GitHub-Login: Mange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Version 4.0.0: https://github.com/Mange/rofi-emoji/releases/tag/v4.0.0
Version 3.4.1: https://github.com/Mange/rofi-emoji/releases/tag/v3.4.1

Provide two versions of `rofi-emoji`:
* Version 3.x for use with current `rofi` pkg.
* Version 4.x for `master` version of `rofi`, `rofi-wayland`, and similar forks.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

## Design discussion

The most popular versions of Rofi seems to be `rofi` and `rofi-wayland`, which is also why the fork has official support here. Sadly, the `rofi-emoji` plugin doesn't work against that one unless you compile against it too. Right now I expose a `-wayland` variant of `rofi-emoji` that is built against `rofi-wayland` and uses the version 4 source of `rofi-emoji`.

Since a user might want to use a completely custom version of Rofi, I think I should expose the plain versions (3 and 4) of the packages too and users can then override them in their own configs and switch out the `rofi-unwrapped` argument. Does that make sense?

Part of this might be solved by having all `plugins` passed into the wrapped `rofi` also override the `rofi-unwrapped` version?

I'll gladly take some advice here. I'm also pretty new to Nix itself, so I'm not used to the conventions and idioms that we want to use here. Please let me know if something I've done is completely bonkers!

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/329531
base-commit: 1e1a598578a3b0111a18db7f7fd019db05e5ccb1
