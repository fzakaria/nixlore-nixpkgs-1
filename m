From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mingw support qt6 qtmultimedia staging
Date: Sat, 23 Mar 2024 10:17:05 +0000
Message-ID: <297499.rc1536608841@nixpkgs.nixlore.dev>
In-Reply-To: <297499.patch.bd8bafe35971@nixpkgs.nixlore.dev>
References: <297499@nixpkgs.nixlore.dev> <297499.patch.bd8bafe35971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297499#discussion_r1536608841
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix
> @@ -22,18 +22,29 @@
> [...]
> +  propagatedBuildInputs = [ qtbase qtdeclarative qtsvg qtshadertools ]
> +    ++ lib.optionals (!stdenv.hostPlatform.isMinGW) [ qtquick3d ]
>      ++ lib.optionals stdenv.hostPlatform.isLinux [ gstreamer gst-plugins-base gst-plugins-good gst-libav gst-vaapi ]
>      ++ lib.optionals stdenv.hostPlatform.isDarwin [ VideoToolbox ];
>  
> -  cmakeFlags = [ "-DENABLE_DYNAMIC_RESOLVE_VAAPI_SYMBOLS=0" ];
> +  patches = lib.optionals stdenv.hostPlatform.isMinGW [
> +    ../patches/qtmultimedia-windows-no-uppercase-libs.patch

Have you tried submitting the patches upstream?
