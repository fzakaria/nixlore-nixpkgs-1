From: "wlcx" <wlcx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pocket-casts: 0.9.0 -> 0.10.2
Date: Mon, 07 Apr 2025 09:53:32 +0000
Message-ID: <396575.rc2030893360@nixpkgs.nixlore.dev>
In-Reply-To: <396575.patch.5d42ece5d628@nixpkgs.nixlore.dev>
References: <396575@nixpkgs.nixlore.dev> <396575.patch.5d42ece5d628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396575#discussion_r2030893360
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pocket-casts/package.nix b/pkgs/by-name/po/pocket-casts/package.nix
> @@ -44,11 +44,12 @@ buildNpmPackage rec {
>    ];
>  
>    postInstall = ''
> -    install -Dm644 $out/lib/node_modules/pocket-casts/icon.png $out/share/pixmaps/pocket-casts.png
> -    install -Dm644 $out/lib/node_modules/pocket-casts/icon-x360.png $out/share/pixmaps/pocket-casts-x360.png
> +    install -Dm644 $out/lib/node_modules/pocket-casts/img/icon-x512.png $out/share/pixmaps/pocket-casts-x512.png
> +    install -Dm644 $out/lib/node_modules/pocket-casts/img/icon-x360.png $out/share/pixmaps/pocket-casts-x360.png

I'm not sure whether desktop environments will pick up `pocket-casts-x512.png` when the desktop file specifies `icon = "pocket-casts"`. I think the more correct approach given there are multiple icon sizes here is to put both sizes in share/icons/hicolor instead, but I'd want to check on a nixos desktop machine.

```suggestion
    install -Dm444 $out/lib/node_modules/pocket-casts/img/icon-x512.png $out/share/icons/hicolor/512x512/apps/pocket-casts.png
    install -Dm444 $out/lib/node_modules/pocket-casts/img/icon-x360.png $out/share/icons/hicolor/360x360/apps/pocket-casts.png
```
