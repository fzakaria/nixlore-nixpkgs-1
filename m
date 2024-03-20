From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mingw support qt6 qtmultimedia staging
Date: Wed, 20 Mar 2024 21:08:27 +0000
Message-ID: <297499.rc1532877310@nixpkgs.nixlore.dev>
In-Reply-To: <297499.patch.249e5d41d249@nixpkgs.nixlore.dev>
References: <297499@nixpkgs.nixlore.dev> <297499.patch.249e5d41d249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297499#discussion_r1532877310
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
> @@ -3,16 +3,24 @@
> [...]
> +, pkgsBuildBuild
>  }:
>  
>  qtModule {
>    pname = "qtdeclarative";
> -  propagatedBuildInputs = [ qtbase qtlanguageserver qtshadertools openssl python3 ];
> +  propagatedBuildInputs = [ qtbase qtlanguageserver qtshadertools openssl ];
> +  nativeBuildInputs = [ python3 ];

feel free to set `strictDeps = true;` to ensure this does not regress
