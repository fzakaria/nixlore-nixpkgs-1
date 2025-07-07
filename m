From: "donottellmetonottellyou" <donottellmetonottellyou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd: Does not create boot entry for UEFI update
Date: Mon, 07 Jul 2025 23:10:22 +0000
Message-ID: <413672.c3046756997@nixpkgs.nixlore.dev>
In-Reply-To: <413672@nixpkgs.nixlore.dev>
References: <413672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413672#issuecomment-3046756997
X-GitHub-Login: donottellmetonottellyou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked, and it appears the tools/ directory was not created with the required efi file.

Abbreviated output:
```
Selected volume: /org/freedesktop/UDisks2/block_devices/nvme0n1p1
/boot/EFI/systemd/systemd-bootx64.efi
/boot/EFI/BOOT/BOOTX64.EFI
/boot/EFI/nixos/303izw3zmxza3n01blxaa5a44abbqkkr-linux-6.12.30-bzImage.efi
/boot/EFI/nixos/qzr3ydydjnrny2m3cahpmi3x13i7nz5j-initrd-linux-6.12.30-initrd.efi
...
/boot/EFI/nixos/i3fy13n5p2ki75wq2a9wfq7605y9s3z9-linux-6.12.35-bzImage.efi
/boot/EFI/nixos/phaji8aqa23as9iyf102kld327p6zirg-initrd-linux-6.12.35-initrd.efi
/boot/EFI/UpdateCapsule/fwupd-bae9e4d0-07cd-4f69-9ae9-ad36d36e145f.cap
/boot/loader/entries/fwupd.conf
/boot/loader/entries/nixos-generation-114.conf
...
/boot/loader/entries/nixos-generation-109.conf
/boot/loader/random-seed
/boot/loader/entries.srel
/boot/loader/loader.conf
```

This is the `fwupd.conf`:
```conf
title Firmware Updater
linux /EFI/nixos/2l23lk60khahkx3k6i8hhlblhx5gmw8a-linux-6.12.31-bzImage.efi
initrd /EFI/nixos/wmshfl03ny8a5dkcf0d3brc3n8cx194s-initrd-linux-6.12.31-initrd.efi
efi /EFI/tools/fwupdx64.efi
```

As you can see, it expects the efi at /EFI/tools/fwupdx64.efi. However, this is missing!

I ran an update with --update-boot-config but it didn't fix the issue. The problem is that `fwupd-efi` _is not installing_ as a boot entry.
