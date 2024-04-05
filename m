From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: replace wrapGAppsHook with wrapGAppsHook4 for gtk4 apps
Date: Fri, 05 Apr 2024 14:43:44 +0000
Message-ID: <301865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301865
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This is checked with
```shell
grep -rl 'gtk4' ./pkgs | xargs grep -l 'wrapGAppsHook' | xargs grep -L 'wrapGAppsHook4'
```
With some exceptions:

- ./pkgs/applications/misc/almanah/default.nix
Still uses gtk3
- ./pkgs/applications/networking/browsers/brave/default.nix
- ./pkgs/applications/networking/browsers/opera/default.nix
- ./pkgs/desktops/gnome/core/evolution-data-server/default.nix
- ./pkgs/desktops/gnome/core/gnome-terminal/default.nix
- ./pkgs/desktops/gnome/extensions/gsconnect/default.nix
- ./pkgs/desktops/gnome/extensions/extensionOverrides.nix
- ./pkgs/desktops/gnome/misc/gpaste/default.nix
Still uses gtk3
- ./pkgs/development/libraries/gtk/4.x.nix
- ./pkgs/development/lisp-modules/packages.nix
- ./pkgs/development/tools/cambalache/default.nix
- ./pkgs/development/tools/electron/wrapper.nix
- ./pkgs/tools/inputmethods/ibus/default.nix
- ./pkgs/by-name/pa/paper-plane/package.nix`

Also checked top-level reference, didn't see any of these using `wrapGAppsHook = wrapGAppsHook4`.

Since using `wrapGAppsHook` should be considered a mistake in such packages, I didn't consider issues like keeping overriding interface.

Please comment here as soon as possible if you think there is a good reason to use `wrapGAppsHook` in any of these packages.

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/301865
base-commit: 971cfcf9376af1298dce418aef3d7cdc1ac97da8
