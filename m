From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: remove absolute path in desktop entry
Date: Sat, 02 Nov 2024 17:20:54 +0000
Message-ID: <348601.rc1826604955@nixpkgs.nixlore.dev>
In-Reply-To: <348601.patch.dc278337657d@nixpkgs.nixlore.dev>
References: <348601@nixpkgs.nixlore.dev> <348601.patch.dc278337657d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348601#discussion_r1826604955
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-weather/package.nix b/pkgs/by-name/gn/gnome-weather/package.nix
> @@ -55,8 +55,8 @@ stdenv.mkDerivation rec {
>      # entry point to the wrapped binary we get back to a wrapped
>      # binary.
>      substituteInPlace "data/org.gnome.Weather.service.in" \
> -        --replace "Exec=@DATA_DIR@/@APP_ID@" \
> -                  "Exec=$out/bin/gnome-weather"
> +        --replace-fail "Exec=@DATA_DIR@/@APP_ID@" \
> +                       "Exec=gnome-weather"

```suggestion
        --replace-fail "Exec=@DATA_DIR@/@APP_ID@" "Exec=gnome-weather"
```
