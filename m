From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs_2_1: init at 2.1.13
Date: Thu, 23 Nov 2023 17:21:31 +0000
Message-ID: <269452.rc1403622461@nixpkgs.nixlore.dev>
In-Reply-To: <269452.rc1403512744@nixpkgs.nixlore.dev>
References: <269452@nixpkgs.nixlore.dev> <269452.rc1403512744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269452#discussion_r1403622461
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -210,13 +210,21 @@ in
> [...]
>          type = types.package;
>          default = if config.boot.zfs.enableUnstable then pkgs.zfsUnstable else pkgs.zfs;
>          defaultText = literalExpression "if config.boot.zfs.enableUnstable then pkgs.zfsUnstable else pkgs.zfs";
>          description = lib.mdDoc "Configured ZFS userland tools package.";
>        };
>  
> +      modulePackage = mkOption {
> +        type = types.package;

Maybe the best way to go about it is to implement a passthru that reimports the zfs derivation in kernel mode and just reuse the passthru to avoid any possible divergence.
