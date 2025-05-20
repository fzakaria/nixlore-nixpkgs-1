From: "talex5" <talex5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox: videos stall after a couple of frames on NixOS 25.05
Date: Tue, 20 May 2025 15:01:35 +0000
Message-ID: <409093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409093
X-GitHub-Login: talex5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

After upgrading to NixOS 25.05, Firefox (138.0.3) was unable to play videos in YouTube. It would slowly show one or two frames, then stop. The Firefox UI also stopped responding (e.g. can't close the window using the WM). Audio continues for several seconds. It can be stopped with `kill (pgrep firefox)`. Running the version of Firefox from 24.11 under 25.05 has the same problem.

Turning `media.hardware-video-decoding.enabled` off fixes it, but I'm not convinced it's a decoding problem because https://mozilla.github.io/webrtc-landing/gum_test.html Camera has the same problem and doesn't seem to use the decoder (I think this because it doesn't spew logs with `MOZ_LOG="PlatformDecoderModule:5"`, unlike YouTube).

Alternatively, removing `~/.cache/mozilla` fixes the problem for me, but then it fails again after a day or so.


### Steps to reproduce

1. Run `firefox "https://www.youtube.com/"`
2. Click on a video

### Expected behaviour

Video plays

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

`about:support` reports the GPU as `AMD Radeon RX 550 Series (radeonsi, polaris11, ACO, DRM 3.61, 6.12.28)`.

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.28, NixOS, 25.05 (Warbler), 25.05.20250517.848e7b5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(tal): `""`
 - channels(guest): `""`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/yis0kim79binlmqcc7hr3xh0ygykmadf-source`
```
(I'm using flakes, so I don't think the channels mismatch matters, but I'll update it and see)

### Notify maintainers

@lovesegfault @mweinelt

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
GitHub: https://github.com/NixOS/nixpkgs/issues/409093
