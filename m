From: "alper-han" <alper-han@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] video-subtitle-extractor: init at 2.2.0
Date: Wed, 04 Jun 2025 09:38:40 +0000
Message-ID: <413855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413855
X-GitHub-Login: alper-han
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Software developed to extract subtitle files from video files (Hardcoded Subtitles - Burned-in Subtitles)
After specifying the area where the subtitles are located, it extracts image frames from the whole video and parses the text.
This package uses FFMPEG and Vulkan/NCNN. to run pre-trained model files.
It exports them to a subtitle file or text file with the duration.

The dependencies needed to compile the package required a special version.
Some of these were not available or were causing problems.
At the moment the program runs on CPU , the features I tried seemed to work fine but may need to be tested.
(Cuda support is currently unavailable)

Paths or many structures were not well suited for NixOS.
So I had to make some changes as a solution.

Please do not hesitate to help if there is an error in packaging or any other situation.
I can only package for linux because I don't have a mac.

Probably the packaging could have been a bit different.

This was forked from the original repo and is an improved version.
Probably the original repo stopped development.
Fork source: https://github.com/YaoFANGUK/video-subtitle-extractor/

Github: https://github.com/eritpchy/video-subtitle-extractor
Releases: https://github.com/eritpchy/video-subtitle-extractor/releases/
Readme: https://github.com/eritpchy/video-subtitle-extractor/blob/main/README_en.md

![resim](https://github.com/user-attachments/assets/5dd2049d-447b-4e3c-a78f-b92e9e8edfdd)

Close: https://github.com/NixOS/nixpkgs/issues/386844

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
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/413855
base-commit: 02870e2b5fc4b9f3af726b0778e5be0292aa5c8c
