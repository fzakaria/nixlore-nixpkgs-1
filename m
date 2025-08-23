From: "magistau" <magistau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cubiomes-viewer: add darwin support
Date: Sat, 23 Aug 2025 19:04:42 +0000
Message-ID: <424754.rc2296264672@nixpkgs.nixlore.dev>
In-Reply-To: <424754.rc2295788071@nixpkgs.nixlore.dev>
References: <424754@nixpkgs.nixlore.dev> <424754.rc2295788071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424754#discussion_r2296264672
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cubiomes-viewer/package.nix b/pkgs/by-name/cu/cubiomes-viewer/package.nix
> @@ -45,26 +41,36 @@ stdenv.mkDerivation rec {
> [...]
> -    mkdir -p $out/share/{pixmaps,applications}
> -    cp rc/icons/map.png $out/share/pixmaps/com.github.cubitect.cubiomes-viewer.png
> -    cp etc/com.github.cubitect.cubiomes-viewer.desktop $out/share/applications
> +          mkdir -p $out/share/{pixmaps,applications}
> +          cp rc/icons/map.png $out/share/pixmaps/com.github.cubitect.cubiomes-viewer.png
> +          cp etc/com.github.cubitect.cubiomes-viewer.desktop $out/share/applications
> +        ''
> +    }

> Nit: `+ optionalString stdenv.hostPlatform.isDarwin ''...'' + optionalString (!stdenv.hostPlatform.isDarwin) ''...''` might be more readable than a string in a string, but i suppose that does not matter too much. 

For me, it's more of the opposite TBH.

> Also If you move this to `postInstall` instead of overriding `installPhase`, you don't have to explicitly call the hooks anymore. But this is basically just cosmetics, i won't block on this.

As I see it, `pre*`/`post*` are designed for easier `overrideAttrs` usage, so that most basic override are additive. Defining `postInstall` in the derivation defeats this purpose, since now a user trying to override the derivation with extra installation steps would lose some of the original one.
