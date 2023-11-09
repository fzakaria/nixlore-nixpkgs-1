From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: Fix cross compiling
Date: Thu, 09 Nov 2023 19:59:34 +0000
Message-ID: <266247.rc1388522353@nixpkgs.nixlore.dev>
In-Reply-To: <266247.rc1386810616@nixpkgs.nixlore.dev>
References: <266247@nixpkgs.nixlore.dev> <266247.rc1386810616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266247#discussion_r1388522353
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
> @@ -61,6 +61,7 @@ edk2 = stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ pythonEnv ];
>    depsBuildBuild = [ buildPackages.stdenv.cc buildPackages.util-linux buildPackages.bash ];
> +  buildInputs = [ libuuid ];

libuuid and util-linux are aliases of one-another.
