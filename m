From: "nonetrix" <nonetrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ares emulator doesn't have Vulkan packages included so fails to boot N64 games
Date: Mon, 24 Jun 2024 15:45:20 +0000
Message-ID: <322204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322204
X-GitHub-Login: nonetrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The package for the Ares emulator doesn't seem to include Vulkan packages so it will return `Vulkan init failed: No RDP rendering support` if you try to run a Nintendo 64 game. Other cores that don't use Vulkan are unaffected

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Ares
2. Load N64 game
3. See error in console
4. See glitched or black screen

### Expected behavior
The game works

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/45698918/b1ec456a-47b5-4d78-8ab7-9e45065d0ea9)

### Additional context
see similar issue: https://github.com/NixOS/nixpkgs/pull/303880
Ares issue before I realized it was likely NixOS: https://github.com/ares-emulator/ares/issues/1511
GPU: RX 6800
Driver install setup: https://github.com/nonetrix/nixdots/blob/master/amd-gpu.nix

### Notify maintainers
@Madouura @AndersonTorres

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.6, NixOS, 24.11 (Vicuna), 24.11.20240622.a71e967`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/yqy82fn77fy3rv7lpwa9m11w3a2nnqg5-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322204
