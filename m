From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podofo: fix library path in pkg-config file
Date: Sat, 06 Apr 2024 10:02:44 +0000
Message-ID: <301232.rc1554560277@nixpkgs.nixlore.dev>
In-Reply-To: <301232.patch.bd9f1f215588@nixpkgs.nixlore.dev>
References: <301232@nixpkgs.nixlore.dev> <301232.patch.bd9f1f215588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301232#discussion_r1554560277
X-GitHub-Login: SuperSandro2000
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

At least this line can be swapped to substituteInPlace --replace-fail so that it doesn't silently break in the next update.
