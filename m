From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs_2_1: init at 2.1.13
Date: Fri, 24 Nov 2023 14:39:42 +0000
Message-ID: <269452.rc1404422383@nixpkgs.nixlore.dev>
In-Reply-To: <269452.rc1404391949@nixpkgs.nixlore.dev>
References: <269452@nixpkgs.nixlore.dev> <269452.rc1404391949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269452#discussion_r1404422383
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -203,18 +204,26 @@ in
> [...]
> -        readOnly = true;
>          type = types.package;
> -        default = if config.boot.zfs.enableUnstable then pkgs.zfsUnstable else pkgs.zfs;
> -        defaultText = literalExpression "if config.boot.zfs.enableUnstable then pkgs.zfsUnstable else pkgs.zfs";
> -        description = lib.mdDoc "Configured ZFS userland tools package.";
> +        default = if cfgZfs.enableUnstable then pkgs.zfsUnstable else pkgs.zfs;
> +        defaultText = literalExpression "if unstable is enabled then pkgs.zfsUnstable else pkgs.zfs";
> +        description = lib.mdDoc "Configured ZFS userland tools package, use `pkgs.zfsUnstable` if you want to track the unstable ZFS.";

Nope, this is not the latest ZFS. This is the staging ZFS technically.
