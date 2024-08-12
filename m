From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minetest: 5.8.0 -> 5.9.0
Date: Mon, 12 Aug 2024 19:56:11 +0000
Message-ID: <334206.rc1714299358@nixpkgs.nixlore.dev>
In-Reply-To: <334206.rc1714298160@nixpkgs.nixlore.dev>
References: <334206@nixpkgs.nixlore.dev> <334206.rc1714298160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334206#discussion_r1714299358
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minetest/default.nix b/pkgs/games/minetest/default.nix
> @@ -29,37 +27,33 @@
> [...]
>    };
>  
>    cmakeFlags = [
>      (lib.cmakeBool "BUILD_CLIENT" buildClient)
>      (lib.cmakeBool "BUILD_SERVER" buildServer)
>      (lib.cmakeBool "ENABLE_PROMETHEUS" buildServer)
> -    (lib.cmakeBool "ENABLE_TOUCH" withTouchSupport)
> +    (lib.cmakeBool "USE_SDL2" useSDL2)

Ah I see you added the argument in a later commit. Either squash them, or move this line to the other commit
