From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL_compat: use SDL3 through sdl2-compat
Date: Thu, 13 Mar 2025 20:19:30 +0000
Message-ID: <386495.rc1994250100@nixpkgs.nixlore.dev>
In-Reply-To: <386495.rc1993168469@nixpkgs.nixlore.dev>
References: <386495@nixpkgs.nixlore.dev> <386495.rc1993168469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386495#discussion_r1994250100
X-GitHub-Login: marcin-serwin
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

> sdl2-compat also does a dlopen on sdl3 at runtime, see https://github.com/NixOS/nixpkgs/pull/388079. The fact that is currently missing is more a mistake/bug than anything.

But that is handled by rpath and doesn't really have to do with propagated build inputs, or am I missing something?

> But either way, libX11 being in SDL_compat explicitly seems to not be the correct solution.

I'm still a bit fuzzy on how exactly propagated build inputs work but I don't understand why that wouldn't be the correct approach. It seems like sdl2-compat doesn't need to propagate libX11, since I've managed to build some games without it, but SDL1 does so that's why it appears here. It's a bit weird that SDL2 propagated libX11 but maybe that was the issue in the first place and now it got accidentally corrected in sdl2-compat?
