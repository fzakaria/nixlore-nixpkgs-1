From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: load structured attributes in all bash builders consistently
Date: Mon, 25 Nov 2024 21:22:32 +0000
Message-ID: <357053.rc1857362490@nixpkgs.nixlore.dev>
In-Reply-To: <357053.patch.b88f5151351e@nixpkgs.nixlore.dev>
References: <357053@nixpkgs.nixlore.dev> <357053.patch.b88f5151351e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357053#discussion_r1857362490
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -969,7 +969,8 @@ rec {
>  
>              mkdir $out
>              ${if enableFakechroot then ''
> -              proot -r $PWD/old_out ${bind-paths} --pwd=/ fakeroot bash -c '
> +              proot -r $PWD/old_out ${bind-paths} --pwd=/ fakeroot bash -e -c '
> +                if [ -e "$NIX_ATTRS_SH_FILE" ]; then . "$NIX_ATTRS_SH_FILE"; elif [ -f .attrs.sh ]; then . .attrs.sh; fi

I wonder if the two cases for dockerTools are similar to those in `pkgs/build-support/vm/default.nix`, where it seems to be enough to load `NIX_ATTRS_SH_FILE`, but not `.attrs.sh`.

WDYT @Ma27?
