From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: split dev output
Date: Sat, 12 Dec 2026 04:42:31 +0000
Message-ID: <568868.rc4896889999@nixpkgs.nixlore.dev>
In-Reply-To: <568868.rc4827263544@nixpkgs.nixlore.dev>
References: <568868@nixpkgs.nixlore.dev> <568868.rc4827263544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568868#discussion_r4896889999
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -305,13 +310,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      ''
> -      rm -rf $out/lib/cmake/vtk/patches
> -      rm $out/lib/cmake/vtk/Find{EXPAT,Freetype,utf8cpp,LibXml2,FontConfig,TBB}.cmake
> +    # Libraries are in out, no longer relative to the CMake module prefix.
> +    + ''
> +      substituteInPlace $dev/lib/cmake/vtk/*-targets-*.cmake \
> +        --replace-quiet "\''${_IMPORT_PREFIX}/lib/" "$out/lib/" \
> +        --replace-quiet "\''${_IMPORT_PREFIX}/bin/" "$out/bin/"

Makes sense, switched.
