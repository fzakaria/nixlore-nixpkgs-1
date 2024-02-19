From: "eli-schwartz" <eli-schwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] calibre: build it from git source instead of tarball
Date: Mon, 19 Feb 2024 02:45:34 +0000
Message-ID: <289684.rc1493946718@nixpkgs.nixlore.dev>
In-Reply-To: <289684.rc1493799996@nixpkgs.nixlore.dev>
References: <289684@nixpkgs.nixlore.dev> <289684.rc1493799996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289684#discussion_r1493946718
X-GitHub-Login: eli-schwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -134,20 +179,39 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    export MAGICK_INC=${imagemagick.dev}/include/ImageMagick
> -    export MAGICK_LIB=${imagemagick.out}/lib
> -    export FC_INC_DIR=${fontconfig.dev}/include/fontconfig
> -    export FC_LIB_DIR=${fontconfig.lib}/lib
> -    export PODOFO_INC_DIR=${podofo.dev}/include/podofo
> -    export PODOFO_LIB_DIR=${podofo.lib}/lib
> -    export XDG_DATA_HOME=$out/share
> -    export XDG_UTILS_INSTALL_MODE="user"

But why are they needed? calibre will detect that it is run in packaging mode and set it to the correct datadirs without you messing around with INSTALL_MODE...
