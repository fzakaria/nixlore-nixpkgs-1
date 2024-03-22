From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mingw support qt6 qtmultimedia staging
Date: Fri, 22 Mar 2024 13:00:24 +0000
Message-ID: <297499.rc1535537681@nixpkgs.nixlore.dev>
In-Reply-To: <297499.rc1535385432@nixpkgs.nixlore.dev>
References: <297499@nixpkgs.nixlore.dev> <297499.rc1535385432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297499#discussion_r1535537681
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
> @@ -3,16 +3,29 @@
> [...]
> +  nativeBuildInputs = [ python3 ];
>    patches = [
>      # prevent headaches from stale qmlcache data
>      ../patches/qtdeclarative-default-disable-qmlcache.patch
>      # add version specific QML import path
>      ../patches/qtdeclarative-qml-paths.patch
>    ];
> +  # Conditional is required to prevent infinate recursion during a cross build

is this comment still needed? it's not above conditional, maybe you removed the conditional?
