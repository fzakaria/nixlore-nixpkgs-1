From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/alsa: rebirth from the ashes
Date: Sun, 25 Aug 2024 21:59:36 +0000
Message-ID: <337345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337345
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

The ALSA module was essentially removed in 3eeff547, with the main motivation of avoiding confusion as to what `sound.enable` really meant.

As that could be achieved with a simple rename, this change brings back the module in full force under the `hardware.alsa` namespace (with clear beware signs for the pulse and pipewire folks) and adds a lot of useful extra features. These include

 - `defaultDevice` to set the default playback and capture devices

 - `cardAliases`,`deviceAliases` to assign meaningful names to sound cards and devices (instead of say, `hw:0,1`)

 - `controls` to create virtual volume controls

 - `enableRecorder` to easily configure a loopback device to record the computer audio

 - fixes to the udev restore rules


## Things done

- Tested
  - [x] `enableRecorder`, by capturing from `pcm.recorder`
  - [x] `defaultDevice.playback` and `defaultDevice.capture`
  - [x] changing audio at runtime using `ALSA_AUDIO_IN`, `ALSA_AUDIO_OUT`
  - [x] `cardAliases`
    - [x] with different cards on the same driver
  - [x] `deviceAliases`
  - [x] `controls`
  - [x] card settings restore on boot
- [x] Built and checked the manual (nix build -f nixos/release.nix manual.x86_64-linux)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/337345
base-commit: 7cf092925906d588daabc696d663c100f2bbacc6
