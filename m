From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: allow disabling the -d flag during zpool import
Date: Thu, 12 Dec 2024 00:29:22 +0000
Message-ID: <364171.rc1881197004@nixpkgs.nixlore.dev>
In-Reply-To: <364171.patch.4578a8ca0e50@nixpkgs.nixlore.dev>
References: <364171@nixpkgs.nixlore.dev> <364171.patch.4578a8ca0e50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364171#discussion_r1881197004
X-GitHub-Login: amarshall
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

The commit message just says this is “more robust”, but not why that is, so some expansion on the rationale in the message would be nice. I’m not totally sure how I feel about changing the default…I think it should be fine. I *believe* that `zpool import` without `-d` will always import using the previous names and not try any others…does that seem correct? May do some brief testing later.

At a minimum, though, the change of the default should be a separate commit and include a changelog entry as some folks may be relying on the previous default (and again, a bit of expansion on why the default is changing and why it’s okay to change it).
