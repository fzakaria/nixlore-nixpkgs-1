From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imagemagick: include configure.xml (#353169)
Date: Tue, 05 Nov 2024 09:50:04 +0000
Message-ID: <353197.rc1829048779@nixpkgs.nixlore.dev>
In-Reply-To: <353197.rc1828255147@nixpkgs.nixlore.dev>
References: <353197@nixpkgs.nixlore.dev> <353197.rc1828255147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353197#discussion_r1829048779
X-GitHub-Login: faukah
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

> Are you sure that path stays the same?

It is hard-coded into several files in the source and hasn't changed in several years. 
I think it'd be a good idea to comment this part of the code briefly though.
