From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: fix passthru.data-compressed
Date: Mon, 19 Aug 2024 00:04:18 +0000
Message-ID: <335670.rc1721093656@nixpkgs.nixlore.dev>
In-Reply-To: <335670.patch.1bd350449a98@nixpkgs.nixlore.dev>
References: <335670@nixpkgs.nixlore.dev> <335670.patch.1bd350449a98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335670#discussion_r1721093656
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/compress-drv/default.nix b/pkgs/build-support/compress-drv/default.nix
> @@ -72,7 +68,11 @@ let
> [...]
>  runCommand "${drv.name}-compressed" { } ''
>    mkdir $out
> -  (cd $out; ${xorg.lndir}/bin/lndir ${drv})
> +
> +  # cannot use lndir here, because it also symlinks directories,
> +  # which we do not need; we only need to symlink files.
> +  (cd ${drv}; find -L -type d -exec mkdir -p $out/{} ';')
> +  (cd ${drv}; find -L -type f -exec ln -s ${drv}/{} $out/{} ';')

I also just find this so much easier to reason about than `lndir`. I'm glad to see the return.
