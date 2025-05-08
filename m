From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freewheeling: fix build
Date: Thu, 08 May 2025 09:42:46 +0000
Message-ID: <404620.rc2079331009@nixpkgs.nixlore.dev>
In-Reply-To: <404620.rc2078510108@nixpkgs.nixlore.dev>
References: <404620@nixpkgs.nixlore.dev> <404620.rc2078510108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404620#discussion_r2079331009
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freewheeling/package.nix b/pkgs/by-name/fr/freewheeling/package.nix
> @@ -54,20 +47,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    libX11
> +    nettle
>    ];
> -  env.NIX_CFLAGS_COMPILE = toString (
> -    makeSDLFlags [
> -      SDL
> -      SDL_ttf
> -      SDL_gfx

> These dependencies still exist, but are now being located by `pkg-config`. Afaict, only gnutls was actually unused.

Correct. `gnutls` was swapped against `nettle` upstream, which still was working since `nettle` is a dependency of `gnutls`.
