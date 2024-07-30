From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Tue, 30 Jul 2024 01:47:54 +0000
Message-ID: <313497.c2257303692@nixpkgs.nixlore.dev>
In-Reply-To: <313497@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#issuecomment-2257303692
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it still fail(ed/s) to eval on my (flake-based) config.

Works for me:

Output
```
=> ./result/bin/nixos-option boot.loader.efi.efiSysMountPoint
Value:
  "/boot"

Default:
  "/boot"

Type:
  string

Description:
  Where the EFI System Partition is mounted.

Declared by:
  /nix/store/l6spwdi1xs20q24fqfi3xwxx0d2x9q2m-source/nixos/modules/system/boot/loader/efi.nix

Defined by:
  /nix/store/l6spwdi1xs20q24fqfi3xwxx0d2x9q2m-source/nixos/modules/system/boot/loader/efi.nix

=> ./result/bin/nixos-option boot.loader.efi.efiSysMountPoint --flake /etc/nixos
Value:
  "/boot"

Default:
  "/boot"

Type:
  string

Description:
  Where the EFI System Partition is mounted.

Declared by:
  /nix/store/l6spwdi1xs20q24fqfi3xwxx0d2x9q2m-source/nixos/modules/system/boot/loader/efi.nix

Defined by:
  /nix/store/l6spwdi1xs20q24fqfi3xwxx0d2x9q2m-source/nixos/modules/system/boot/loader/efi.nix

=> ./result/bin/nixos-option boot.loader.efi.efiSysMountPoint --flake /etc/nixos#Aleksana-Laptop
Value:
  "/boot"

Default:
  "/boot"

Type:
  string

Description:
  Where the EFI System Partition is mounted.

Declared by:
  /nix/store/l6spwdi1xs20q24fqfi3xwxx0d2x9q2m-source/nixos/modules/system/boot/loader/efi.nix

Defined by:
  /nix/store/l6spwdi1xs20q24fqfi3xwxx0d2x9q2m-source/nixos/modules/system/boot/loader/efi.nix
```
