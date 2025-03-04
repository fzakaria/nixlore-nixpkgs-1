From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: allow disabling the -d flag during zpool import
Date: Tue, 04 Mar 2025 02:45:05 +0000
Message-ID: <364171.rc1978519162@nixpkgs.nixlore.dev>
In-Reply-To: <364171.rc1881197004@nixpkgs.nixlore.dev>
References: <364171@nixpkgs.nixlore.dev> <364171.rc1881197004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364171#discussion_r1978519162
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

Note: `/dev/disk/by-id` simply won't work for some virtual machines since the drives don't appear under `/dev/disk/by-id`.
