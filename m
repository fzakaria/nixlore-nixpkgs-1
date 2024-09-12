From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gzdoom: Vulkan not working
Date: Thu, 12 Sep 2024 04:13:58 +0000
Message-ID: <341289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341289
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm trying to use GZDoom, but the Vulkan backend isn't working. No errors, but it will silently fall back to OpenGL. Apparently this is the case if GZDoom can't find the correct Vulkan drivers.

I have a Radeon RX 5700 XT, so my GPU definitely supports Vulkan.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Load basic [Doom IWAD](https://github.com/freedoom/freedoom/releases/download/v0.13.0/freedoom-0.13.0.zip) without any mods
2. press `esc` then `~`

At the end of its loading it should say what renderer it is using

This is a screenshot of it running with Vulkan from someone else's system:
![image](https://github.com/user-attachments/assets/242d772a-9c34-4a71-80f6-24bc39d574c4)

This is a screenshot of what it looks like when it's using OpenGL:
![Screenshot_2024-09-11_21-11](https://github.com/user-attachments/assets/27759010-175a-4c6c-b3e5-4b9c35a5b85b)

Note the `GL_*` lines.

### Expected behavior
GZDoom uses Vulkan

### Notify maintainers

@azahi @Lassulus

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.7, NixOS, 24.11 (Vicuna), 24.11.20240906.574d1ea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/cassidy/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/cassidy/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/cassidy/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/cassidy/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/dzs6wmlzg8hdh9mjailpghvxrzs43jdn-lix-2.91.0/share`
 - nixpkgs: `/nix/store/5w3dp0m37794iffsbm9vd9f1xmmhda6i-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341289
