From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Systemd-based stage-1 initrd can't mount the root partition if it's inside LVM
Date: Sat, 21 Sep 2024 20:26:40 +0000
Message-ID: <343566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343566
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Systemd-based stage-1 initrd can't mount the root partition if it's inside LVM, it just hang 1m30s on "A start job is running for" and then fails.

### Steps To Reproduce
Steps to reproduce the behavior:
1. In LiveCD, create the FAT32 ESP, and partition for PV, then create PV, VG and root LV. Both ext4 and xfs can reproduce this.
2. Install NixOS with everything `nixos-generate-config` would give on a UEFI machine, plus `boot.initrd.systemd.enable = true;`
3. reboot, and the system will halt at stage-1.
4. Reboot into the LiveCD, remount everything, append a `boot.initrd.services.lvm.enable = true;`, do another `nixos-install` and reboot to see things get fixed.

### Expected behavior
Either:
- Boot without problem even if LVM is used
- Generate `boot.initrd.services.lvm.enable` for the user when execute `nixos-generate-config`, if LVM is detected.
- (Or at least) document this at some option, possibly at `boot.initrd.systemd.enable`.

### Screenshots
![snapshot-2](https://github.com/user-attachments/assets/82ef10f6-d3c0-4963-8b4b-a7c72e8dc703)

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.52, NixOS, 24.11 (Vicuna), 24.11pre683289.c04d5652cfa9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343566
