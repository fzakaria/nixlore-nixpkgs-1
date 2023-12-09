From: "dan-smetana" <dan-smetana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 23.11: Gnome Session Crash
Date: Sat, 09 Dec 2023 15:08:19 +0000
Message-ID: <273148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273148
X-GitHub-Login: dan-smetana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After upgrading to nixos 23.11, I'm no longer able to start an X11 gnome session. It crashes with the "Oh no! Something has gone wrong" error. Starting a Wayland session works fine.

### Steps To Reproduce
1. Install nixos 23.11.
2. When logging in choose "Gnome on Xorg"

### Expected behavior
Gnome on Xorg should work without any issues just like it does on nixos 23.05.

### Screenshots
I couldn't grab a screenshot. All I can see is the "oh no" error.

### Additional context
I use an NVIDIA graphics card (GTX 3090).

I managed to grab the following from journalctl: [journalctl.txt](https://github.com/NixOS/nixpkgs/files/13624491/journalctl.txt)

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.65, NixOS, 23.11 (Tapir), 23.11.20231207.b4372c4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
(I use flakes so I imagine that the "channels" bit above doesn't matter)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273148
