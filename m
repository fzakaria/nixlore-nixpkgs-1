From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golly: fix build on darwin
Date: Wed, 21 May 2025 19:11:42 +0000
Message-ID: <409514.rc2100988398@nixpkgs.nixlore.dev>
In-Reply-To: <409514.patch.9be97d3de7ee@nixpkgs.nixlore.dev>
References: <409514@nixpkgs.nixlore.dev> <409514.patch.9be97d3de7ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409514#discussion_r2100988398
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/golly/default.nix b/pkgs/applications/science/misc/golly/default.nix
> @@ -35,24 +36,45 @@ stdenv.mkDerivation rec {
>      wrapGAppsHook3
>    ];
>  
> +  enableParallelBuilding = true;
> +
> +  preConfigure = lib.optionalString stdenv.isDarwin ''
> +    export NIX_CFLAGS_COMPILE+=" -L$SDKROOT/System/Library/Frameworks/OpenGL.framework/Versions/Current/Libraries"

You can replace `-lGL -lGLU` with this in the relevant makefile instead (seems more elegant)
