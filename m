From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] {SDL2_classic, sdl2-compat}: add passthru.sdlLibs
Date: Wed, 14 May 2025 21:50:45 +0000
Message-ID: <407174.rc2089805614@nixpkgs.nixlore.dev>
In-Reply-To: <407174.patch.ba81f949a295@nixpkgs.nixlore.dev>
References: <407174@nixpkgs.nixlore.dev> <407174.patch.ba81f949a295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407174#discussion_r2089805614
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL2_classic/package.nix b/pkgs/by-name/sd/SDL2_classic/package.nix
> @@ -206,29 +205,32 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        SDL2_ttf = overrideSdl SDL2_ttf;
> +        SDL2_net = overrideSdl SDL2_net;
> +        SDL2_gfx = overrideSdl SDL2_gfx;
> +        SDL2_sound = overrideSdl SDL2_sound;
> +        SDL2_mixer = overrideSdl SDL2_mixer;
> +        SDL2_image = overrideSdl SDL2_image;
> +        SDL2_Pango = overrideSdl SDL2_Pango;
> +      };

For the sake of documenting this (it might or might not be a good idea):
```suggestion
      sdlLibs = {
        inherit
          (extend (
            final: prev: {
              SDL2 = finalAttrs.finalPackage;
            }
          ))
          SDL2_ttf
          SDL2_net
          SDL2_gfx
          SDL2_sound
          SDL2_mixer
          SDL2_image
          SDL2_Pango
          ;
    };
      };
```

Problem: overlays on extend might not affect the SDL2 base package being propagted if used this way.
