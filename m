From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/device-tree: support out-of-tree device
Date: Wed, 03 Sep 2025 13:02:06 +0000
Message-ID: <403746.rc2318911743@nixpkgs.nixlore.dev>
In-Reply-To: <403746.rc2318865024@nixpkgs.nixlore.dev>
References: <403746@nixpkgs.nixlore.dev> <403746.rc2318865024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403746#discussion_r2318911743
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -769,6 +769,16 @@ in
>          '';
>        };
>  
> +      loadDeviceTree = mkOption {

In fact, this option is more than a expilict declaration of using deviceTree command in grub.cfg.
You see i did not use the option name installDeviceTree as systemd-boot do.
There is case we put /boot in the same disk partition of /nix/store, so there's no need for grub to copy kernel/initrd/dtb to EFI partition.
