From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: Fix cross compiling
Date: Fri, 10 Nov 2023 03:51:44 +0000
Message-ID: <266247.rc1388847300@nixpkgs.nixlore.dev>
In-Reply-To: <266247.rc1386810616@nixpkgs.nixlore.dev>
References: <266247@nixpkgs.nixlore.dev> <266247.rc1386810616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266247#discussion_r1388847300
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

But strictDeps is enabled, it's probably the depsBuildBuild compiler finding it 

Why is a build build compiler needed here, if it's just because there's a gcc hardcoded then it's wrong
