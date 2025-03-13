From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL_compat: use SDL3 through sdl2-compat
Date: Thu, 13 Mar 2025 10:20:24 +0000
Message-ID: <386495.rc1993205547@nixpkgs.nixlore.dev>
In-Reply-To: <386495.rc1993168469@nixpkgs.nixlore.dev>
References: <386495@nixpkgs.nixlore.dev> <386495.rc1993168469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386495#discussion_r1993205547
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL_compat/package.nix b/pkgs/by-name/sd/SDL_compat/package.nix
> @@ -39,7 +40,10 @@ stdenv.mkDerivation (finalAttrs: {
>      ];
>  
>    propagatedBuildInputs =
> -    [ SDL2 ]
> +    [
> +      libX11

Ah, thats the issue!!
See https://github.com/NixOS/nixpkgs/blob/74b648bf5c7997f371847e8755d586b03d72ec68/pkgs/by-name/sd/sdl2-compat/package.nix#L36-L38
`sdl2-compat` is not listing `sdl3` as propagated build input. THAT is the issue and should be fixed. Then explicit libX11 can be dropped here.
