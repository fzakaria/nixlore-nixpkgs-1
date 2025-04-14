From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pocket-casts: 0.9.0 -> 0.10.2
Date: Mon, 14 Apr 2025 10:26:30 +0000
Message-ID: <396575.rc2041863814@nixpkgs.nixlore.dev>
In-Reply-To: <396575.rc2032992799@nixpkgs.nixlore.dev>
References: <396575@nixpkgs.nixlore.dev> <396575.rc2032992799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396575#discussion_r2041863814
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pocket-casts/package.nix b/pkgs/by-name/po/pocket-casts/package.nix
> @@ -44,11 +44,12 @@ buildNpmPackage rec {
> [...]
> -    install -Dm644 $out/lib/node_modules/pocket-casts/icon-x360.png $out/share/pixmaps/pocket-casts-x360.png
> +    install -Dm644 $out/lib/node_modules/pocket-casts/img/icon-x512.png $out/share/pixmaps/pocket-casts-x512.png
> +    install -Dm644 $out/lib/node_modules/pocket-casts/img/icon-x360.png $out/share/pixmaps/pocket-casts-x360.png
>  
>      makeWrapper ${electron}/bin/electron $out/bin/pocket-casts \
> -      --add-flags $out/lib/node_modules/pocket-casts/main.js
> +      --add-flags $out/lib/node_modules/pocket-casts/main.js \
> +      --set ELECTRON_FORGE_DISABLE_CONSOLE_LOGGING true

`ELECTRON_FORGE_DISABLE_CONSOLE_LOGGING` no longer in the diff, marking this one as resolved.
