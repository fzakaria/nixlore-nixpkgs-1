From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtdeclarative: add mingw support
Date: Tue, 19 Mar 2024 23:53:40 +0000
Message-ID: <297225.rc1531282144@nixpkgs.nixlore.dev>
In-Reply-To: <297225.patch.75dd5faddc36@nixpkgs.nixlore.dev>
References: <297225@nixpkgs.nixlore.dev> <297225.patch.75dd5faddc36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297225#discussion_r1531282144
X-GitHub-Login: seanybaggins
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

This is the line that triggers the mass rebuild. I don't think python 3 is is supposed to build a propagatedBuildInput
