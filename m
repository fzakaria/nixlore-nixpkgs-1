From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/overlayfs: add a switch to disable prefixing with `/sysroot` for initrd mounts
Date: Mon, 04 Nov 2024 18:24:05 +0000
Message-ID: <340763.rc1828193395@nixpkgs.nixlore.dev>
In-Reply-To: <340763.patch.cba277a1dcd8@nixpkgs.nixlore.dev>
References: <340763@nixpkgs.nixlore.dev> <340763.patch.cba277a1dcd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340763#discussion_r1828193395
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/overlayfs.nix b/nixos/modules/tasks/filesystems/overlayfs.nix
> @@ -21,89 +33,111 @@ let
> [...]
>  
> -          This MUST be set if you set `upperdir`.
> -        '';
> +            This MUST be set if you set `upperdir`.
> +          '';
> +        };
> +
> +        underlyingDirectoriesOnRealRoot = lib.mkOption {

`prefixWithSysroot` and `underlyingDirectoriesOnRealRoot` sound like synonyms to me so I don't know why you've inverted the logic?
