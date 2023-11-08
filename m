From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: Fix cross compiling
Date: Wed, 08 Nov 2023 15:32:26 +0000
Message-ID: <266247.rc1386810616@nixpkgs.nixlore.dev>
In-Reply-To: <266247.patch.328bc1a9a442@nixpkgs.nixlore.dev>
References: <266247@nixpkgs.nixlore.dev> <266247.patch.328bc1a9a442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266247#discussion_r1386810616
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
> @@ -61,6 +61,7 @@ edk2 = stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ pythonEnv ];
>    depsBuildBuild = [ buildPackages.stdenv.cc buildPackages.util-linux buildPackages.bash ];
> +  buildInputs = [ libuuid ];

Weird, `libuuid` used to be here but was removed in https://github.com/nixos/nixpkgs/commit/9ccccc3e255948be13079138d09b3b21da1a5e23 "edk2: fix cross compilation" @symphorien 

How is native compilation finding it
Vendoring?
