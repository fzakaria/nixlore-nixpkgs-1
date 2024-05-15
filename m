From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoconf-archive: Fix build on FreeBSD
Date: Wed, 15 May 2024 18:25:48 +0000
Message-ID: <311760.rc1602077978@nixpkgs.nixlore.dev>
In-Reply-To: <311760.rc1601210233@nixpkgs.nixlore.dev>
References: <311760@nixpkgs.nixlore.dev> <311760.rc1601210233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311760#discussion_r1602077978
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/autoconf-archive/default.nix b/pkgs/development/tools/misc/autoconf-archive/default.nix
> @@ -13,6 +13,7 @@ stdenv.mkDerivation rec {
>    enableParallelBuilding = true;
>  
>    buildInputs = [ xz ];
> +  nativeBuildInputs = lib.optionals stdenv.buildPlatform.isFreeBSD [ texinfo ];

Could maybe use a comment, then, since not everybody's going to have a FreeBSD build machine around to check for themselves why it's required.
