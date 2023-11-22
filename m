From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.{shiboken6,pyside6}: 6.5.2 -> 6.6.0
Date: Wed, 22 Nov 2023 07:53:58 +0000
Message-ID: <265987.rc1401636845@nixpkgs.nixlore.dev>
In-Reply-To: <265987.patch.f272f575abdb@nixpkgs.nixlore.dev>
References: <265987@nixpkgs.nixlore.dev> <265987.patch.f272f575abdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265987#discussion_r1401636845
X-GitHub-Login: Mic92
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

Are the single quotes intended here? Who is expanding ${BASH} in this case, cmake?
 
```suggestion
    substituteInPlace cmake/ShibokenHelpers.cmake --replace '#!/bin/bash' "#!''${BASH}"
```
