From: "xddxdd" <xddxdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/grub: add new implementation of `install-grub.pl`
Date: Sun, 08 Dec 2024 09:49:22 +0000
Message-ID: <317026.c2525564802@nixpkgs.nixlore.dev>
In-Reply-To: <317026@nixpkgs.nixlore.dev>
References: <317026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317026#issuecomment-2525564802
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this and the `grub.cfg` generated contains errors that would prevent boot. The kernel/initrd references `($drive1)/kernels/name` instead of the actual path to kernel/initrd.

Example entry from this PR:

```
menuentry "NixOS - Configuration 730 (2024-11-25 - 25.05pre-git)" --class nixos {
  savedefault
search --set=drive1 --fs-uuid 5573-574D
  linux ($drive1)/kernels/name init=/nix/store/myp185i80v1ibjicj33bv1jqm8vwzk98-nixos-system-lt-hp-omen-25.05pre-git/init [args...]
  initrd ($drive1)/kernels/name 
}
```

Example entry from old script:

```
menuentry "NixOS - Configuration 730 (2024-11-24 - 25.05pre-git)" --class nixos {
  savedefault
search --set=drive1 --fs-uuid 5573-574D
  linux ($drive1)//kernels/i52qc8wmsbldpzh5sqy3591c9lzwa6pz-linux-cachyos-latest-6.12.1-bzImage init=/nix/store/myp185i80v1ibjicj33bv1jqm8vwzk98-nixos-system-lt-hp-omen-25.05pre-git/init [args...]
  initrd ($drive1)//kernels/hh0dadclbbfnbrd3xhc1nbdy8ppskrfz-initrd-linux-cachyos-latest-6.12.1-initrd
}
```

I have an impermanence setup. This is my partition setup for reference:
```
Device           Start        End    Sectors  Size Type
/dev/nvme2n1p1    2048    1050623    1048576  512M EFI System - /boot partition, FAT32
/dev/nvme2n1p2 1050624 7814037134 7812986511  3.6T Linux filesystem - /nix partition, Btrfs
```
