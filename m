From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] catboost: adding option to build R library
Date: Fri, 27 Oct 2023 16:02:07 +0000
Message-ID: <261410.rc1374776664@nixpkgs.nixlore.dev>
In-Reply-To: <261410.r1702111293@nixpkgs.nixlore.dev>
References: <261410@nixpkgs.nixlore.dev> <261410.r1702111293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261410#discussion_r1374776664
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/catboost/default.nix b/pkgs/development/libraries/catboost/default.nix
> @@ -11,13 +11,17 @@
> [...]
>  , pythonSupport ? false
> +, rLibrary ? false
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
> -  pname = "catboost";
> +  pnameBase = "catboost";
> +  pname = lib.optionalString rLibrary "r-" + finalAttrs.pnameBase;

Could you please add an example for rLibrary, like xgboost?
It took some time to get `library(catboost)` to work.
