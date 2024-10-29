From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bb: fix darwin / clang
Date: Tue, 29 Oct 2024 02:48:23 +0000
Message-ID: <351820.rc1820004325@nixpkgs.nixlore.dev>
In-Reply-To: <351820.rc1819212258@nixpkgs.nixlore.dev>
References: <351820@nixpkgs.nixlore.dev> <351820.rc1819212258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351820#discussion_r1820004325
X-GitHub-Login: paparodeo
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

reverted update to use sed rather than patch. https://github.com/NixOS/nixpkgs/compare/b014ac23e569bf31e56797d520457cd9f99f12bc..277748552d2e7b5ed309bc36e53c4558bdecdc37
