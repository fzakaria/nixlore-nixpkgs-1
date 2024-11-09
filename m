From: "koiuo" <koiuo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `services.spotifyd` generates incorrect/incomplete systemd service
Date: Sat, 09 Nov 2024 18:31:57 +0000
Message-ID: <354825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354825
X-GitHub-Login: koiuo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I noticed multiple issues with the service

- when used with per-user PipeWire daemon (pipewire-pulse), and I'd suspect normal pulse too, it will fail to play due to the inability to create temporary files
```
Failed to create secure directory (//.config/pulse): No such file or directory
```
- when used with systemWide PipeWire/PulseAudio daemon, it won't be able to connect due to missing groups (`pulse-access` or `pipewire`)
```
Audio Sink Error Connection Refused: <PulseAudioSink> Connection refused
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. enable service with the following config (deprecated `.config` options is used due to another issue #354828)
```
    services.spotifyd = {
      enable = true;
      config = ''
        [global]
        backend = "pulseaudio"
      '';
    };
```
2. try playing anything
3. observe the daemon failing with an error

### Expected behavior
Generated systemd unit should allow to either
A) specify the user under which the daemon should be launched
B) specify extra groups for the default user
C) derive extra groups (`pipewire`, `pulse-access`) automatically by inspecting the rest of the system configuration

A and C can be combined

### Notify maintainers

@matt1432
#344198

### Metadata
```
 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.48, NixOS, 24.05 (Uakari), 24.05.20240830.6e99f2a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/1h99qq6970gkx3j0m9w4yrrl9y99y1nk-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354825
