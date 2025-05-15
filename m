From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] {SDL2_classic, sdl2-compat}: add passthru.sdlLibs
Date: Thu, 15 May 2025 15:24:46 +0000
Message-ID: <407174.rc2091451351@nixpkgs.nixlore.dev>
In-Reply-To: <407174.patch.84bdf7eff3ed@nixpkgs.nixlore.dev>
References: <407174@nixpkgs.nixlore.dev> <407174.patch.84bdf7eff3ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407174#discussion_r2091451351
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl2-compat/package.nix b/pkgs/by-name/sd/sdl2-compat/package.nix
> @@ -71,18 +72,22 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    passthru = {
> +    sdlLibs = {

IMO the solution with `passthru.sdlLibs` should not be added to `sdl2-compat`. This is a temporary measure to accommodate pinning to classic for the few packages that need it, regular packages should just use top level libs. Easy switching between sdl2 compat and classic is not really something I would invest into.
