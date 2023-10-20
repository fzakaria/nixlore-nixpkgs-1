From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] catboost: adding option to build R library
Date: Fri, 20 Oct 2023 01:27:52 +0000
Message-ID: <261410.rc1366333591@nixpkgs.nixlore.dev>
In-Reply-To: <261410@nixpkgs.nixlore.dev>
References: <261410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261410#discussion_r1366333591
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/catboost/default.nix b/pkgs/development/libraries/catboost/default.nix
> @@ -11,13 +11,17 @@
> [...]
> +, rLibrary ? false
>  }:
>  
> -stdenv.mkDerivation (finalAttrs: {
> -  pname = "catboost";
> +stdenv.mkDerivation (finalAttrs: rec {
> +  pnameBase = "catboost";
> +  pname = lib.optionalString rLibrary "r-" + pnameBase;

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pnameBase = "catboost";
  pname = lib.optionalString rLibrary "r-" + finalAttrs.pnameBase;
```
I'd like to use `finalAttrs` instead of `rec` because we can find out which variables are reused.
