From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: Pass hostPlatform.gcc attribute
Date: Wed, 24 Jan 2024 10:20:34 +0000
Message-ID: <283460.rc1464684374@nixpkgs.nixlore.dev>
In-Reply-To: <283460.patch.e4ee77feb0b3@nixpkgs.nixlore.dev>
References: <283460@nixpkgs.nixlore.dev> <283460.patch.e4ee77feb0b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283460#discussion_r1464684374
X-GitHub-Login: K900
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

This will not merge correctly on ppc. Also, maybe we should inherit _all_ the values of the platform, and only change `isStatic` and `parsed`?
