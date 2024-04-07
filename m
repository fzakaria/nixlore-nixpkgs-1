From: "DADA30000" <DADA30000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sound suddenly disappears (maybe kernel driver bug?)
Date: Sun, 07 Apr 2024 10:48:52 +0000
Message-ID: <302310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302310
X-GitHub-Login: DADA30000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have an issue, where sound can just suddenly disappear, and when I try to kill pipewire process, it just hangs in D state (uninterruptible sleep), mostly it happens in osu!lazer, but it can also happen randomly sometimes, there wasn't such issue when I was on arch, so I thought I need to report it here before reporting it to kernel bugtracker.
Also tried reporting on pipewire gitlab: https://gitlab.freedesktop.org/pipewire/pipewire/-/issues/3926
Oh and also I get this in dmesg when I kill pipewire: `[  225.681143] usb 4-3: timeout: still 1 active urbs on EP #2`
And this was happening on both LTS and latest kernel

### Steps To Reproduce
Easiest way to reproduce the behavior:
1. Download 20-30 or more beatmaps in osu!lazer
2. Go into beatmap selection screen
3. No sound

### Expected behavior
Sound should not disappear

### Additional context
Any other information can be found in that pipewire issue

### Metadata


```console

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.3, NixOS, 24.05 (Uakari), 24.05.20240403.fd281bd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/n2g5cqwv8qf5p6vjxny6pg3blbdij12k-source`
 
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/302310
