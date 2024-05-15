From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoconf-archive: Fix build on FreeBSD
Date: Wed, 15 May 2024 18:47:01 +0000
Message-ID: <311760.rc1602103113@nixpkgs.nixlore.dev>
In-Reply-To: <311760.rc1601210233@nixpkgs.nixlore.dev>
References: <311760@nixpkgs.nixlore.dev> <311760.rc1601210233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311760#discussion_r1602103113
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/autoconf-archive/default.nix b/pkgs/development/tools/misc/autoconf-archive/default.nix
> @@ -13,6 +13,7 @@ stdenv.mkDerivation rec {
>    enableParallelBuilding = true;
>  
>    buildInputs = [ xz ];
> +  nativeBuildInputs = lib.optionals stdenv.buildPlatform.isFreeBSD [ texinfo ];

Ah, it finally clicked what the "modified-file check" means / how that matters. Got it.
