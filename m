From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] lomiri.lomiri-system-settings{,-unwrapped,-security-privacy}: init at 1.0.2
Date: Tue, 02 Jan 2024 22:57:05 +0000
Message-ID: <278374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278374
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Working towards #99090.

[Lomiri System Settings](https://gitlab.com/ubports/development/core/lomiri-system-settings) is the main settings app for Lomiri. It's also one of the more integral parts of the `lomiri` shell & experience:
- It's a dependency for building it
- Some of the Ayatana indicators Lomiri displays have buttons that dispatch URL requests into the settings page
- Lomiri's first-time-wizard uses some of its QML modules in its setup pages
  - I don't think we'll keep the wizard enabled in our packaging, since it can't really configure much with the way NixOS works, but it's good to keep in mind that its QML modules get used in other places
- It's also one of the more convenient ways of graphically checking if URL dispatches (session indicator has a button that dispatches into it) and content-hub exchanges (wallpaper page lets you ask other applications for images) work as they should.

![Bildschirmfoto von 2024-01-02 23 08 22](https://github.com/NixOS/nixpkgs/assets/23431373/363003d4-124c-4b3e-979c-24cf355aa2ad)

If my overview of dependencies isn't *super* off, then this should be one of the last big dependencies (if not *the* last big dependency) needed for building the `lomiri` shell.

---

I've submitted everything that I think is good to have for everyone upstream, but some things remain on our end:

1. Replacing the dependency on `lomiri-keyboard` with `maliit-keyboard`. I have so far been unable to get either of them working, but `maliit-keyboard` saves us a dependency. [Debian is also patching this to `maliit-keyboard`](https://salsa.debian.org/ubports-team/lomiri-system-settings/-/blob/8b0a1d5e16668bc5db48075ead1eef8fc77c2899/debian/patches/2000_use-maliit-keyboard-for-language-plugin.patch), and [`lomiri-keyboard` might get replaced by `maliit-keyboard`](https://gitlab.com/ubports/development/core/lomiri-keyboard/-/issues/191), so this seems fine to me.
2. There is an assumption that all plugins store their data under the same shared prefix - this affects plugin finding, loading, and localisation. I'm solving this via an envvar that points at the prefix to use, and a wrapper that symlinks files together & sets the envvar.

To ensure that everything works, I have packaged one of the external plugins (security-privacy) and added a VM test that:

- carefully checks that all pages for internal & wrapped external plugins don't crash & display the expected content, to check if the general wrapping is correct
- verifies that localisation is properly covered by the patch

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
GitHub: https://github.com/NixOS/nixpkgs/pull/278374
base-commit: 51c9129bcf61f8c7341c575d095c4224f48bdc53
