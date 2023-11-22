From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.{shiboken6,pyside6}: 6.5.2 -> 6.6.0
Date: Wed, 22 Nov 2023 11:14:44 +0000
Message-ID: <265987.rc1401890937@nixpkgs.nixlore.dev>
In-Reply-To: <265987.rc1401636845@nixpkgs.nixlore.dev>
References: <265987@nixpkgs.nixlore.dev> <265987.rc1401636845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265987#discussion_r1401890937
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shiboken6/default.nix b/pkgs/development/python-modules/shiboken6/default.nix
> @@ -47,14 +54,18 @@ stdenv'.mkDerivation rec {
>      "-DBUILD_TESTS=OFF"
>    ];
>  
> -  # Due to Shiboken.abi3.so being linked to libshiboken6.abi3.so.6.5 in the build tree,
> +  postPatch = ''
> +    substituteInPlace cmake/ShibokenHelpers.cmake --replace '#!/bin/bash' '#!''${BASH}'

Yes it's a cmake var available in that file, so that way we don't have to care what platform it is running on and builds outside of the nix sandbox using our shiboken would work too

Should I add a comment to clarify that it is intentional and that it is using a CMake var?
