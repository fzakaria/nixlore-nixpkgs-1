From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME Xorg visually freezing in VMware VM
Date: Thu, 11 Jan 2024 01:20:24 +0000
Message-ID: <280159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280159
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Installing NixOS with a NON-GNOME environment inside a VMware VM (in Windows 11 as host), and then using nix channel or flake to migrate to GNOME, when you reboot and you login to GNOME Xorg, the system does not allow to click on menus (it is like “visually” freezing), then if I press a Win key button in my keyboard it updates the screen view, then freezes again until I press again the Win key to invoke the App Menu.

It occurs in a VM environment only in GNOME Xorg. GNOME Wayland works well. It occurs only when you install NixOS with a NON-GNOME environment and then you use your configuration.nix or flake to swap to GNOME.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a VM by VMware Workstation (I assigned 4 GB RAM, 2 CPU cores, enabled 3D Acceleration)
2. Install NixOS with any desktop environment EXCEPT GNOME
3. After installation, use `configuration.nix` file or flakes to install GNOME and reboot
4. Login by selecting GNOME Xorg
5. Try to click on the top-right power menu icon and you should experience a visual freeze. If you press Win keyboard button, it should unfreeze for some seconds and then freeze again if you click on power button again or other desktop items.

### Expected behavior
It should not freeze.

### Notify maintainers
@bobby285271 @hedning @jtojnar @dasj19 @amaxine

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.71, NixOS, 23.11 (Tapir), 23.11.2728.6723fa4e4f1a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280159
