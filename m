From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] Lomiri shell package, modules & tests: init
Date: Sat, 02 Mar 2024 20:46:09 +0000
Message-ID: <292872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292872
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Working towards #99090.

Inits:

- [`lomiri.lomiri`](https://gitlab.com/ubports/development/core/lomiri), the [Lomiri Shell](https://lomiri.com/)
- [`lomiri.lomiri-session`](https://gitlab.com/ubports/development/core/lomiri-session), scripts & data files for starting a Lomiri session
- A module for enabling the Lomiri DE
- A test to check if
  - Lomiri launches
  - Basic app expectations work
  - Basic inter-app behaviour works
  - Ayatana Indicators are usable

And various fixes to Lomiri components, now that a test can be run for them.

  Some pictures, after installing it on spare hardware
![screenshot20240411_134047572](https://github.com/NixOS/nixpkgs/assets/23431373/f16117c6-e8fe-41e8-a7c3-db194949043a)
![screenshot20240411_163943601](https://github.com/NixOS/nixpkgs/assets/23431373/e9841514-e2ee-4427-9866-9dac56766d96)

Checklist:
- [x] Submit some patches upstream
- [x] Decide if we should disable the first time wizard in general (i'm not sure if it's of much use for us)
  - Decision: Will just patch it out, it mostly just asks the stuff that should be set up by the system config already.
- [x] Decide where the nixos module should be put (there might be an ongoing effort to start moving those outside of `services.xserver`: https://github.com/NixOS/nixpkgs/pull/292141)
  - ~~Decision: For now, `services.xserver.desktopManager.lomiri` is prolly fine. If there's any developments on the linked PR, then I might change it to `services.desktopManager.lomiri` (although we'd also need a display technology agnostic `services.displayManager.lightdm` for the Wayland `services.displayManager.lightdm.greeters.lomiri`).~~
  - Decision: With #291913 merged, names are now `services.desktopManager.lomiri` (no longer implying X11) and `services.xserver.displayManager.lightdm.greeter.lomiri` (`lightdm` is yet to be moved out of `services.xserver`)
- [x] Clean up the module, check what's really necessary, resolve leftover errors
  - Left some TODOs for myself when further stuff gets upstreamed, rest looks fine to me.
- [x] Apparently, Debian got the lomiri greeter working? Check if we can get that working too
  - Got the greeter working
- [x] Release notes entry about Lomiri availability
  - Entry has been written, sprinkling in some details about what it & our state of it is. Not sure if it's too much, happy about feedback on it.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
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

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/292872
base-commit: 5d0b251de2371acca2bdb6b79a602a68b71a8f97
