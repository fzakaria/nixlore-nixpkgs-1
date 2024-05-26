From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext, texinfo: Remove spurious xz
Date: Sun, 26 May 2024 17:31:40 +0000
Message-ID: <314670.rc1615278462@nixpkgs.nixlore.dev>
In-Reply-To: <314670.rc1615162478@nixpkgs.nixlore.dev>
References: <314670@nixpkgs.nixlore.dev> <314670.rc1615162478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314670#discussion_r1615278462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
> @@ -49,7 +49,7 @@ stdenv.mkDerivation {
>    # A native compiler is needed to build tools needed at build time
>    depsBuildBuild = [ buildPackages.stdenv.cc perl ];
>  
> -  buildInputs = [ xz.bin bash libintl ]
> +  buildInputs = [ (lib.getBin xz) bash libintl ]

We don't need that here anymore. At the time the tarball was in the xz format but now we have gz and strictDeps is already set.

I've also built the package with and without xz and diffoscope didn't find changes except the store path change.
