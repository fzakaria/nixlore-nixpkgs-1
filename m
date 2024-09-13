From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-generate-config: ERROR: Not a Btrfs subvolume. Does not create LUKS configuration
Date: Fri, 13 Sep 2024 04:50:58 +0000
Message-ID: <341481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341481
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
nixos-generate-config fails to generate a correct hardware-configuration.nix.
Btrfs /nix, on tmpfs / root, inside LVM, inside LUKS

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a drive with 3 partitions. 1. LUKS 2. /boot 3. Unformatted bios-grub (set esp and bios_grub partition flags)
2. Create LVM2 with 1 logical volume on the LUKS partition.
3. Format the logical volume with BTRFS.
4. Setup BTRFS directories(subvolumes) for tmpfs / root.
5. Create mounts:
* tmpfs to /
* BTRFS subvolume nix to /nix
* Partition 2 to /boot
* Bind mount /nix/persist/etc/nixos to /etc/nixos
6. Run nixos-generate-config --root path

```
[root@nixos:~]# nixos-generate-config --show-hardware-config > hardware-configuration.nix
ERROR: Not a Btrfs subvolume: Invalid argument
```
Upon rebooting with the generated configuration, it does not ask for LUKS password, and fails to mount / root. It appears to be missing the necessary line for boot.initrd.luks? Perhaps there are other errors?

### Additional context
hardware-configuration.nix of the properly configured system (comments removed for brevity)
```
{ config, lib, pkgs, modulesPath, ... }:

{
  imports =
    [ (modulesPath + "/profiles/qemu-guest.nix")
    ];

  boot.initrd.availableKernelModules = [ "ata_piix" "uhci_hcd" "ahci" "sd_mod" "sr_mod" ];
  boot.initrd.kernelModules = [ "dm-snapshot" ];
  boot.kernelModules = [ "kvm-intel" ];
  boot.extraModulePackages = [ ];

  fileSystems."/" =
    { device = "none";
      fsType = "tmpfs";
    };

  fileSystems."/nix" =
    { device = "/dev/disk/by-uuid/2fb523fc-b935-44b6-bd48-394d59ca0687";
      fsType = "btrfs";
      options = [ "subvol=nix" ];
    };

  fileSystems."/etc/nixos" =
    { device = "/nix/nix/nix/keep/etc/nixos";
      fsType = "none";
      options = [ "bind" ];
    };

  fileSystems."/boot" =
    { device = "/dev/disk/by-uuid/972aefeb-8680-43f8-bcbe-438774afb266";
      fsType = "btrfs";
    };

  swapDevices = [ ];

  networking.useDHCP = lib.mkDefault true;

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
}
```

lsblk of the properly configured system.
```
[root@nixos:~]# lsblk -o +UUID                                                                  NAME          MAJ:MIN RM   SIZE RO TYPE  MOUNTPOINTS
                                                    UUID
sda             8:0    0   101G  0 disk
├─sda1          8:1    0 100.9G  0 part             ccb4fe44-ea3e-49e2-8f80-2b1f2bb93030
│ └─lvm       254:0    0 100.9G  0 crypt            xuwqfu-Y0fq-PN1g-rIzM-TRfv-Fb3q-jYTQFv
│   └─vg1-lv1 254:1    0  50.4G  0 lvm   /etc/nixos 2fb523fc-b935-44b6-bd48-394d59ca0687
├─sda2          8:2    0   100M  0 part  /boot      972aefeb-8680-43f8-bcbe-438774afb266
└─sda3          8:3    0     8M  0 part
sr0            11:0    1   2.6G  0 rom              1980-01-01-00-00-00-00
sr1            11:1    1   2.6G  0 rom              1980-01-01-00-00-00-00
```

### Notify maintainers
@ElvishJerricco 

### Metadata
- system: `"x86_64-linux"`                                                                      - host os: `Linux 6.6.50, NixOS, 24.05 (Uakari), 24.05.4847.44a71ff39c18`                       - multi-user?: `yes`
 - sandbox: `yes`                                                                                - version: `nix-env (Nix) 2.18.5`                                                               - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341481
