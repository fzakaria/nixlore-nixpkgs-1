From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podofo: fix library path in pkg-config file
Date: Sat, 06 Apr 2024 13:38:08 +0000
Message-ID: <301232.rc1554588011@nixpkgs.nixlore.dev>
In-Reply-To: <301232.rc1554560277@nixpkgs.nixlore.dev>
References: <301232@nixpkgs.nixlore.dev> <301232.rc1554560277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301232#discussion_r1554588011
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/podofo/0.10.x.nix b/pkgs/development/libraries/podofo/0.10.x.nix
> @@ -53,8 +53,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
> -  postInstall = ''
> -    moveToOutput lib "$lib"
> +  postPatch = ''
> +    # Use GNU directories to fix multiple outputs
> +    sed -i src/podofo/CMakeLists.txt \
> +        -e 's/LIBDIRNAME/CMAKE_INSTALL_LIBDIR/g'

Good call: it wasn't even necessary. The new versions are already using the standard GNU directories.
