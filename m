From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freewheeling: fix build
Date: Tue, 06 May 2025 15:54:52 +0000
Message-ID: <404620.rc2075780849@nixpkgs.nixlore.dev>
In-Reply-To: <404620.rc2075710266@nixpkgs.nixlore.dev>
References: <404620@nixpkgs.nixlore.dev> <404620.rc2075710266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404620#discussion_r2075780849
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freewheeling/package.nix b/pkgs/by-name/fr/freewheeling/package.nix
> @@ -54,20 +47,11 @@ stdenv.mkDerivation rec {
> [...]
> -      SDL_ttf
> -      SDL_gfx
> -    ]
> -    ++ [ "-I${libxml2.dev}/include/libxml2" ]
> -  );
>  
> -  hardeningDisable = [ "format" ];
> +  env.NIX_CFLAGS_COMPILE = "-I${lib.getDev libxml2}/include/libxml2";

The package only uses `pkg-config` to check for SDL existence and use its cflags. It relies on packages being present on the system otherwise. `libxml2` has two levels of subdirectories and that's why it needs special casing – upstream Makefile also handles it explicitly.

I see that there is `__flattenIncludeHackHook` that could be used in `libxml2` to avoid workarounds like this one.
