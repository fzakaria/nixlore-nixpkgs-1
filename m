From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdl2-compat: add setup hook and minor fixes
Date: Wed, 12 Mar 2025 20:45:22 +0000
Message-ID: <388079.rc1992264214@nixpkgs.nixlore.dev>
In-Reply-To: <388079.rc1990807954@nixpkgs.nixlore.dev>
References: <388079@nixpkgs.nixlore.dev> <388079.rc1990807954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388079#discussion_r1992264214
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl2-compat/package.nix b/pkgs/by-name/sd/sdl2-compat/package.nix
> @@ -92,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
>      changelog = "https://github.com/libsdl-org/sdl2-compat/releases/tag/${finalAttrs.src.tag}";
>      license = lib.licenses.zlib;
>      maintainers = with lib.maintainers; [ nadiaholmquist ];
> -    platforms = lib.platforms.unix;
> +    platforms = lib.platforms.all;

I managed to cross compile the package itself for windows after fixing the rpath setting, but cross compiling anything dependent on it is problematic, since I realized that the setup hook assumes that host == target. I've tried building a simple game by supplying necessary flags manually but it failed to run in wine with `Failed to initialize registry display settings for L"\\\\.\\DISPLAY1"`. I'm still leaving the platforms set to `all` since there is nothing unixy required by the library, and the issues are likely caused by cross compiling.
