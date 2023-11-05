From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] qt5: fix cross
Date: Sun, 05 Nov 2023 05:53:38 +0000
Message-ID: <264965.rc1382512308@nixpkgs.nixlore.dev>
In-Reply-To: <264965.rc1382497028@nixpkgs.nixlore.dev>
References: <264965@nixpkgs.nixlore.dev> <264965.rc1382497028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264965#discussion_r1382512308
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

I was mistaken; it is not necessary anymore.  At one point in my development process it was, but it no longer is.

- https://github.com/NixOS/nixpkgs/pull/265583
