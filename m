From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: allow disabling the -d flag during zpool import
Date: Thu, 12 Dec 2024 01:24:36 +0000
Message-ID: <364171.rc1881230943@nixpkgs.nixlore.dev>
In-Reply-To: <364171.rc1881197004@nixpkgs.nixlore.dev>
References: <364171@nixpkgs.nixlore.dev> <364171.rc1881197004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364171#discussion_r1881230943
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -268,14 +269,13 @@ in
>        };
>  
>        devNodes = lib.mkOption {
> -        type = lib.types.path;
> -        default = "/dev/disk/by-id";
> +        type = lib.types.nullOr lib.types.path;
> +        default = null;

Relevant searching logic is [here](https://github.com/openzfs/zfs/blob/e0039c70573e455f4745a83b7d5a6a5f6f2e58a8/lib/libzutil/os/linux/zutil_import_os.c#L295). zpool.cache is (IMO) obsolete anyways and the `cachefile` option can be disabled without any issues.
