From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] Update netsurf.browser and netsurf.lib*, fix on darwin
Date: Tue, 30 Jan 2024 23:20:52 +0000
Message-ID: <285118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285118
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Updates netsurf.browser from 3.10 to 3.11, and similar updates for all corresponding libraries(see commit messages).

- [changelog](https://download.netsurf-browser.org/netsurf/releases/ChangeLog.txt) for NetSurf/browser and various libs
- [changelog](https://www.netsurf-browser.org/projects/libcss/#changes-0.9.2) for libcss

These include a few minor but potentially breaking changes, like deprecating TLS 1.0 / 1.1.

Adds compile flags in browser.nix to allow building on darwin and with clang in general.

The build system is already updated in #277664.
Supersedes #277662 and #277669.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Remaining / TODO:
- [x] Test with uilib=framebuffer
  - Seems to work fine on NixOS, build fails on darwin
- [x] Test with uilib=gtk2
  - Builds fine, shows websites fine, but seems to be missing some UI icons (e.g. back button)
  - [ ] Fix missing resources
- [x] Test with uilib=sixel
  - Works fine on NixOS, but SDL_sixel is broken on darwin
- [ ] Enable tests in testPhase
- [ ] Enable/fix "Export to PDF" with libharu
- [x] Look into broken gimpPlugins, imv and toppler

---

Result of `nixpkgs-review` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- gimpPlugins.exposureBlend
- gimpPlugins.resynthesizer

  2 packages failed to build:

- gimpPlugins.bimp
- gimpPlugins.gap

  21 packages built:

- gegl
- gegl.dev
- gegl.devdoc
- gimp
- gimp.dev
- gimpPlugins.farbfeld
- gimpPlugins.fourier
- gimpPlugins.gmic
- gimpPlugins.lightning
- gimpPlugins.lqrPlugin
- gimpPlugins.texturize
- gimpPlugins.waveletSharpen
- netsurf.browser
- netsurf.libcss
- netsurf.libdom
- netsurf.libhubbub
- netsurf.libnsbmp
- netsurf.libnsgif
- netsurf.libnsutils
- netsurf.libparserutils
- netsurf.libsvgtiny

<hr>

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- gimpPlugins.exposureBlend
- gimpPlugins.resynthesizer

  3 packages failed to build:

- imv
- imv.man
- toppler

  27 packages built:

- gegl
- gegl.dev
- gegl.devdoc
- gimp
- gimp-with-plugins
- gimp.dev
- gimpPlugins.bimp
- gimpPlugins.farbfeld
- gimpPlugins.fourier
- gimpPlugins.gap
- gimpPlugins.gimplensfun
- gimpPlugins.gmic
- gimpPlugins.lightning
- gimpPlugins.lqrPlugin
- gimpPlugins.texturize
- gimpPlugins.waveletSharpen
- gnome-photos
- gnome-photos.installedTests
- netsurf.browser
- netsurf.libcss
- netsurf.libdom
- netsurf.libhubbub
- netsurf.libnsbmp
- netsurf.libnsgif
- netsurf.libnsutils
- netsurf.libparserutils
- netsurf.libsvgtiny

<hr>

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/285118
base-commit: b99bc1d79d795efec68b49c0346563dbff7f9a18
