From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mingw32 support qtbase
Date: Mon, 19 Feb 2024 23:39:10 +0000
Message-ID: <287077.rc1495088812@nixpkgs.nixlore.dev>
In-Reply-To: <287077.patch.174ca6a2ea03@nixpkgs.nixlore.dev>
References: <287077@nixpkgs.nixlore.dev> <287077.patch.174ca6a2ea03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287077#discussion_r1495088812
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -174,35 +177,44 @@ stdenv.mkDerivation rec {
> [...]
>    nativeBuildInputs = [ bison flex gperf lndir perl pkg-config which cmake xmlstarlet ninja ]
>      ++ lib.optionals stdenv.isDarwin [ moveBuildTree ];
>  
>    propagatedNativeBuildInputs = [ lndir ];
>  
> +  depsBuildBuild = lib.optionals stdenv.hostPlatform.isMinGW [
> +    pkgsBuildBuild.qt6.qtbase
> +  ];

Doesn't this cause inf recursion when doing native compilation on mingw?
