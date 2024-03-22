From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mingw support qt6 qtmultimedia staging
Date: Fri, 22 Mar 2024 10:43:01 +0000
Message-ID: <297499.rc1535386506@nixpkgs.nixlore.dev>
In-Reply-To: <297499.patch.249e5d41d249@nixpkgs.nixlore.dev>
References: <297499@nixpkgs.nixlore.dev> <297499.patch.249e5d41d249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297499#discussion_r1535386506
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
> @@ -3,16 +3,29 @@
> [...]
>      # add version specific QML import path
>      ../patches/qtdeclarative-qml-paths.patch
>    ];
> +  # Conditional is required to prevent infinate recursion during a cross build
> +  cmakeFlags = [
> +    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderTools"
> +  ]
> +  # Conditional is required to preveDnt infinate recursion during a cross build

Topos: prevent, infinite.
