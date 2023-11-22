From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unlock bcachefs encrypted rootfs fails with 23.11-beta
Date: Wed, 22 Nov 2023 15:24:25 +0000
Message-ID: <269218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269218
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When trying to boot with 23.11-beta I get following error while in the unlock phase of the bcachefs encrypted root:
```
waiting for device to appear /dev/disk/by-partuuid/fa582e3b-1334-400c-a043-bc03d84b3117
Cannot unlock device /dev/disk/by-partuuid/fa582e3b-1334-400c-a043-bc03d84b3117 with path
mounting /dev/disk/by-partuuid/fa582e3b-1334-400c-a043-bc03d84b3117 on / ...
[    1.415139] bcachefs (8c24...): error requesting encryption key: ENOKEY
ERROR - bcachefs_rust::cmd_mount: Fatal error: No such device or address (os error 6)
mount: mounting /dev/disk/by-partuuid/fa582e3b-1334-400c-a043-bc03d84b3117 on /mnt-root/ failed: Required key not available
```

Relevant system config
```
boot = {
  bootspec.enable = true;
  kernelPackages = lib.mkOverride 0 pkgs.linuxPackages_testing_bcachefs;
  tmp.cleanOnBoot = true;
  loader = {
    #systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
  };
  loader.systemd-boot.enable = lib.mkForce false;
  lanzaboote = {
    enable = true;
    pkiBundle = "/etc/secureboot";
  };
  initrd.supportedFilesystems = [ "bcachefs" ];
};

boot.initrd.availableKernelModules = [ "xhci_pci" "nvme" "usb_storage" "sd_mod" "sdhci_pci" "bcache" ];
boot.initrd.kernelModules = [ ];
boot.kernelModules = [ "kvm-intel" ];
boot.extraModulePackages = [ ];

fileSystems."/" =
  { device = "/dev/disk/by-partuuid/fa582e3b-1334-400c-a043-bc03d84b3117";
    fsType = "bcachefs";
    options = [ "compression=zstd" ];
  };

fileSystems."/boot" =
  { device = "/dev/disk/by-uuid/2B38-EF5B";
    fsType = "vfat";
  };
```
sfdisk
```
Disk /dev/nvme0n1: 931.51 GiB, 1000204886016 bytes, 1953525168 sectors
Disk model: Samsung SSD 970 EVO Plus 1TB            
Units: sectors of 1 * 512 = 512 bytes
Sector size (logical/physical): 512 bytes / 512 bytes
I/O size (minimum/optimal): 512 bytes / 512 bytes
Disklabel type: gpt
Disk identifier: 1BE4C8B3-E330-4970-999B-CA7D863AED42

Device          Start        End    Sectors  Size Type
/dev/nvme0n1p1   2048     999423     997376  487M EFI System
/dev/nvme0n1p2 999424 1953523711 1952524288  931G Linux filesystem
```
blkid
```
/dev/nvme0n1p1: LABEL_FATBOOT="boot" LABEL="boot" UUID="2B38-EF5B" BLOCK_SIZE="512" TYPE="vfat" PARTLABEL="ESP" PARTUUID="d5034d01-ea44-48da-9571-a5e064d89048"
/dev/nvme0n1p2: PARTLABEL="primary" PARTUUID="fa582e3b-1334-400c-a043-bc03d84b3117"
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@Madouura @ElvishJerricco @YellowOnion @Mic92

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269218
