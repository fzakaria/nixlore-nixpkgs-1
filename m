From: "Jackaed" <Jackaed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenGL driver failure on unstable after update
Date: Sun, 14 Jan 2024 20:41:32 +0000
Message-ID: <281009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281009
X-GitHub-Login: Jackaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
OpenGL driver failure after most recent update on unstable channel.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `MESA_LOADER_DRIVER_OVERRIDE=zink glxinfo | grep 'renderer string'` before upgrade, get result OpenGL renderer string: zink Vulkan 1.3(AMD Radeon Graphics (RADV REMBRANDT) (MESA_RADV)).
2. Upgrade to newest unstable nixpkgs.
3. Get result: DRI3 not available failed to load driver: zink

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.0, NixOS, 24.05 (Uakari), 24.05.20240113.9b19f5e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/edward/.nix-defexpr/channels/nixpkgs`
```
Please note that this causes steam to fail to launch on my system. My system is a Lenovo ThinkPad T14s Gen3 AMD, with a Ryzen 7 6850u. 
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281009
