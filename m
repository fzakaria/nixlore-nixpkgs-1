From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2_classic: 2.32.4 -> 2.32.6; fix update script; fix tests
Date: Sun, 18 May 2025 20:08:52 +0000
Message-ID: <404500.rc2094615306@nixpkgs.nixlore.dev>
In-Reply-To: <404500.patch.d0549fdad7d2@nixpkgs.nixlore.dev>
References: <404500@nixpkgs.nixlore.dev> <404500.patch.d0549fdad7d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404500#discussion_r2094615306
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL2_classic/package.nix b/pkgs/by-name/sd/SDL2_classic/package.nix
> @@ -211,22 +206,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -        SDL2_mixer
> -        SDL2_image
> +        SDL2_classic_ttf
> +        SDL2_classic_mixer
> +        SDL2_classic_image
>          ;
> -      inherit (python3Packages) pygame pygame-ce pygame-sdl2;
> +      inherit (python3Packages) pygame pygame-ce;

after https://github.com/NixOS/nixpkgs/pull/407732 this doesn't make much sense anymore. Just drop this line tbh, ideally nothing depends on SDL2_classic anyways.
