From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ruffle: reformat, refactor, nightly-2024-03-25 -> nightly-2024-05-01
Date: Thu, 02 May 2024 00:22:06 +0000
Message-ID: <308399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308399
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Brings Ruffle from nightly-2024-03-25 to nightly-2024-05-01. Also, reformats to the new RFC style. Also, refactors to remove usage of `rec`. The reformat and refactor themselves do not cause a rebuild.

Notable upstream changes include:
- Various AVM1 and AVM2 fixes and improvements
- Support for tab focus
- Updates to a few dependencies
- A fix for window scaling on Wayland
- The addition of a "recents" section in the File menu

Changelog
- desktop: Fix window title after closing the file
- avm2: Properly push coerced value back to stack in optimizer for Coerce op
- core: Add basic support for Tab key behavior
- core: Reverse tab order on Shift+Tab
- avm1: Support `MovieClip.tabChildren`
- desktop: show translated string for currently selected language
- avm2: Stub DisplayObject.metaData
- core: Improve order of automatic tab ordering
- desktop: Cleanup warning boilerplate from preferences reader
- core: Render yellow rectangular highlight on keyboard focus
- core: Default value logic for `MovieClip.tabEnabled`
- desktop: Implement bookmarks
- desktop: Add preference to change storage backend
- core,avm1: Add support for controlling focus highlight with `_focusrect`
- desktop: Fix gui scale on launch on wayland
- core: Ignore non-tabbable objects from tab ordering
- avm2: Add basic state merging for forward jumps to optimizer
- input: Add support for `NumLock`
- avm1: Fix `onKeyUp` and `onKeyDown` events for Button
- core: Add focus tracker to debug UI
- desktop: Initial Bundle support (.ruf files, and directories)
- Use correct coordinates for hitTest
- desktop: Remove --timedemo support
- Fix two bugs that caused wrong query parameters with navigateToURL
- avm2: Add support for sparse arrays
- avm1: Correct `getBounds` properties order
- avm2: Store Class instead of QName as superclass of Class
- avm2: Fix regression to do with not registering superclasses in the right order
- core: Dispatch `rollOut`/`rollOver` events on focus change and Tab
- avm2: Remove "namespace not matching" message
- avm2: Add IS_QNAME flag to Multiname, improve XML name matching
- avm2: Add missing overrides to `Stage` and stub `TextSnapshot`
- core: Update focus highlight reset logic for SWF9+
- avm2: Add Stage.softKeyboardRect
- desktop: Implement recents
- avm2: Override inapplicable properties in `TextLine`
- avm2: Implement `tabEnabled`, `tabIndex`, and `tabChildren`
- avm2: Implement `InteractiveObject.focusRect` and add tests
- core: Handle setting tabIndex to -1

https://github.com/ruffle-rs/ruffle/releases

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
GitHub: https://github.com/NixOS/nixpkgs/pull/308399
base-commit: 36f4b3c38d750c8ae5f5b96da94d4dc312fc297f
