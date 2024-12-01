From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: load structured attributes in all bash builders consistently
Date: Sun, 01 Dec 2024 15:16:40 +0000
Message-ID: <357053.rc1864926439@nixpkgs.nixlore.dev>
In-Reply-To: <357053.rc1857362490@nixpkgs.nixlore.dev>
References: <357053@nixpkgs.nixlore.dev> <357053.rc1857362490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357053#discussion_r1864926439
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

> backport to 2.3.18 and bump minver once again

:+1: 

> Perhaps I should take a break of a few days from reviewing code here 🫠

:-1:

;)
