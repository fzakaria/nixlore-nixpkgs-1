From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mingw32 support qtbase
Date: Mon, 26 Feb 2024 22:48:16 +0000
Message-ID: <287077.rc1503408945@nixpkgs.nixlore.dev>
In-Reply-To: <287077.patch.174ca6a2ea03@nixpkgs.nixlore.dev>
References: <287077@nixpkgs.nixlore.dev> <287077.patch.174ca6a2ea03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287077#discussion_r1503408945
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -232,7 +241,11 @@ stdenv.mkDerivation rec {
> [...]
>      # error: 'path' is unavailable: introduced in macOS 10.15
>      "-DQT_FEATURE_cxx17_filesystem=OFF"
> -  ] ++ lib.optional (qttranslations != null) "-DINSTALL_TRANSLATIONSDIR=${qttranslations}/translations";
> +  ] ++ lib.optionals isCrossBuild [
> +    "-DQT_HOST_PATH=${pkgsBuildBuild.qt6.qtbase}"
> +    "-DQt6HostInfo_DIR=${pkgsBuildBuild.qt6.qtbase}/lib/cmake/Qt6HostInfo"
> +  ]
> +  ++ lib.optional (qttranslations != null && !stdenv.hostPlatform.isMinGW) "-DINSTALL_TRANSLATIONSDIR=${qttranslations}/translations";

```suggestion
  ++ lib.optional (qttranslations != null && !isCrossBuild) "-DINSTALL_TRANSLATIONSDIR=${qttranslations}/translations";
```
