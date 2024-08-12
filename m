From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] qt6.qtdeclarative: slightly less bad hack to make it build on Darwin again
Date: Mon, 12 Aug 2024 09:15:36 +0000
Message-ID: <334087.rc1713413012@nixpkgs.nixlore.dev>
In-Reply-To: <334087.patch.643f0b182921@nixpkgs.nixlore.dev>
References: <334087@nixpkgs.nixlore.dev> <334087.patch.643f0b182921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334087#discussion_r1713413012
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
> @@ -4,24 +4,27 @@
> [...]
>      # add version specific QML import path
>      ../patches/0002-qtdeclarative-also-use-versioned-qml-paths.patch
>    ];
> +
>    cmakeFlags = [
>      "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderTools"
> +    # for some reason doesn't get found automatically on Darwin
> +    "-DPython_EXECUTABLE=${lib.getExe pkgsBuildBuild.python3}"

nit: `lib.cmakeFeature`
