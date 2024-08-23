From: "AchmadFathoni" <AchmadFathoni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 'IPsec Settings...' button greyed out in Plasma L2TP networkmanager GUI
Date: Fri, 23 Aug 2024 02:04:29 +0000
Message-ID: <336660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336660
X-GitHub-Login: AchmadFathoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When adding L2TP VPN connection in Plasma networkmanager, I can't set IPsec password since the relevant button is greyed out. This bug affect other user as in [here](https://discourse.nixos.org/t/ipsec-setting-on-kde-plasma/17342).

I think I found the trouble. The current nixpkg's path [patch](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/tools/networking/networkmanager/l2tp/fix-paths.patch) is no longer applicable for networkmanager L2TP 1.20.16 since [utils.c](https://github.com/nm-l2tp/NetworkManager-l2tp/blob/main/shared/utils.c) is modified so `nm_find_ipsec` & `nm_find_l2tpd` is now in another line number.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Put `networking.networkmanager.enableStrongSwan = true;` in configuration.nix
2. Open **Wi-Fi & Networking** menu in **System Settings** window
3. Open create **Layer 2 Tunneling Protocol (L2TP)** window

### Expected behavior
After enabled the network manager strongswan, this button should be available.

### Screenshots
![Example](https://discourse.nixos.org/uploads/default/original/2X/5/5ace824da28297b547f0e6c5e5ac3a461af8242b.png)

### Notify maintainers
@abbradar @obadz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.40, NixOS, 24.05 (Uakari), 24.05.20240717.c716603`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05"`
 - nixpkgs: `/nix/store/sj9yrq21wbbfr5715hys3laa2qd6x471-source
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336660
