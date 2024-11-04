From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/overlayfs: add a switch to disable prefixing with `/sysroot` for initrd mounts
Date: Mon, 04 Nov 2024 20:05:23 +0000
Message-ID: <340763.rc1828316233@nixpkgs.nixlore.dev>
In-Reply-To: <340763.rc1828193395@nixpkgs.nixlore.dev>
References: <340763@nixpkgs.nixlore.dev> <340763.rc1828193395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340763#discussion_r1828316233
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

Oh, my brain imagines the initrd to be a temporary root, and the stage 2 file system to be the "real" root, since that's the root we really want.

Maybe `useStage1BaseDirectories` would be the most descriptive name.
