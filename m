From: "httpdev" <httpdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] davinci-resolve and davinci-resolve-studio: fix panel support and add missing applications
Date: Fri, 03 Jan 2025 20:54:43 +0000
Message-ID: <370719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370719
X-GitHub-Login: httpdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit fixes #366384, #364991, #364646, and possibly (untested) #168789.

It also adds several applications that are bundled with Resolve but were not supported yet:
- DaVinci Control Panels Setup
- DaVinci Remote Monitor
- Blackmagic RAW Player
- Blackmagic RAW Speed Test
- External Python scripting

This required some refactoring, so I am submitting this PR for discussion and expect that it would require some changes before accepting.

Changes:
 - Adds a number of missing dependencies required by the new applications.
 - The binary libraries required for the panels to work are now unpacked from `share/panels/dvpanel-framework-linux-x86_64.tgz` into `lib` so that they can be found from within the FHS environment.
 - The FHS environment formerly directly executed `bin/resolve` via `runScript` (discarding command line arguments). This did not allow to run the other supplied applications in the same FHS, therefore it now functions as a wrapper that can be called with the command+arguments to run. For debugging, the package also has a `bin/davinci-resolve-*-fhs` command, which starts a shell in the FHS environment.
 - The main package is now created using `symlinkJoin` to have better control of which files are linked where. The main package only includes the application links in `bin/`, udev rules in `etc/udev/rules.d/`, and desktop items in `share/applications/`.
 - The `udev` rules now follow the same naming and priority as when installing Resolve on Non-NixOS. These files were formerly only mapped from the unpacked archive (`99-*.rules`), but in the Resolve install script they are actually modified and a new file is added for the dongle, which results in `75-davincipanel.rules`, `75-davincikb.rules`, and `75-sdx.rules` (new).
 - Desktop items for the new applications are added and the main desktop item now has `mimeTypes` set.
 - MIME types XML and icons are installed into the XDG directory structure
 - A `longDescription` is added to hint to the fact that the package needs to be added to `services.udev.packages` in order for the panels to work, which was not documented, and includes comments about scripting.

I have tested using a DaVinci Resolve Micro Panel and DaVinci Resolve Speed Editor, which work including updating the firmware using the Control Panels Setup application. I do not have access to panels with a display, so I am not sure if they require the supplied daemon, which would require additional setup.

External scripting works with DaVinci Resolve Studio. Icons are correctly displayed on GNOME, Resolve project files (.drp) are correctly opened by Resolve, and RAW file (.braw) open the RAW player (see the three clips that can be downloaded on [this page](https://www.blackmagicdesign.com/products/blackmagicraw) for testing).

I have tested the automatic update script and it still works as far as I can tell.

## Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [X] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/370719
base-commit: c5220bcad8d7e599432db935f1159a81d5019dd4
