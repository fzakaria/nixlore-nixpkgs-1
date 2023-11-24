From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs_2_1: init at 2.1.13
Date: Fri, 24 Nov 2023 14:08:30 +0000
Message-ID: <269452.rc1404391949@nixpkgs.nixlore.dev>
In-Reply-To: <269452.patch.e04c0b0d99fb@nixpkgs.nixlore.dev>
References: <269452@nixpkgs.nixlore.dev> <269452.patch.e04c0b0d99fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269452#discussion_r1404391949
X-GitHub-Login: SuperSandro2000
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

```suggestion
        description = lib.mdDoc "Configured ZFS userland tools package, use `pkgs.zfsUnstable` if you want to track the latest ZFS.";
```
