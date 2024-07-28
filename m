From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] {qt5,qt6}.qtwebengine: add patches for FFmpeg 7
Date: Sun, 28 Jul 2024 13:22:10 +0000
Message-ID: <330648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330648
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

More FFmpeg 4 removals.

This adds [an FFmpeg patch](https://gitlab.archlinux.org/archlinux/packaging/packages/ffmpeg/-/blob/36e0e888b34c934cd090f8dd00eefaeaf27b3f71/add-av_stream_get_first_dts-for-chromium.patch) to expose an accessor for a private field that Chromium still uses, from Chromium’s gigantic vendored repository. That kind of sucks, but it’s better than being stuck on FFmpeg 4. Arch, Void, and Alpine – hardly patch‐happy distros – all carry this patch in their FFmpeg package. It should have no effect on other packages, except maybe if someone is using Nixpkgs to do development, copies some code from Chromium, and doesn’t realize that they’re depending on an API that isn’t in upstream FFmpeg. The alternative would be to have a package option to include it or not, and make Qt WebEngine build another FFmpeg, but I’m not convinced that’s better.

These changes should help with devendoring FFmpeg from the actual Chromium packages, too, but I haven’t looked into that. @emilylange implied that it might be tricky due to Electron packages reusing the same derivation logic but being based on old Chromium versions. If anyone wants to try, I can help out, but it doesn’t directly relate to our `ffmpeg_4` package so I didn’t pursue it.

Marked as a draft for now because I’m still running the `nixpkgs-review`.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/330648
base-commit: fc5e08c73022f96cfeaefa2e087e8b713d47d201
