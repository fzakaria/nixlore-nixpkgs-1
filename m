From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.{shiboken6,pyside6}: 6.5.2 -> 6.6.0
Date: Tue, 21 Nov 2023 12:21:43 +0000
Message-ID: <265987.rc1400521966@nixpkgs.nixlore.dev>
In-Reply-To: <265987.rc1400460544@nixpkgs.nixlore.dev>
References: <265987@nixpkgs.nixlore.dev> <265987.rc1400460544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265987#discussion_r1400521966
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

I'll compare, but patchShebangs is probably clearer so I'll probably switch to that (I vaguely recall thinking it expected to run scripts in the same phase they were generated, which is why I didn't do that to begin with, but I may have misremembered/misunderstood)

Also since this is only for build-time tooling and so both should choose the correct bash for cross
