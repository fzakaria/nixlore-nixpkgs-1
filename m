From: "gauravjuvekar" <gauravjuvekar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RFE: Allow multiple efiSysMountPoint
Date: Fri, 17 Nov 2023 22:37:18 +0000
Message-ID: <268188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268188
X-GitHub-Login: gauravjuvekar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assume a RAID1-like setup.
The current `grub.mirroredBoots` allows `/boot0/esp0` and `/boot1/esp1` on separate drives.

However, grub can also use a single raid1 (mdraid or lvm) partition. This option of a single `/boot` is not easy today because there is no way to specify multiple EFI partitions that grub should be installed to (for each disk) that point to the same `/boot/grub` on raid1. 

https://github.com/NixOS/nixpkgs/blob/bf744fe90419885eefced41b3e5ae442d732712d/nixos/modules/system/boot/loader/grub/grub.nix#L250C11-L250C11

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268188
