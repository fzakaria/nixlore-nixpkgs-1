From: "YarekTyshchenko" <YarekTyshchenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: teams-for-linux: 1.13.1 Screen sharing broken when recording
Date: Tue, 15 Apr 2025 07:58:13 +0000
Message-ID: <398791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398791
X-GitHub-Login: YarekTyshchenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When screen sharing normally teams uses VP8 codec, if either user hits record, teams immediately switches to h264 codec, and screen sharing now shows black screen until the call is restarted.

Linking interesting issue with Electron and codec choice: https://github.com/jitsi/docker-jitsi-meet/issues/981

I'm hoping theres either a way to make h264 work, or force it to always be VP8 regardless of recording status, but I feel like that's unlikely probably because of the way it saves the video for recording.

Its also interesting that screen sharing and record works fine when running Teams WPA in firefox, but I will investigate a little more as time allows

It may also be nice to figure out why VP8 or h264 isn't using hardware acceleration on capture, but I can live without it.

### Steps to reproduce

- Have two people on linux call each other, and share screen
- Open More > Settings > Call Health
- Start screen sharing
- Observe Sent or Received codec type
- Start recording
- Observe codec type switching, and receiver of screen share getting a black screen

### Expected behaviour

Screen sharing should work despite switching to a different codec or should be just forced to always be h264

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87, NixOS, 24.11 (Vicuna), 24.11.716947.26d499fc9f1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.11, unstable"`
 - channels(yarek): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


### Notify maintainers

@muscaln @qjoly @chvp @khaneliman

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
GitHub: https://github.com/NixOS/nixpkgs/issues/398791
