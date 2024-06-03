From: "grerrg" <grerrg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config seemed to set efiSysMountPoint to `/boot` isntead of `/boot/efi` in inappropriate situations
Date: Mon, 03 Jun 2024 05:14:04 +0000
Message-ID: <289848.c2144296878@nixpkgs.nixlore.dev>
In-Reply-To: <289848@nixpkgs.nixlore.dev>
References: <289848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289848#issuecomment-2144296878
X-GitHub-Login: grerrg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

run into this error after installing nixos 23.11 via graphical installer. i've selected `delete entire disk and install nixos`.

# error
```hardware-configuration.nix
{ config, lib, pkgs, modulesPath, ... }:

{
[...]
  fileSystems."/" =
    { device = "/dev/disk/by-uuid/e11e255e-c419-45fa-99fa-cc1a819b8d82";
      fsType = "ext4";
    };
[...]
}

```
```lsblk.bash
$ lsblk
NAME   MAJ:MIN RM   SIZE RO TYPE MOUNTPOINTS
sda      8:0    0 931,5G  0 disk 
├─sda1   8:1    0 897,1G  0 part /nix/store
│                                /
└─sda2   8:2    0  34,4G  0 part [SWAP]

```
```error.bash
$ sudo nixos-rebuild switch --flake .#
[...]
File system "/boot" is not a FAT EFI System Partition (ESP) file system.
systemd-boot not installed in ESP.
No default/fallback boot loader installed in ESP.
Traceback (most recent call last):
  File "/nix/store/62rk7fv5m3rbi5jiwlhs45iahw1ghjjg-systemd-boot/bin/systemd-boot-builder", line 343, in <module>
    main()
  File "/nix/store/62rk7fv5m3rbi5jiwlhs45iahw1ghjjg-systemd-boot/bin/systemd-boot-builder", line 331, in main
    install_bootloader(args)
  File "/nix/store/62rk7fv5m3rbi5jiwlhs45iahw1ghjjg-systemd-boot/bin/systemd-boot-builder", line 269, in install_bootloader
    raise Exception("could not find any previously installed systemd-boot")
Exception: could not find any previously installed systemd-boot
warning: error(s) occurred while switching to the new configuration

```
haven't tested with nixos-24.05 installer since wi-fi drivers won't come up.

# possible solution

fresh install with manual partitioning.

----

update 2024-09-01:
sorry for diverting the focus of this thread! it turns out my problem is associated with ventoy, and which is distinct from the matter being addressed by @makoConstruct .
