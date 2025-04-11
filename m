From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] cd2netmd-gui: init at 2.1.4
Date: Fri, 11 Apr 2025 20:13:55 +0000
Message-ID: <398002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398002
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here I have packaged the NetMD Wizard Qt-based application that writes audio files to MiniDisc via a NetMD MiniDisc device connected over USB. I have also separately packaged two of the application's dependencies: atracdenc, a standalone CLI encoder/decoder for the ATRAC audio format used on MiniDiscs, and netmd++, a C++ library for NetMD operations that originated within the NetMD Wizard application code.

For the application itself, I packaged v2.1.4. To compile atracdenc I had to use a more recent git commit than the latest git tag, hence the "unstable" version on this dependency.

The binary release of the application is packaged with precompiled binaries for atracdenc and ffmpeg. Here I have done some small source patches to instead invoke these programs from the nix store in the hope of making the package more platform-agnostic. However, I have only tested the output on x86_64-linux.

Due to Qt5 version discrepancies, in order to test this on NixOS 24.11 I had to copy the three `package.nix` files into the `nixos-24.11` branch and build the application there. It works as expected there, including the invocation of ffmpeg to decode audio to PCM and the invocation of atracdenc to encode tracks in LP2 mode before writing them to MiniDisc. (atracdenc is not invoked in the default SP mode because the NetMD device itself handles encoding in this case.)

There is a popular web application that can control both NetMD and Hi-MD devices using WebUSB in Chromium-based browsers, but NetMD Wizard has the advantage of a unique SP "Disc At Once" mode capable of producing gapless MiniDiscs.

## Things done

- Built on platform(s)
  - [X] x86_64-linux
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
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/398002
base-commit: 8209ee56774167d6d3fd3d799f9280b64e1d0f90
