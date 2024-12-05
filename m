From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: 5.0 -> 5.5, cleanup/fix, add diniamo as a maintainer
Date: Thu, 05 Dec 2024 10:28:24 +0000
Message-ID: <357729.rc1871117996@nixpkgs.nixlore.dev>
In-Reply-To: <357729.rc1865448280@nixpkgs.nixlore.dev>
References: <357729@nixpkgs.nixlore.dev> <357729.rc1865448280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357729#discussion_r1871117996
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

What I mean is, propagating `libX11` will slow down the setup of builds that don't require it, but if the depender `foo` of `raylib` doesn't use `libX11`, then it won't propagate `libX11` as aa runtime dependency of `foo`. That's not the case if the depender detects `libX11` somehow and pulls it in, in which case that is the correct thing to do anyway.

I don't want to block this PR on this point but I'm not going to be the one to hit the merge button.
