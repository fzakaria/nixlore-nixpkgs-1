From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] SDL2: point alias to sdl2-compat
Date: Wed, 26 Mar 2025 16:15:12 +0000
Message-ID: <393386.rc2014536443@nixpkgs.nixlore.dev>
In-Reply-To: <393386.patch.d96d13a36394@nixpkgs.nixlore.dev>
References: <393386@nixpkgs.nixlore.dev> <393386.patch.d96d13a36394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393386#discussion_r2014536443
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10182,8 +10182,9 @@ with pkgs;
>    };
>  
>    SDL = SDL_compat;
> +  SDL2 = sdl2-compat;
>  
> -  SDL2 = callPackage ../development/libraries/SDL2 {
> +  SDL2_legacy = callPackage ../by-name/sd/SDL2_legacy/package.nix {

The `sdl2-compat` readme refers to it as "SDL 2 Classic" and in nixpkgs there exists an `SDL_classic` alias for `SDL1` so perhaps `SDL2_classic` would be appropriate, though `SDL2_legacy` is fine too.
