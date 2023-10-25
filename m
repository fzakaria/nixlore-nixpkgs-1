From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/installer: switch ZFS root test to UEFI Boot
Date: Wed, 25 Oct 2023 13:25:35 +0000
Message-ID: <262977.rc1371760404@nixpkgs.nixlore.dev>
In-Reply-To: <262977.rc1371676400@nixpkgs.nixlore.dev>
References: <262977@nixpkgs.nixlore.dev> <262977.rc1371676400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262977#discussion_r1371760404
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -681,18 +684,23 @@ in {
> [...]
>            "zfs create -o mountpoint=legacy rpool/root",
>            "mount -t zfs rpool/root /mnt",
>            "zfs create -o mountpoint=legacy rpool/root/usr",
>            "mkdir /mnt/usr",
>            "mount -t zfs rpool/root/usr /mnt/usr",
> +          "mkfs.vfat -n BOOT /dev/vda1",
> +          "mkdir -p /mnt/boot",
> +          "mount LABEL=BOOT /mnt/boot",

> Anyone is free to add tests for ZFS support of GRUB

This is exactly what i did in https://github.com/NixOS/nixpkgs/pull/262982
