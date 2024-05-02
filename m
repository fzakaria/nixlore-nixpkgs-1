From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] pkgs/tools: Fix some unstableGitUpdater users
Date: Thu, 02 May 2024 12:54:02 +0000
Message-ID: <308516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308516
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

#280501 now makes `unstableGitUpdater` produce versions that match our desired unstable version schema. Start fixing the versions of packages that use it, and their `unstableGitUpdater` arguments as needed.

Tackling packages in `pkgs/tools` here. Checked running the update script of everything, which results in either the same version & revs as corrected here, or newer versions.

---

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  115 packages built:

- bash-supergenpass
- bottles
- bottles-unwrapped
- cagebreak
- cht-sh
- drawterm
- drawterm-wayland
- dwl
- dwl.man
- edid-decode
- edid-decode.man
- edid-generator
- gamescope
- grimblast
- hdrop
- hw-probe
- hyprland
- hyprland.dev
- hyprland.man
- hyprlandPlugins.hy3
- hyprshade
- hyprshade.dist
- hyprshot
- ipxe
- kaldi
- kdePackages.kdeplasma-addons
- kdePackages.kdeplasma-addons.debug
- kdePackages.kdeplasma-addons.dev
- kdePackages.kdeplasma-addons.devtools
- kdePackages.kwin
- kdePackages.kwin.debug
- kdePackages.kwin.dev
- kdePackages.kwin.devtools
- kdePackages.plasma-browser-integration
- kdePackages.plasma-browser-integration.debug
- kdePackages.plasma-browser-integration.dev
- kdePackages.plasma-browser-integration.devtools
- kdePackages.plasma-desktop
- kdePackages.plasma-desktop.debug
- kdePackages.plasma-desktop.dev
- kdePackages.plasma-desktop.devtools
- kdePackages.plasma-mobile
- kdePackages.plasma-mobile.debug
- kdePackages.plasma-mobile.dev
- kdePackages.plasma-mobile.devtools
- kdePackages.plasma-pa
- kdePackages.plasma-pa.debug
- kdePackages.plasma-pa.dev
- kdePackages.plasma-pa.devtools
- kdePackages.plasma-workspace
- kdePackages.plasma-workspace.debug
- kdePackages.plasma-workspace.dev
- kdePackages.plasma-workspace.devtools
- kdePackages.powerdevil
- kdePackages.powerdevil.debug
- kdePackages.powerdevil.dev
- kdePackages.powerdevil.devtools
- kdePackages.qwlroots
- kdePackages.sierra-breeze-enhanced
- kdePackages.waylib
- kdePackages.waylib.bin
- kdePackages.waylib.dev
- kodi-gbm
- labwc
- labwc.man
- libdisplay-info
- louvre
- louvre.dev
- mate.mate-gsettings-overrides
- mate.mate-wayland-session
- nwg-panel
- nwg-panel.dist
- phoc
- phosh
- phosh-mobile-settings
- river
- river.man
- rivercarro
- rofi-pass
- rofi-pass-wayland
- scenefx
- srm-cuarzo
- srm-cuarzo.dev
- sway
- sway-contrib.grimshot
- sway-contrib.grimshot.man
- sway-unwrapped
- swayfx
- swayfx-unwrapped
- tewisay
- tinywl
- untrunc-anthwlock
- urn-timer
- vgmtools
- waybar
- waybox
- wayfire
- wayfire-with-plugins
- wayfirePlugins.firedecor
- wayfirePlugins.focus-request
- wayfirePlugins.wayfire-plugins-extra
- wayfirePlugins.wayfire-shadows
- wayfirePlugins.wcm
- wayfirePlugins.wf-shell
- wayfirePlugins.windecor
- wayfirePlugins.wwp-switcher
- wayland-proxy-virtwl
- weston
- wio
- wlprop
- wlroots (wlroots_0_17)
- wlroots.examples (wlroots_0_17.examples)
- xdg-desktop-portal-hyprland
- xwayland-run
- xwayland-run.man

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
GitHub: https://github.com/NixOS/nixpkgs/pull/308516
base-commit: 9ed858272138349b73d22a9c513b3672b4e68ffb
