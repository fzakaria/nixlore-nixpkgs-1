From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: 5.0 -> 5.5, cleanup/fix, add diniamo as a maintainer
Date: Mon, 02 Dec 2024 15:30:22 +0000
Message-ID: <357729.rc1866061192@nixpkgs.nixlore.dev>
In-Reply-To: <357729.rc1865448280@nixpkgs.nixlore.dev>
References: <357729@nixpkgs.nixlore.dev> <357729.rc1865448280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357729#discussion_r1866061192
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raylib/package.nix b/pkgs/by-name/ra/raylib/package.nix
> @@ -1,85 +1,80 @@
> [...]
> -    ++ lib.optionals stdenv.hostPlatform.isLinux [ mesa libXi libXcursor libXrandr libXinerama ]
> -    ++ lib.optionals stdenv.hostPlatform.isDarwin [ Carbon Cocoa ]
> -    ++ lib.optional alsaSupport alsa-lib
> -    ++ lib.optional pulseSupport libpulseaudio;
> +      inherit pname;
> +      version = "5.5";
>  
> -  propagatedBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libGLU libX11 ]

The better question is, *why* propagate those libraries? They are very much optional, and should only be used if Raylib is missing functionality for something. They are *not required* for building Raylib applications.
