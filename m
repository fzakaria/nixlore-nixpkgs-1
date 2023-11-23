From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] edk2 cross fix
Date: Thu, 23 Nov 2023 14:20:40 +0000
Message-ID: <269238.rc1403449033@nixpkgs.nixlore.dev>
In-Reply-To: <269238.rc1402598670@nixpkgs.nixlore.dev>
References: <269238@nixpkgs.nixlore.dev> <269238.rc1402598670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269238#discussion_r1403449033
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
> @@ -61,6 +61,7 @@ edk2 = stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ pythonEnv ];
>    depsBuildBuild = [ buildPackages.stdenv.cc buildPackages.util-linux buildPackages.bash ];
> +  buildInputs = [ libuuid ];

@LunNova during cross build it fail on missing `-luuid` (see linked issue https://github.com/NixOS/nixpkgs/issues/245188)
