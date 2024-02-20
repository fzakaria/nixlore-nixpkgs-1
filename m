From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mingw32 support qtbase
Date: Tue, 20 Feb 2024 01:22:38 +0000
Message-ID: <287077.rc1495134792@nixpkgs.nixlore.dev>
In-Reply-To: <287077.rc1495088812@nixpkgs.nixlore.dev>
References: <287077@nixpkgs.nixlore.dev> <287077.rc1495088812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287077#discussion_r1495134792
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

>  I didn't know that you can use mingw as a build platform.

I don't know either, but we want to support that right?

>  I can modfiy the logic to `(stdenv.hostPlatfrom.isMinGW && (stdenv.hostPlatfrom != stdenv stdenv.buildPlatform))` if there is concern.

More like `(stdenv.hostPlatfrom.isMinGW && (!stdenv.buildPlatform.canExecute stdenv.hostPlatform))`. But why is mingw special? Shouldn't the same apply to cross compilation to all platforms?
