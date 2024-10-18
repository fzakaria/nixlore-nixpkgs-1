From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/overlayfs: add a switch to disable prefixing with `/sysroot` for initrd mounts
Date: Fri, 18 Oct 2024 13:30:05 +0000
Message-ID: <340763.rc1806496575@nixpkgs.nixlore.dev>
In-Reply-To: <340763.patch.cba277a1dcd8@nixpkgs.nixlore.dev>
References: <340763@nixpkgs.nixlore.dev> <340763.patch.cba277a1dcd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340763#discussion_r1806496575
X-GitHub-Login: nikstur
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
> +          If enabled, `lowerdir`, `upperdir` and `workdir` will be prefixed with `/sysroot`.

We should at least add a comment that this will still not make this work in the scripted initrd and maybe even an assertion that this cannot be used (as in it won't have the desired effect) in the scripted initrd.
