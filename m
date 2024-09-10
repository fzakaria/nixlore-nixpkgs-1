From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/overlayfs: add a switch to disable prefixing with `/sysroot` for initrd mounts
Date: Tue, 10 Sep 2024 07:01:48 +0000
Message-ID: <340763.rc1751373330@nixpkgs.nixlore.dev>
In-Reply-To: <340763.rc1751026214@nixpkgs.nixlore.dev>
References: <340763@nixpkgs.nixlore.dev> <340763.rc1751026214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340763#discussion_r1751373330
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/overlayfs.nix b/nixos/modules/tasks/filesystems/overlayfs.nix
> @@ -73,10 +76,22 @@ let
> [...]
>          '';
>        };
>  
> +      prefixWithSysroot = lib.mkOption {
> +        type = lib.types.bool;
> +        default = true;
> +        description = ''
> +          If enabled, mount point, `upperdir` and `workdir` will be prefixed with `/sysroot`.

Indeed. Thanks for noticing this. Mounting things *in* the initrd is not in scope for this, and does not need to be, I think.
