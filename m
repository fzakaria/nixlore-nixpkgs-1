From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Fixes for FFmpeg 7, round 1
Date: Mon, 09 Sep 2024 01:06:01 +0000
Message-ID: <340640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340640
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Fixes build regressions from https://github.com/NixOS/nixpkgs/pull/337855, ~~without~~ introducing an~~y~~ FFmpeg 6 pin~~s~~. I have built all the packages I directly touched here on top of `staging` (except `liquidsoap`).

I didn’t know Xine was still developed, although it seems they’ve gone almost two years without a release. @AndersonTorres would appreciate if you could test it out (rebasing on top of `master` and changing the dependencies to `ffmpeg_7` will work to avoid mass rebuilds).

~~@dali99 @ehmry I don’t use Liquidsoap. I updated the FFmpeg binding package they maintain to the current Git HEAD, [as recommended by upstream](https://github.com/savonet/ocaml-ffmpeg/issues/62#issuecomment-2250620357) for those using FFmpeg 7; they are holding off on cutting a new release as their bindings cannot support both FFmpeg 6 and 7. I have had to bump Liquidsoap to the `rolling-release-v2.3.x` branch to pick up support for the new bindings version. According to their README, our current 2.2.x branch will be retired soon, and minor releases should not cause significant compatibility issues, but there is not a strict guarantee, and they do describe 2.3.x as being in the alpha stage and recommend testing new versions. Please let me know what you think; the alternative is to pin FFmpeg 6 for now.~~

The upstream WebRTC patch has already been deployed to Qt 5 WebEngine without incident, so I’m pretty confident about the Telegram clients.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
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
GitHub: https://github.com/NixOS/nixpkgs/pull/340640
base-commit: b8b02fbd4d104c2b965e443ffe2a00ad59e0a7ac
