From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] minetest: 5.9.1 -> 5.10.0, rename to luanti
Date: Tue, 12 Nov 2024 14:55:03 +0000
Message-ID: <355231.rc1838248458@nixpkgs.nixlore.dev>
In-Reply-To: <355231.patch.95c217af2622@nixpkgs.nixlore.dev>
References: <355231@nixpkgs.nixlore.dev> <355231.patch.95c217af2622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355231#discussion_r1838248458
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minetest/default.nix b/pkgs/games/minetest/default.nix
> @@ -125,14 +125,9 @@ stdenv.mkDerivation (finalAttrs: {
>        prometheus-cpp
>      ];
>  
> -  postPatch =
> -    ''
> -      substituteInPlace src/filesys.cpp \
> -        --replace-fail "/bin/rm" "${coreutils}/bin/rm"

Looks like they changed it to relative `"rm"` (https://github.com/minetest/minetest/pull/15238). I think we still want to patch it
