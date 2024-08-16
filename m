From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: make melpaBuild accept recipe content as a string
Date: Fri, 16 Aug 2024 22:24:25 +0000
Message-ID: <334955.rc1720412493@nixpkgs.nixlore.dev>
In-Reply-To: <334955.rc1719186434@nixpkgs.nixlore.dev>
References: <334955@nixpkgs.nixlore.dev> <334955.rc1719186434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334955#discussion_r1720412493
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

It does make any difference? In the end we have a string converted to a file, whether if it is made by Bash or Nix+Nixpkgs.
(Further, if I remember correctly, a raw file is converted to a derivation too.)

I think the Nix code is slightly more readable.
On the other hand, if the Bash code is more efficient (maybe because Nix is slower, or some context in the background has a hidden penalty), then it would be something positive.
