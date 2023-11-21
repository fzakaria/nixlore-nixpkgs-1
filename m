From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.{shiboken6,pyside6}: 6.5.2 -> 6.6.0
Date: Tue, 21 Nov 2023 11:54:13 +0000
Message-ID: <265987.rc1400462612@nixpkgs.nixlore.dev>
In-Reply-To: <265987.patch.f272f575abdb@nixpkgs.nixlore.dev>
References: <265987@nixpkgs.nixlore.dev> <265987.patch.f272f575abdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265987#discussion_r1400462612
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shiboken6/default.nix b/pkgs/development/python-modules/shiboken6/default.nix
> @@ -47,6 +54,10 @@ stdenv'.mkDerivation rec {
>      "-DBUILD_TESTS=OFF"
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace cmake/ShibokenHelpers.cmake --replace '#!/bin/bash' "#!$SHELL"
> +  '';
> +
>    # Due to Shiboken.abi3.so being linked to libshiboken6.abi3.so.6.5 in the build tree,

you should also probably change libshiboken6.abi3.6.5.dylib to libshiboken6.abi3.6.6.dylib (haven't tested this on Darwin yet, but it's highly likely)
