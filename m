From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: make melpaBuild accept recipe content as a string
Date: Fri, 16 Aug 2024 01:39:46 +0000
Message-ID: <334955.rc1719186434@nixpkgs.nixlore.dev>
In-Reply-To: <334955.patch.5be4ecc1c44e@nixpkgs.nixlore.dev>
References: <334955@nixpkgs.nixlore.dev> <334955.patch.5be4ecc1c44e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334955#discussion_r1719186434
X-GitHub-Login: AndersonTorres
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

I usually treat Bash as a lower level language.
I avoid it when the same thing can be done with Nix/Nixpkgs machinery.

If I understood this correctly, this code tries to detect  if the recipe is a file or a string.
If file, pick it as is.
If string, put the string contents into a file.

This is similar to postPatch hook from `dwl`:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/dw/dwl/package.nix#L78-L86
