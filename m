From: "sergv" <sergv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improve SDL setup hook
Date: Mon, 18 Mar 2024 23:03:48 +0000
Message-ID: <296015.rc1529426297@nixpkgs.nixlore.dev>
In-Reply-To: <296015.rc1528740721@nixpkgs.nixlore.dev>
References: <296015@nixpkgs.nixlore.dev> <296015.rc1528740721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296015#discussion_r1529426297
X-GitHub-Login: sergv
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

I think we're accidentally fine - `SDL_PATH` is only used by the `SDL` package. For `SDL2` there's `SDL2_PATH` and different setup hook, still employing similar structure and probably susceptible to `sdl2-mixer` having split outputs: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/SDL2/setup-hook.sh.

> Maybe the lib file names could be matched for sdl? that could work with split outputs

Do you mean that shell in `setup-hook.sh` would somehow analyse its argument to determine whether we're looking at an sdl components package?
