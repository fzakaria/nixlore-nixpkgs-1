From: "rodarima" <rodarima@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: Pass hostPlatform.gcc attribute
Date: Wed, 24 Jan 2024 10:30:23 +0000
Message-ID: <283460.rc1464698872@nixpkgs.nixlore.dev>
In-Reply-To: <283460.rc1464684374@nixpkgs.nixlore.dev>
References: <283460@nixpkgs.nixlore.dev> <283460.rc1464684374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283460#discussion_r1464698872
X-GitHub-Login: rodarima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -272,6 +272,7 @@ let
>            if stdenv.isLinux
>            then makeMuslParsedPlatform stdenv.hostPlatform.parsed
>            else stdenv.hostPlatform.parsed;
> +        gcc = lib.optionalAttrs (stdenv.hostPlatform ? gcc) stdenv.hostPlatform.gcc;
>        } // lib.optionalAttrs (stdenv.hostPlatform.system == "powerpc64-linux") {
>          gcc.abi = "elfv2";

> This will not merge correctly on ppc

Ups, I'll move the // to the gcc attribute instead.

> maybe we should inherit all the values of the platform

I don't know the consecuences of that, so I only wanted to do the minimal changes that fix the current problem. I assume for other pkgs* sets some similar fix should be done.
