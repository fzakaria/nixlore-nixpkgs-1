From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoconf-archive: Fix build on FreeBSD
Date: Wed, 15 May 2024 17:18:21 +0000
Message-ID: <311760.rc1601997916@nixpkgs.nixlore.dev>
In-Reply-To: <311760.rc1601210233@nixpkgs.nixlore.dev>
References: <311760@nixpkgs.nixlore.dev> <311760.rc1601210233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311760#discussion_r1601997916
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/autoconf-archive/default.nix b/pkgs/development/tools/misc/autoconf-archive/default.nix
> @@ -13,6 +13,7 @@ stdenv.mkDerivation rec {
>    enableParallelBuilding = true;
>  
>    buildInputs = [ xz ];
> +  nativeBuildInputs = lib.optionals stdenv.buildPlatform.isFreeBSD [ texinfo ];

See conversation with John on the main thread. The unqualified-uname problem which precipitates this is present for a few operating systems, but I believe FreeBSD is the only one we support building from. We _can_ enable this for all platforms and it will be harmless, but I think this signals the mechanism more clearly. I can also add a comment.
