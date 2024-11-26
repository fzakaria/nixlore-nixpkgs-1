From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rman: fix build with GCC 14
Date: Tue, 26 Nov 2024 18:18:14 +0000
Message-ID: <359353.rc1859039912@nixpkgs.nixlore.dev>
In-Reply-To: <359353.patch.662205865507@nixpkgs.nixlore.dev>
References: <359353@nixpkgs.nixlore.dev> <359353.patch.662205865507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359353#discussion_r1859039912
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rm/rman/package.nix b/pkgs/by-name/rm/rman/package.nix
> @@ -24,7 +24,10 @@ stdenv.mkDerivation rec {
>  
>    hardeningDisable = [ "format" ];
>  
> -  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=incompatible-function-pointer-types";
> +  env.NIX_CFLAGS_COMPILE = lib.concatStringsSep " " (
> +    [ "-Wno-error=incompatible-pointer-types" ]
> +    ++ lib.optional stdenv.cc.isClang "-Wno-error=incompatible-function-pointer-types"
> +  );

This should either be an `if`/`else` or just include the broader warning.
