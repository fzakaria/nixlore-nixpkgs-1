From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] swift: don't mix and match libcxx on darwin
Date: Sun, 25 Feb 2024 03:39:13 +0000
Message-ID: <291290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291290
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

now https://github.com/NixOS/nixpkgs/issues/269548 is fixed this workaround to use llvmPackages_15 but the libcxx from the default llvmPackages is no longer required. Remove the workaround as it complicates unifying the libcxx/libcxxabi builds.

testing: limited

Result of `nixpkgs-review` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- anki
- anki.dist
- anki.doc
- anki.man
- mnemosyne
- mnemosyne.dist
- mpc-qt

  5 packages failed to build:

- dmlive
- sourcekit-lsp
- supersonic
- tomato-c
- wtwitch

  54 packages built:

- ani-cli
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- dra-cla
- feishin
- ff2mpv
- ff2mpv-go
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- hydrus
- hydrus.doc
- invidtui
- jellyfin-media-player
- klipperscreen
- mov-cli
- mov-cli.dist
- mpv
- mpv-unwrapped
- mpv-unwrapped.dev
- mpv-unwrapped.doc
- mpv-unwrapped.man
- photoqt
- pipe-viewer
- pipe-viewer.devdoc
- plex-media-player
- python311Packages.mpv
- python311Packages.mpv.dist
- python312Packages.mpv
- python312Packages.mpv.dist
- somafm-cli
- subtitleedit
- swift
- swift-format
- swift.man
- swiftPackages.XCTest
- swiftPackages.clang
- swiftPackages.stdenv
- swiftPackages.swift-docc
- swiftPackages.swift-driver
- swiftPackages.swift-unwrapped
- swiftPackages.swift-unwrapped.dev
- swiftPackages.swift-unwrapped.doc
- swiftPackages.swift-unwrapped.lib
- swiftPackages.swift-unwrapped.man
- swiftPackages.swiftNoSwiftDriver
- swiftPackages.swiftNoSwiftDriver.man
- swiftPackages.swiftpm
- swiftPackages.xcbuild
- xcodes
- youtube-tui
- ytfzf
- ytui-music

## Description of changes

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/291290
base-commit: c453cb662cc834118e0f548d9339604ca4673e9e
