From: "souxd" <souxd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: palemoon-bin: ffmpeg linker doesnt pick on the current package dynamic libs
Date: Wed, 09 Apr 2025 10:36:22 +0000
Message-ID: <397327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397327
X-GitHub-Login: souxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

the ffmpeg linker in the UXP sourcecode tries to load the dynamic libs from a list
https://repo.palemoon.org/MoonchildProductions/UXP/src/branch/master/dom/media/platforms/ffmpeg/FFmpegRuntimeLinker.cpp#L38

On nixpkgs (unstable), the "ffmpeg" package currently uses ffmpeg 7, which has libavcodec.so.61 and the list stops at libavcodec.so.60, for example. This means palemoon wont be able to load these libs. This would be better fixed upstream, but as a workaround on nixpkgs the nix expression could use ffmpeg_6 in the mean time

### Steps to reproduce

Start palemoon and try to play a video that palemoon needs the ffmpeg runtime libs instead of the static libmoz* libs.
ex: [LINK REMOVED]

### Expected behaviour

The video should play without any issues

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.0, NixOS, 25.05 (Warbler), 25.05.20250201.3a22805`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/home/souxd/.config/nix/inputs/nixpkgs`

### Notify maintainers

@OPNA2608 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/397327
