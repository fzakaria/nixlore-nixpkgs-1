From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-maps: fix broken .desktop file
Date: Sat, 02 Nov 2024 10:48:32 +0000
Message-ID: <353003.rc1826545548@nixpkgs.nixlore.dev>
In-Reply-To: <353003.rc1826477582@nixpkgs.nixlore.dev>
References: <353003@nixpkgs.nixlore.dev> <353003.rc1826477582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353003#discussion_r1826545548
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-maps/package.nix b/pkgs/by-name/gn/gnome-maps/package.nix
> @@ -97,6 +96,12 @@ stdenv.mkDerivation (finalAttrs: {
>      rm $out/lib/gnome-maps/libgnome-maps.so.0
>    '';
>  
> +  preFixup = ''
> +    substituteInPlace "$out/share/applications/org.gnome.Maps.desktop" \
> +      --replace-fail "Exec=gapplication launch org.gnome.Maps" \
> +                     "Exec=${lib.getExe' glib "gapplication"} launch org.gnome.Maps"

Didn't know about that, thank you for mentioning this.
