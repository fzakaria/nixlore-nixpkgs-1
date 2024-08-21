From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/17] ffmpeg_4: almost drop
Date: Wed, 21 Aug 2024 20:48:42 +0000
Message-ID: <336401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336401
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Bump almost all of the remaining dependencies on FFmpeg 4, and add a comment about its legacy status so that we can discourage further proliferation and hopefully remove it at some point.

This PR is stacked on top of the following others; please ensure any remaining PRs are reviewed and merged before landing this one:

* https://github.com/NixOS/nixpkgs/pull/327642
* https://github.com/NixOS/nixpkgs/pull/330648
* https://github.com/NixOS/nixpkgs/pull/330657
* https://github.com/NixOS/nixpkgs/pull/331514
* https://github.com/NixOS/nixpkgs/pull/331522
* https://github.com/NixOS/nixpkgs/pull/331558
* https://github.com/NixOS/nixpkgs/pull/331568
* https://github.com/NixOS/nixpkgs/pull/331615
* https://github.com/NixOS/nixpkgs/pull/331623
* https://github.com/NixOS/nixpkgs/pull/331628
* https://github.com/NixOS/nixpkgs/pull/331634
* https://github.com/NixOS/nixpkgs/pull/331636
* https://github.com/NixOS/nixpkgs/pull/331864
* https://github.com/NixOS/nixpkgs/pull/331872
* https://github.com/NixOS/nixpkgs/pull/332035
* https://github.com/NixOS/nixpkgs/pull/332051
* https://github.com/NixOS/nixpkgs/pull/332061
* https://github.com/NixOS/nixpkgs/pull/332111
* https://github.com/NixOS/nixpkgs/pull/336395
* https://github.com/NixOS/nixpkgs/pull/336077
* https://github.com/NixOS/nixpkgs/pull/336110
* https://github.com/NixOS/nixpkgs/pull/336141
* https://github.com/NixOS/nixpkgs/pull/336157
* https://github.com/NixOS/nixpkgs/pull/336164
* https://github.com/NixOS/nixpkgs/pull/336169
* https://github.com/NixOS/nixpkgs/pull/336173
* https://github.com/NixOS/nixpkgs/pull/336177
* https://github.com/NixOS/nixpkgs/pull/336179
* https://github.com/NixOS/nixpkgs/pull/336185
* https://github.com/NixOS/nixpkgs/pull/336187
* https://github.com/NixOS/nixpkgs/pull/336193
* https://github.com/NixOS/nixpkgs/pull/336201
* https://github.com/NixOS/nixpkgs/pull/336410 (by @pabloaul)

All of the package changes that are in any way tricky or potentially controversial were split out into the above PRs. This home straight consists entirely of trivial changes of FFmpeg pins, bumps between upstream versions of the same stability level, and clean backports of simple patches that have already been committed upstream. Everything here has been confirmed to build.

After this PR and the linked ones, the remaining packages depending on `ffmpeg_4` will be:

* `reaper` (binary package; dependent on upstream’s whims)

* `spotify` (binary package; dependent on upstream’s whims)

* `rocmPackages_{5,6}.mivisionx` (both broken for a long time; maybe they’ll update before they become unbroken!)

This turned out to be a bigger project than I thought it would be when I started out, but 34 PRs later, I’m glad to finally see it (almost) completed.

Once all of these PRs are merged, I am going to bump `ffmpeg` to 7 on `staging`, and the real fun can begin.

Result of `nixpkgs-review` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- qstopmotion

  1 package failed to build:

- alephone-apotheosis-x

  27 packages built:

- alephone
- alephone-durandal
- alephone-eternal
- alephone-evil
- alephone-infinity
- alephone-marathon
- alephone-pathways-into-darkness
- alephone-pheonix
- alephone-red
- alephone-rubicon-x
- alephone-yuge
- alephone.icons
- ardour
- ardour_7
- electricsheep
- guvcview
- libsForQt5.ffmpegthumbs
- octavePackages.video
- olive-editor
- pangolin
- rustplayer
- sumo
- ultrastardx
- untrunc-anthwlock
- vulkan-cts
- webcamoid
- xjadeo

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- alephone-apotheosis-x

  30 packages built:

- alephone
- alephone-durandal
- alephone-eternal
- alephone-evil
- alephone-infinity
- alephone-marathon
- alephone-pathways-into-darkness
- alephone-pheonix
- alephone-red
- alephone-rubicon-x
- alephone-yuge
- alephone.icons
- ardour
- ardour_7
- electricsheep
- guacamole-server
- guvcview
- libsForQt5.ffmpegthumbs
- megasync
- octavePackages.video
- olive-editor
- pangolin
- qstopmotion
- rustplayer
- sumo
- ultrastardx
- untrunc-anthwlock
- vulkan-cts
- webcamoid
- xjadeo

Result of `nixpkgs-review` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- sumo

  3 packages built:

- octavePackages.video
- pangolin
- untrunc-anthwlock

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [x] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/336401
base-commit: cb8e0012488c0947bcfbcef402faf65259a53011
