From: "cronyakatsuki" <cronyakatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nouveau Gsp loading freezes system
Date: Sat, 02 Mar 2024 19:56:35 +0000
Message-ID: <292860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292860
X-GitHub-Login: cronyakatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Using kernel version 6.7 or 6.8 and enabling nouveau gsp loading freezes my system, but loading regular nvidia driver's system run's completely fine. I'm on a nvidia optimus laptop with an amd cpu.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `boot.kernelPackages = pkgs.linuxPackages_latest;`
2.  Enable gps loading using:
```nix
boot.kernelParams = [
  "nouveau.config=NvGspRM=1"
  "nouveau.debug=info,VBIOS=info,gsp=debug"
];
```
3. Reboot
4. get suprised with a frozen system

### Expected behavior
System boots up normally and am able to use nvk with gsp drivers.

### Additional context
If I make sddm and plasma use x11, the system won't freeze until atleast I don't load any vulkan program or I shutdown/reboot.

If I keep them on wayland the moment sddm should load, or plasma the system just freezes and I have to do a hard poweroff.

Journalctl -b logs for a boot with sddm set to wayland, [gsp.txt](https://upfast.cronyakatsuki.xyz/files/gsp.txt)

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.6, NixOS, 24.05 (Uakari), 24.05.20240229.1536926`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/lwyjz70qh12nq6cb7fixl85vryzxqm3c-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292860
