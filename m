From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: remove absolute path in desktop entry
Date: Sat, 02 Nov 2024 17:20:24 +0000
Message-ID: <348601.rc1826604927@nixpkgs.nixlore.dev>
In-Reply-To: <348601.patch.8816be7bdaa2@nixpkgs.nixlore.dev>
References: <348601@nixpkgs.nixlore.dev> <348601.patch.8816be7bdaa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348601#discussion_r1826604927
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-maps/package.nix b/pkgs/by-name/gn/gnome-maps/package.nix
> @@ -75,8 +75,8 @@ stdenv.mkDerivation (finalAttrs: {
>      # entry point to the wrapped binary we get back to a wrapped
>      # binary.
>      substituteInPlace "data/org.gnome.Maps.service.in" \
> -        --replace "Exec=@pkgdatadir@/@app-id@" \
> -                  "Exec=$out/bin/gnome-maps"
> +        --replace-fail "Exec=@pkgdatadir@/@app-id@" \
> +                       "Exec=gnome-maps"

```suggestion
        --replace-fail "Exec=@pkgdatadir@/@app-id@" "Exec=gnome-maps"
```
