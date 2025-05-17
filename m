From: "JulianFP" <JulianFP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: signal-desktop: Can't find any call audio devices (Regression!)
Date: Sat, 17 May 2025 13:42:11 +0000
Message-ID: <407967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407967
X-GitHub-Login: JulianFP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When using the signal-desktop package (signal-desktop-bin not affected!) signal calls don't have any audio (it neither records audio nor plays back audio). When going into the preferences under the "Calls" tab it says that no audio devices are available. This is not the case in signal-desktop-bin and is a regression due to https://github.com/NixOS/nixpkgs/pull/399198 (since the source version where calls are broken is the default now).

This might be related to the fact that while signal uses electron-provided alsa for audio playback of video attachments etc. it uses pulseaudio for calls, see https://github.com/signalapp/Signal-Desktop/issues/6606

It would be great to get this resolved before the 25.05 release since this will break signal calls for everybody migrating from 24.11.

### Steps to reproduce

- Start the signal-desktop package in latest nixos-unstable or 25.05 beta (not signal-desktop-bin!)
- Go into the Calls tab in preferences or try to make a call with somebody

### Expected behaviour

It should list all available audio devices like signal-desktop-bin does

### Screenshots

![Image](https://github.com/user-attachments/assets/996bba7d-659a-4645-8f4f-ac34b7d6cafa)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.6, NixOS, 25.05 (Warbler), 25.05.20250515.e06158e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/nl5ifag4sr61bn1m93cf0gng42gk6ili-126fp22lvqmnfv1p290vcpmbf8yab4a5-source`

### Notify maintainers

@marcin-serwin @teutat3s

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
GitHub: https://github.com/NixOS/nixpkgs/issues/407967
