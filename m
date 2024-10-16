From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroic: fix icon sizes
Date: Wed, 16 Oct 2024 09:49:32 +0000
Message-ID: <348918.rc1802766676@nixpkgs.nixlore.dev>
In-Reply-To: <348918.patch.b321d3d5843a@nixpkgs.nixlore.dev>
References: <348918@nixpkgs.nixlore.dev> <348918.patch.b321d3d5843a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348918#discussion_r1802766676
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/heroic/default.nix b/pkgs/games/heroic/default.nix
> @@ -88,9 +90,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      mkdir -p $dir
> +      rsvg-convert \
> +        --keep-aspect-ratio \
> +        --width $size \
> +        --height $size \
> +        --output $dir/com.heroicgameslauncher.hgl.png \
> +        $out/share/icons/hicolor/scalable/apps/com.heroicgameslauncher.hgl.svg
> +    done

I don't think this is needed if we already included the svg. SVG as desktop icon is part of the freedesktop specification, and can satisfy every display size.
