From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: 5.0 -> 5.5, cleanup/fix, add diniamo as a maintainer
Date: Fri, 06 Dec 2024 19:40:53 +0000
Message-ID: <357729.rc1873892166@nixpkgs.nixlore.dev>
In-Reply-To: <357729.rc1865448280@nixpkgs.nixlore.dev>
References: <357729@nixpkgs.nixlore.dev> <357729.rc1865448280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357729#discussion_r1873892166
X-GitHub-Login: ghost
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

It's barely [documented](https://nix.dev/manual/nix/2.25/introduction.html#complete-dependencies) but when the build is completed all the files in the outputs are scanned for references to the input paths. It sounds crazy but it works.
