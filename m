From: "akgrant43" <akgrant43@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imagemagick: include configure.xml (#353169)
Date: Mon, 04 Nov 2024 20:38:42 +0000
Message-ID: <353197.rc1828350175@nixpkgs.nixlore.dev>
In-Reply-To: <353197.rc1828255147@nixpkgs.nixlore.dev>
References: <353197@nixpkgs.nixlore.dev> <353197.rc1828255147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353197#discussion_r1828350175
X-GitHub-Login: akgrant43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ImageMagick/default.nix b/pkgs/applications/graphics/ImageMagick/default.nix
> @@ -122,7 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
>      (cd "$dev/include" && ln -s ImageMagick* ImageMagick)
>      moveToOutput "bin/*-config" "$dev"
>      moveToOutput "lib/ImageMagick-*/config-Q16HDRI" "$dev" # includes configure params
> -    cp $src/www/source/configure.xml $out/share/ImageMagick-*/
> +    grep -v '/nix/store' $dev/lib/ImageMagick-*/config-Q16HDRI/configure.xml > $out/share/ImageMagick-7/configure.xml

Based on a bit more reading, my understanding is that the `Q16DRI` is the quantum depth and whether HDRI support is included, and can be changed with the `configure` utility.  It was added for the V7 derivation back in December 2016.
