From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL_compat: use SDL3 through sdl2-compat
Date: Thu, 13 Mar 2025 10:14:53 +0000
Message-ID: <386495.rc1993195420@nixpkgs.nixlore.dev>
In-Reply-To: <386495.rc1993168469@nixpkgs.nixlore.dev>
References: <386495@nixpkgs.nixlore.dev> <386495.rc1993168469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386495#discussion_r1993195420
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

it was, see https://github.com/NixOS/nixpkgs/blob/e3e32b642a31e6714ec1b712de8c91a3352ce7e1/pkgs/development/libraries/SDL2/default.nix#L114-L119

It might however make sense to do the following:
```nix
# SDL_compat
propagatedBuildInputs = sdl2-compat.propagatedBuildInputs ++ [ ... ];
```

```nix
# sdl2-compat
propagatedBuildInputs = sdl3.propagatedBuildInputs ++ [ ... ];
```
This adds extra complexity, but would allow us to not maintain multiple lists of the same thing.
