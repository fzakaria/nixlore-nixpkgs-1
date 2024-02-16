From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensubdiv: add Metal support
Date: Fri, 16 Feb 2024 23:48:22 +0000
Message-ID: <286053.rc1493081560@nixpkgs.nixlore.dev>
In-Reply-To: <286053.patch.c174d176f001@nixpkgs.nixlore.dev>
References: <286053@nixpkgs.nixlore.dev> <286053.patch.c174d176f001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286053#discussion_r1493081560
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opensubdiv/default.nix b/pkgs/development/libraries/opensubdiv/default.nix
> @@ -31,9 +31,9 @@ stdenv.mkDerivation rec {
>        glew xorg.libX11 xorg.libXrandr xorg.libXxf86vm xorg.libXcursor
>        xorg.libXinerama xorg.libXi
>      ]
> -    ++ lib.optional (openclSupport && !stdenv.isDarwin) ocl-icd
> -    ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [OpenCL Cocoa CoreVideo IOKit AppKit AGL ])
> -    ++ lib.optional cudaSupport [
> +    ++ lib.optionals (openclSupport && !stdenv.isDarwin) [ ocl-icd ]
> +    ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [OpenCL Cocoa CoreVideo IOKit AppKit AGL MetalKit ])

Nit: might as well split the list since touching the line. This way if frameworks are added or removed in the future the diff is more granular
