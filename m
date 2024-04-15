From: "sgrb" <sgrb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: build fixes for ghcjs platform
Date: Mon, 15 Apr 2024 17:04:35 +0000
Message-ID: <304325.rc1566170647@nixpkgs.nixlore.dev>
In-Reply-To: <304325.patch.e9a9a3adfe2f@nixpkgs.nixlore.dev>
References: <304325@nixpkgs.nixlore.dev> <304325.patch.e9a9a3adfe2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304325#discussion_r1566170647
X-GitHub-Login: sgrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -40,7 +42,7 @@ in
>  , enableSharedExecutables ? false
>  , enableSharedLibraries ? !stdenv.hostPlatform.isStatic && (ghc.enableShared or false)
>  , enableDeadCodeElimination ? (!stdenv.isDarwin)  # TODO: use -dead_strip for darwin
> -, enableStaticLibraries ? !(stdenv.hostPlatform.isWindows or stdenv.hostPlatform.isWasm)

`or` here was a mistake, since `isWindows` attribute is always present - it actually always equal to `stdenv.hostPlatform.isWindows`. ghcjs platform also misses static library support now.
