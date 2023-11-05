From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] qt5: fix cross
Date: Sun, 05 Nov 2023 04:25:23 +0000
Message-ID: <264965.rc1382504080@nixpkgs.nixlore.dev>
In-Reply-To: <264965.rc1382497028@nixpkgs.nixlore.dev>
References: <264965@nixpkgs.nixlore.dev> <264965.rc1382497028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264965#discussion_r1382504080
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtdeclarative.nix b/pkgs/development/libraries/qt-5/modules/qtdeclarative.nix
> @@ -21,4 +23,10 @@ qtModule {
> [...]
>      "bin/qmltestrunner"
>    ];
> +  postFixup = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
> +    mv $dev/bin/qmlformat $bin/bin/qmlformat
> +    mv $dev/bin/qmltyperegistrar $bin/bin/qmltyperegistrar
> +    ln -s $bin/bin/qmlformat $dev/bin/qmlformat
> +    ln -s $bin/bin/qmltyperegistrar $dev/bin/qmltyperegistrar
> +  '';

I'm running a build to get the exact failure, but IIRC it's related to the fact that we can't keep hostPlatform binaries out of the $PATH because:
- QT puts `qmake` and `libQtBase` in the same package
- QT goes bananas with `propagatedBuildInputs` and there is no way to "unpropagate" or "block propagation" of dependencies at a certain point in the tree.
