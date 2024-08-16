From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: make melpaBuild accept recipe content as a string
Date: Fri, 16 Aug 2024 11:03:44 +0000
Message-ID: <334955.rc1719697153@nixpkgs.nixlore.dev>
In-Reply-To: <334955.rc1719186434@nixpkgs.nixlore.dev>
References: <334955@nixpkgs.nixlore.dev> <334955.rc1719186434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334955#discussion_r1719697153
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/melpa.nix b/pkgs/applications/editors/emacs/build-support/melpa.nix
> @@ -98,9 +97,21 @@ libBuildHelper.extendMkDerivation' genericBuild (finalAttrs:
>  
>    preUnpack = ''
>      mkdir -p "$NIX_BUILD_TOP/recipes"
> -    if [ -n "$recipe" ]; then
> -      cp "$recipe" "$NIX_BUILD_TOP/recipes/$ename"
> +    recipeFile="$NIX_BUILD_TOP/recipes/$ename"

Hmm, the point is to support not using a derivation for recipe, as @adisbladis said in https://github.com/NixOS/nixpkgs/pull/330589#discussion_r1717900614.

So writing some bash is inevitable, I guess.
