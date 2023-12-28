From: "oliviacrain" <oliviacrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ibus: 1.5.28 -> 1.5.29
Date: Thu, 28 Dec 2023 21:59:24 +0000
Message-ID: <277423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277423
X-GitHub-Login: oliviacrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

https://github.com/ibus/ibus/releases/tag/1.5.29
https://github.com/ibus/ibus/releases/tag/1.5.29-rc1

This update is motivated by upstream changes that make this package build reproducibly when using parallel `make`.

See: #230290

Changes:
- Adds libdbusmenu-gtk3 dependency, now required for appindicator support
- Adds workaround for interaction between `AX_PROG_{CC,CXX}` autoconf macro and unwrapped GCC binaries (see #21751)
- Patches generated version number to remove incorrect `-rcX` suffix
- Removes upstreamed patches, rebases `build-without-dbus-launch.patch`
- Formatted with `nixpkgs-fmt`

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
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

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- gnomeExtensions.easyScreenCast

  82 packages built:

- adapta-gtk-theme
- budgie.budgie-control-center
- budgie.budgie-control-center.debug
- budgie.budgie-desktop
- budgie.budgie-desktop-with-plugins
- budgie.budgie-gsettings-overrides
- budgiePlugins.budgie-analogue-clock-applet
- budgiePlugins.budgie-user-indicator-redux
- cinnamon.cinnamon-gsettings-overrides
- emacsPackages.ac-mozc
- emacsPackages.mozc
- emacsPackages.mozc-cand-posframe
- emacsPackages.mozc-im
- emacsPackages.mozc-popup
- emacsPackages.mozc-temp
- enlightenment.econnman
- enlightenment.ecrire
- enlightenment.efl
- enlightenment.enlightenment
- enlightenment.ephoto
- enlightenment.evisum
- enlightenment.rage
- enlightenment.terminology
- gnome-browser-connector
- gnome.gnome-control-center
- gnome.gnome-control-center.debug
- gnome.gnome-flashback
- gnome.gnome-panel-with-modules
- gnome.gnome-session
- gnome.gnome-session.debug
- gnome.gnome-session.sessions
- gnome.gnome-shell
- gnome.gnome-shell.debug
- gnome.gnome-shell.devdoc
- gnome.gnome-terminal
- gnome.gnome-tweaks
- gnome.nixos-gsettings-overrides
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- ibus
- ibus-engines.anthy
- ibus-engines.hangul
- ibus-engines.kkc
- ibus-engines.libpinyin
- ibus-engines.libthai
- ibus-engines.m17n
- ibus-engines.mozc
- ibus-engines.openbangla-keyboard
- ibus-engines.rime
- ibus-engines.table
- ibus-engines.table-chinese
- ibus-engines.table-others
- ibus-engines.typing-booster
- ibus-engines.typing-booster-unwrapped
- ibus-engines.uniemoji
- ibus-with-plugins
- ibus.dev
- ibus.installedTests
- latte-dock
- libsForQt5.kdeplasma-addons
- libsForQt5.plasma-desktop
- mlterm
- mlterm-wayland
- mojave-gtk-theme
- pantheon.elementary-greeter
- pantheon.elementary-session-settings
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-with-indicators
- phosh
- phosh-mobile-settings
- polychromatic
- python310Packages.pythonefl
- python310Packages.pythonefl.dist
- python311Packages.pythonefl
- python311Packages.pythonefl.dist
- snippetexpanderx
- snippetpixie
- vimix-gtk-themes
- whitesur-gtk-theme

Result of `nixpkgs-review` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- gnomeExtensions.easyScreenCast
- ibus-engines.openbangla-keyboard

  81 packages built:

- adapta-gtk-theme
- budgie.budgie-control-center
- budgie.budgie-control-center.debug
- budgie.budgie-desktop
- budgie.budgie-desktop-with-plugins
- budgie.budgie-gsettings-overrides
- budgiePlugins.budgie-analogue-clock-applet
- budgiePlugins.budgie-user-indicator-redux
- cinnamon.cinnamon-gsettings-overrides
- emacsPackages.ac-mozc
- emacsPackages.mozc
- emacsPackages.mozc-cand-posframe
- emacsPackages.mozc-im
- emacsPackages.mozc-popup
- emacsPackages.mozc-temp
- enlightenment.econnman
- enlightenment.ecrire
- enlightenment.efl
- enlightenment.enlightenment
- enlightenment.ephoto
- enlightenment.evisum
- enlightenment.rage
- enlightenment.terminology
- gnome-browser-connector
- gnome.gnome-control-center
- gnome.gnome-control-center.debug
- gnome.gnome-flashback
- gnome.gnome-panel-with-modules
- gnome.gnome-session
- gnome.gnome-session.debug
- gnome.gnome-session.sessions
- gnome.gnome-shell
- gnome.gnome-shell.debug
- gnome.gnome-shell.devdoc
- gnome.gnome-terminal
- gnome.gnome-tweaks
- gnome.nixos-gsettings-overrides
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- ibus
- ibus-engines.anthy
- ibus-engines.hangul
- ibus-engines.kkc
- ibus-engines.libpinyin
- ibus-engines.libthai
- ibus-engines.m17n
- ibus-engines.mozc
- ibus-engines.rime
- ibus-engines.table
- ibus-engines.table-chinese
- ibus-engines.table-others
- ibus-engines.typing-booster
- ibus-engines.typing-booster-unwrapped
- ibus-engines.uniemoji
- ibus-with-plugins
- ibus.dev
- ibus.installedTests
- latte-dock
- libsForQt5.kdeplasma-addons
- libsForQt5.plasma-desktop
- mlterm
- mlterm-wayland
- mojave-gtk-theme
- pantheon.elementary-greeter
- pantheon.elementary-session-settings
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-with-indicators
- phosh
- phosh-mobile-settings
- polychromatic
- python310Packages.pythonefl
- python310Packages.pythonefl.dist
- python311Packages.pythonefl
- python311Packages.pythonefl.dist
- snippetexpanderx
- snippetpixie
- vimix-gtk-themes
- whitesur-gtk-theme

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/277423
base-commit: b5c956262d950cd2accccbe6a1e7fe768d5efaad
