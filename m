From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: allow disabling the -d flag during zpool import
Date: Thu, 12 Dec 2024 04:05:16 +0000
Message-ID: <364171.rc1881351133@nixpkgs.nixlore.dev>
In-Reply-To: <364171.rc1881197004@nixpkgs.nixlore.dev>
References: <364171@nixpkgs.nixlore.dev> <364171.rc1881197004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364171#discussion_r1881351133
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

Are there any cases where this PR might change the behavior of a machine? My reasoning for not including any changelog is that the libblkid method scans more devices and should be transparent to users.
