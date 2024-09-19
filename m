From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/overlayfs: add a switch to disable prefixing with `/sysroot` for initrd mounts
Date: Thu, 19 Sep 2024 03:08:30 +0000
Message-ID: <340763.rc1766084616@nixpkgs.nixlore.dev>
In-Reply-To: <340763.patch.cba277a1dcd8@nixpkgs.nixlore.dev>
References: <340763@nixpkgs.nixlore.dev> <340763.patch.cba277a1dcd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340763#discussion_r1766084616
X-GitHub-Login: ElvishJerricco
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
> +          If enabled, `upperdir` and `workdir` will be prefixed with `/sysroot`.

Applies to lowerdir too though, right? Sorry, should have caught that the first time around.
