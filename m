From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: fix passthru.data-compressed
Date: Mon, 19 Aug 2024 11:14:58 +0000
Message-ID: <335670.rc1721629193@nixpkgs.nixlore.dev>
In-Reply-To: <335670.patch.1bd350449a98@nixpkgs.nixlore.dev>
References: <335670@nixpkgs.nixlore.dev> <335670.patch.1bd350449a98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335670#discussion_r1721629193
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/compress-drv/default.nix b/pkgs/build-support/compress-drv/default.nix
> @@ -72,7 +68,11 @@ let
>  in
>  runCommand "${drv.name}-compressed" { } ''
>    mkdir $out
> -  (cd $out; ${xorg.lndir}/bin/lndir ${drv})
> +
> +  # cannot use lndir here, because it also symlinks directories,

That comment is wrong. lndir never symlinks directories directly. Only if they are a symlink and then the input file is technically not a directory but a symlink to a directory.
