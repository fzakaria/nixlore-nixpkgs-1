From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] libpeas, libpeas2: Fix Python loader
Date: Sat, 09 Dec 2023 04:01:19 +0000
Message-ID: <273060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273060
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes  #146239

## Description of changes

As per the discussion in https://github.com/NixOS/nixpkgs/pull/261152, this fixes loading plugins using the Python loader by adding PyGObject to the Python path before it tries to load the library, similarly to how `nautilus-python` does it.

The code for the Python loader is similar in both versions with only the line numbers changing so it can apply to both.

I added `wrapGAppsHook` to `libpeas` as it ships a demo app (`peas-demo`) that already includes a Python plugin that fails to run as the GObject Introspection paths aren't set.

For the other apps that got rebuilt by `nixpkgs-review`:

(edit bobby285271: some of these do have python plugins, but for now we will focus on pkgs touched in this PR)

- [x] `astroid`: No Python plugins.
- [x] `boatswain`: No Python plugins.
- [x] `budgie.budgie-control-center`: Rev-dep of budgie-desktop, does not use Peas.
- [x] `budgie.budgie-desktop`: No Python plugins, this PR was already part of https://github.com/NixOS/nixpkgs/pull/261152 so it should still work.
- [x] `calls`: No Python plugins.
- [x] `cinnamon`.xviewer: No Python plugins.
- [x] `endeavour`: No Python plugins.
- [x] `entangle`: Only Python standard library and `gi` imports.
- [x] `gedit`: Only Python standard library and `gi` imports.
- [x] `gitg`: No Python plugins.
- [x] `gnome-builder`: No Python plugins.
- [x] `gnome.cheese`: No Python plugins.
- [x] `gnome.eog`: No Python plugins.
- [x] `gnome.geary`: No Python plugins.
- [x] `gnome.pomodoro`: No Python plugins.
- [x] `gnome.totem`: Only Python standard library and `gi` imports (`dbus-python` seems to not be used anymore?).
- [x] `liferea`: Only Python standard library and `gi` imports.
- [x] `midori`: No Python plugins.
- [x] `mate.eom`: No Python plugins.
- [x] `mate.pluma`: "Snippets" plugin can't find `six`, fixed on this PR.
- [x] `microdnf`: No Python plugins.
- [x] `pantheon`.elementary-code: No Python plugins.
- [x] `pitivi`: No Python plugins.
- [x] `rhythmbox`: Only Python standard library and `gi` imports, the Zeitgeist plugin fails to load if Zeitgeist isn't installed (?).
- [x] `tilix`: Rev-dep of gtkd, no Python plugins.
- [x] `vala-language-server`: Depends on `gnome-builder`, does not use Peas.
- [x] `valent`: No Python plugins.
- [x] `xed-editor`: Only Python standard library and `gi` imports.
- [x] `xplayer`: Only Python standard library and `gi` imports.

@bobby285271 @jtojnar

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
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/273060
base-commit: c2b01772442bfd937abcc9bfa216536af55e962c
