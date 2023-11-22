From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.{shiboken6,pyside6}: 6.5.2 -> 6.6.0
Date: Wed, 22 Nov 2023 11:12:50 +0000
Message-ID: <265987.rc1401888882@nixpkgs.nixlore.dev>
In-Reply-To: <265987.rc1400460544@nixpkgs.nixlore.dev>
References: <265987@nixpkgs.nixlore.dev> <265987.rc1400460544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265987#discussion_r1401888882
X-GitHub-Login: lilyinstarlight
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

I could, but anything using shiboken downstream could potentially have the same issue and inheriting the postConfigure would also mean something else shiboken-build-specific couldn't be added in it anymore

I'd really rather our shiboken package just work out of the box with something that's a potentially upstreamable change, rather than having to remember to patchShebangs downstreams

Would you be okay with what I currently have in `postPatch`?

Thank you again for the review!
