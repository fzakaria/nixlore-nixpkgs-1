From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.{shiboken6,pyside6}: 6.5.2 -> 6.6.0
Date: Tue, 07 Nov 2023 12:47:42 +0000
Message-ID: <265987.rc1384859324@nixpkgs.nixlore.dev>
In-Reply-To: <265987.rc1384569006@nixpkgs.nixlore.dev>
References: <265987@nixpkgs.nixlore.dev> <265987.rc1384569006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265987#discussion_r1384859324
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

It's a build-time shell that's needed here and stdenv [sets SHELL in the setup hook](https://github.com/NixOS/nixpkgs/blob/2ed7a5ab5962a9a88210900a2b3b24f8e8d9cba4/pkgs/stdenv/generic/builder.sh#L10) and stdenv actually [bails if it's not set](https://github.com/NixOS/nixpkgs/blob/2ed7a5ab5962a9a88210900a2b3b24f8e8d9cba4/pkgs/stdenv/generic/setup.sh#L439)

If you have a suggestion for something clearer or more idiomatic though I can change it!
