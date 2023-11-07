From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] event-calendar: init at unstable-2023-04-20
Date: Tue, 07 Nov 2023 12:39:41 +0000
Message-ID: <266052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266052
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This is an installer/uninstaller script for the [Event Calendar](https://store.kde.org/p/998901/) plasmoid. `install-event-calendar` either locally installs or updates the plasmoid as necessary, and `uninstall-event-calendar` removes it. Because of Zren/plasma-applet-eventcalendar#352, I'm currently pulling in [gaganpreet's Google Calendar fix](https://github.com/gaganpreet/plasma-applet-eventcalendar/tree/google-calendar-fix) until it gets resolved in the main repo.

I'm requesting comments as to how to proceed: I'm not sure about the standard way to do this, or whether we could generalise this for other plasmoids. My idea is that this could be supplemented with a [Plasma Manager](https://github.com/pjones/plasma-manager) or Home Manager module that automatically runs the installation script. Upon removal, the module would manually call `kpackagetool -t Plasma/Applet -r org.kde.plasma.eventcalendar`, as `uninstall-event-calendar` would no longer exist.

The install and uninstall scripts are not plasmoid-specific; if this is an acceptable way to do things, we could also allow these scripts to be more generally available. I'm currently sitting on a [virtually identical derivation](https://github.com/ProminentRetail/nixpkgs/commit/200ed5d9042a2f1b2fbb17c216a87224c1ce04d6) for [Weather Widget](https://github.com/blackadderkate/weather-widget-2) that uses the exact same install/uninstall scripts.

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/266052
base-commit: b65c02d28fd7a83af259b8f0db8ebddfdebbf275
