From: "jrobinson-uk" <jrobinson-uk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brickstore: init at 0-unstable-2024-05-02
Date: Wed, 08 May 2024 07:47:17 +0000
Message-ID: <309937.c2099959933@nixpkgs.nixlore.dev>
In-Reply-To: <309937@nixpkgs.nixlore.dev>
References: <309937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309937#issuecomment-2099959933
X-GitHub-Login: jrobinson-uk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not exactly sure how package this but I think this will set you in the right direction.
> 
> ```nix
> {
>   lib,
>   stdenv,
>   qt6,
>   libsForQt5,
>   fetchFromGitHub,
>   gst_all_1,
>   cmake,
>   libglvnd,
>   tbb,
>   ninja,
>   pkg-config,
> }:
> let
>   inherit (libsForQt5) qcoro;
> in
> stdenv.mkDerivation (finalAttrs: {
>   pname = "brickstore";
>   version = "0-unstable-2024-05-02";
> 
>   src = fetchFromGitHub {
>     owner = "rgriebl";
>     repo = finalAttrs.pname;
>     rev = "v2024.5.2";
>     hash = "sha256-Bu9oNbZm3lx/CfYAReHyWe/kW+kaefDWeBtWLHOCORU=";
>     fetchSubmodules = true;
>   };
> 
>   nativeBuildInputs = [
>     cmake
>     libglvnd
>     ninja
>     pkg-config
>     qcoro
>     qt6.qtdoc
>     qt6.qtdeclarative
>     qt6.qtimageformats
>     qt6.qtmultimedia
>     qt6.qtquick3d
>     qt6.qtquicktimeline
>     qt6.qtshadertools
>     qt6.qttools
>     qt6.qtwayland
>     qt6.wrapQtAppsHook
>     tbb
>   ];
> 
>   preConfigure = ''
>     # deletes line https://github.com/rgriebl/brickstore/blob/1e62a8bdf7da848a0033b8647d3711d95a3afd8d/cmake/BuildQCoro.cmake#L21
>     # This isn't good but not sure how to do it via substituteInPlace
>     sed -i '/^)$/d' cmake/BuildQCoro.cmake
> 
>     substituteInPlace cmake/BuildQCoro.cmake \
>       --replace-fail 'FetchContent_Declare(' ' ' \
>       --replace-fail '    qcoro' ' ' \
>       --replace-fail '    GIT_REPOSITORY https://github.com/danvratil/qcoro.git' ' ' \
>       --replace-fail '    GIT_TAG        v''${QCORO_VERSION}' ' ' \
>       --replace-fail 'FetchContent_GetProperties(qcoro)' ' ' \
>       --replace-fail 'FetchContent_Populate(qcoro)' ' ' \
>       --replace-fail \
>         'add_subdirectory(''${qcoro_SOURCE_DIR} ''${qcoro_BINARY_DIR} EXCLUDE_FROM_ALL)' \
>         'add_subdirectory(${qcoro.src} ${qcoro}bin/qcoro)'
>   '';
> 
>   qtWrapperArgs = [
>     ''
>       --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : ${
>         lib.makeLibraryPath [
>           gst_all_1.gstreamer
>           gst_all_1.gst-plugins-base
>           gst_all_1.gst-plugins-good
>           gst_all_1.gst-plugins-bad
>           gst_all_1.gst-plugins-ugly
>           gst_all_1.gst-libav
>         ]
>       }
>     ''
>   ];
> 
>   meta = {
>     changelog = "https://github.com/rgriebl/brickstore/blob/main/CHANGELOG.md";
>     description = "BrickLink offline management tool";
>     homepage = "https://www.brickstore.dev/";
>     license = lib.licenses.gpl3Plus;
>     longDescription = ''
>       BrickStore is a BrickLink offline management tool.
>       It is multi-platform (Windows, macOS and Linux as well as iOS and Android),
>       multilingual (currently English, German, Spanish, Swedish and French), fast and stable.
>     '';
>     maintainers = with lib.maintainers; [ legojames ];
>     platforms = lib.platforms.linux;
>   };
> })
> ```

Is this to replace my patch approach? I took that approach as I thought I read something that said that downloading addtional requirements should be done using nixos helper tools like fetchFromGithub
