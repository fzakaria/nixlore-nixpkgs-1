From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improve SDL setup hook
Date: Mon, 18 Mar 2024 15:04:39 +0000
Message-ID: <296015.rc1528740721@nixpkgs.nixlore.dev>
In-Reply-To: <296015.patch.8b2816a1b011@nixpkgs.nixlore.dev>
References: <296015@nixpkgs.nixlore.dev> <296015.patch.8b2816a1b011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296015#discussion_r1528740721
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/SDL/setup-hook.sh b/pkgs/development/libraries/SDL/setup-hook.sh
> @@ -1,9 +1,15 @@
> [...]
> -  fi
> -  if [ -e "$1/lib" ]; then
> -    export SDL_LIB_PATH="${SDL_LIB_PATH-}${SDL_LIB_PATH:+ }-L$1/lib"
> +    # NB this doesn’t work with split dev packages because different packages
> +    # will contain "include/SDL/" and "lib/" directories.
> +    #
> +    # However the SDL_LIB_PATH is consumed by SDL itself and serves to locate
> +    # libraries like SDL2_mixer, SDL2_image, etc which are not split-package

`sdl2-mixer` has `out` and `dev` however `sdl-mixer` doesn't

and there's no `sdl-*` which have split outputs `fd --type d 'sdl_' pkgs/development/libraries | xargs -I {} cat "{}/default.nix" | grep outputs`

https://github.com/NixOS/nixpkgs/pull/296919
