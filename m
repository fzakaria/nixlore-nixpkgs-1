From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Feature Request] Support systemd-boot files on encrypted partition
Date: Sat, 30 Dec 2023 18:16:55 +0000
Message-ID: <277764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277764
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`/boot/efi` is often a partition that's only 512MB. That gets filled very quickly nowadays with one or two entries and makes `nixos-rebuild` fail #23926 . For unencrypted root partitions (or those encrypted with LUKS1), switching to grub is an alternative. For other encryption methods (LUKS2 and others), there is no other option but to force a single boot entry (`    boot.loader.systemd-boot.configurationLimit = 1;`) and hope the `/boot/efi/EFI/nixos/*.efi` doesn't get bigger than 512MB.

## Approach

The [arch-wiki](https://wiki.archlinux.org/title/Systemd-boot#Boot_from_another_disk) describes how to boot from another disk or partition. It doesn't include how to decrypt another partition before accessing the required file, but maybe `systemd-boot` has some way of doing so, just like GRUB2.

Although, the [EFI shell commands seem quite sparse](https://uefi.org/sites/default/files/resources/UEFI_Shell_2_2.pdf) maybe it might be possible to have a generic initrd that mounts the encrypted partitions and starts another initrd from the decrypted partition. Maybe that's possible with `kexec` ? The [archwiki a page on it](https://wiki.archlinux.org/title/kexec).

The process would then be something like

 - put a single, minimalistic kernel and a single initrd (or initramfs?) into `/boot/efi/EFI/nixos`
 - boot into `minimalKernel` with `minimalInitRD` with following options
   * partition containing `targetKernel` and `targetInitRD`
   * path to `targetKernel`
   * path to `targetInitRD`
 - decrypt partition if necessary
 - mount partition
 - `kexec $targetKernel --initrd $targetInitRD`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 23.11 (Tapir), 23.11.2217.d02d818f22c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277764
