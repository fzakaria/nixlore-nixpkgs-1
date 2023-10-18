From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive: add python bindings
Date: Wed, 18 Oct 2023 22:26:02 +0000
Message-ID: <261150.rc1364625692@nixpkgs.nixlore.dev>
In-Reply-To: <261150.patch.b3858cb6b8da@nixpkgs.nixlore.dev>
References: <261150@nixpkgs.nixlore.dev> <261150.patch.b3858cb6b8da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261150#discussion_r1364625692
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfive/default.nix b/pkgs/development/libraries/libfive/default.nix
> @@ -26,7 +27,7 @@ stdenv.mkDerivation {
>    };
>  
>    nativeBuildInputs = [ wrapQtAppsHook cmake ninja pkg-config ];
> -  buildInputs = [ eigen zlib libpng boost guile qtbase ]
> +  buildInputs = [ eigen zlib libpng boost guile python3 qtbase ]

Only add python if built with `toPythonModule`, this can be condition on a input like `, enablePython ?? false`, which the version in `pkgs/top-level/python-packages.nix` sets to `true`
