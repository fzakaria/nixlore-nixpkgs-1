From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bb: fix darwin / clang
Date: Mon, 28 Oct 2024 14:50:17 +0000
Message-ID: <351820.rc1819212258@nixpkgs.nixlore.dev>
In-Reply-To: <351820.patch.338e666e6bd8@nixpkgs.nixlore.dev>
References: <351820@nixpkgs.nixlore.dev> <351820.patch.338e666e6bd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351820#discussion_r1819212258
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bb/default.nix b/pkgs/applications/misc/bb/default.nix
> @@ -9,19 +9,22 @@ stdenv.mkDerivation rec {
> [...]
>      aalib ncurses libmikmod
>      xorg.libXau xorg.libXdmcp xorg.libX11
> -  ] ++ lib.optional stdenv.hostPlatform.isDarwin darwin.apple_sdk.frameworks.CoreAudio;
> +  ];
> 
> -  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
> -    sed -i -e '/^#include <malloc.h>$/d' *.c
> +  postPatch = ''

This sed tweaking is starting to become a little too complex, wouldn't it be better just write a patch?
