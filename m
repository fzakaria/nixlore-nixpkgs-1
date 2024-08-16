From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: make melpaBuild accept recipe content as a string
Date: Fri, 16 Aug 2024 23:14:26 +0000
Message-ID: <334955.rc1720449821@nixpkgs.nixlore.dev>
In-Reply-To: <334955.rc1719186434@nixpkgs.nixlore.dev>
References: <334955@nixpkgs.nixlore.dev> <334955.rc1719186434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334955#discussion_r1720449821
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

I guess not using a derivation increases performances a bit.  To benchmark that, someone needs to make generated melpa packages use recipe content string first.
