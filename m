From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mingw support qt6 qtmultimedia staging
Date: Wed, 20 Mar 2024 21:08:06 +0000
Message-ID: <297499.rc1532876983@nixpkgs.nixlore.dev>
In-Reply-To: <297499.patch.249e5d41d249@nixpkgs.nixlore.dev>
References: <297499@nixpkgs.nixlore.dev> <297499.patch.249e5d41d249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297499#discussion_r1532876983
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
> @@ -3,16 +3,24 @@
> [...]
>      # prevent headaches from stale qmlcache data
>      ../patches/qtdeclarative-default-disable-qmlcache.patch
>      # add version specific QML import path
>      ../patches/qtdeclarative-qml-paths.patch
>    ];
> +  cmakeFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
> +    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderTools"
> +    "-DQt6QmlTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QmlTools"

I think this is also correct when stdenv.buildPlatform.canExecute stdenv.hostPlatform so this could be made unconditional. Making this kind of statement unconditional helps prevent bit-rot. you can leave a comment that this is required for cross, though, so that people don't remove it thinking it's not necessary.
