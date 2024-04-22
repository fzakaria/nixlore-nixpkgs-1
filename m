From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `google-chrome` rendering broken on wayland, version M124 (124.0.6367.60)
Date: Mon, 22 Apr 2024 14:25:00 +0000
Message-ID: <306010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306010
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Instead of a normal Chrome interface, a blank window appears

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `google-chrome` 124.0.6367.60 from unstable 
2. Launch `google-chrome-stable`
3. Instead of seeing a normal Chrome window you see a blank window

### Expected behavior
A normal Chrome new tab page.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/50095635/6f8db165-3bf6-49c1-8bda-ea5d5eaed712)

Note: the transparency and blur is my Window rule of my tiling window manager Hyprland. Chrome is still unusable even after disabling that.

### Additional context
I suspect this is related to recent [Mesa update](https://github.com/NixOS/nixpkgs/pull/301941).

This happened after #305145 got merged and mesa 24.0.5 hit unstable yesterday.
I suspect this is either of those problem.

### Notify maintainers

@emilylange @networkException 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.7-cachyos, NixOS, 24.05 (Uakari), 24.05.20240421.6143fc5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/cc0ribc27c349w1v2anrby7z8kigy5pq-source`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306010
