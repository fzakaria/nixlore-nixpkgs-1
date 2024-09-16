From: "outfoxxed" <outfoxxed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6.qtdeclarative: re-enable qml caching
Date: Mon, 16 Sep 2024 03:24:01 +0000
Message-ID: <339706.rc1760485959@nixpkgs.nixlore.dev>
In-Reply-To: <339706.rc1752287818@nixpkgs.nixlore.dev>
References: <339706@nixpkgs.nixlore.dev> <339706.rc1752287818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339706#discussion_r1760485959
X-GitHub-Login: outfoxxed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
> @@ -15,12 +15,22 @@ qtModule {
> [...]
> +    ../patches/qtdeclarative-include-store-paths-in-qmlc-paths.patch
>      # add version specific QML import path
>      ../patches/0002-qtdeclarative-also-use-versioned-qml-paths.patch
>    ];
>  
> +  # Only qml files with a matching tag will be loaded by qtdeclarative,
> +  # so it is set to the unique store path of the build.
> +  # The maximum length of the tag is 48 bytes, so the path is trimmed to

It contains the whole hash already. Are hash conflicts common enough that this should be a concern?
