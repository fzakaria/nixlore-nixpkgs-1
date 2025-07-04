From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] openmw: refactor
Date: Fri, 04 Jul 2025 23:58:43 +0000
Message-ID: <422562.patch.a58b98e968e4@nixpkgs.nixlore.dev>
In-Reply-To: <422562@nixpkgs.nixlore.dev>
References: <422562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422562/commits/a58b98e968e482ee4afd481ecf24bad9a6bf40d8
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The usual code modernisation (finalAttrs, no with lib; in meta, no pname interpolation), and CMAKE variables now use lib.cmake*.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/op/openmw/package.nix       | 149 +++++++++++++++++++
 pkgs/games/openmw/default.nix            | 130 ----------------
 pkgs/games/openmw/tes3mp-gcc14-fix.patch |  25 ----
 pkgs/games/openmw/tes3mp.nix             | 179 -----------------------
 pkgs/games/openmw/tes3mp.patch           |  13 --
 pkgs/games/tes3mp/default.nix            | 179 +++++++++++++++++++++++
 pkgs/games/tes3mp/tes3mp-gcc14-fix.patch |  25 ++++
 pkgs/games/tes3mp/tes3mp.patch           |  13 ++
 pkgs/top-level/all-packages.nix          |   4 +-
 9 files changed, 367 insertions(+), 350 deletions(-)
 create mode 100644 pkgs/by-name/op/openmw/package.nix
 delete mode 100644 pkgs/games/openmw/default.nix
 delete mode 100644 pkgs/games/openmw/tes3mp-gcc14-fix.patch
 delete mode 100644 pkgs/games/openmw/tes3mp.nix
 delete mode 100644 pkgs/games/openmw/tes3mp.patch
 create mode 100644 pkgs/games/tes3mp/default.nix
 create mode 100644 pkgs/games/tes3mp/tes3mp-gcc14-fix.patch
 create mode 100644 pkgs/games/tes3mp/tes3mp.patch

diff --git a/pkgs/by-name/op/openmw/package.nix b/pkgs/by-name/op/openmw/package.nix
new file mode 100644
index 000000000000..0720f976e1c7
--- /dev/null
+++ b/pkgs/by-name/op/openmw/package.nix
@@ -0,0 +1,149 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  fetchpatch,
+
+  SDL2,
+  boost,
+  bullet,
+  cmake,
+  collada-dom,
+  ffmpeg,
+  libXt,
+  lua,
+  luajit,
+  lz4,
+  mygui,
+  openal,
+  openscenegraph,
+  pkg-config,
+  qt6Packages,
+  recastnavigation,
+  unshield,
+  yaml-cpp,
+
+  GLPreference ? "GLVND",
+}:
+let
+  inherit (stdenv.hostPlatform) isDarwin isLinux isAarch64;
+  isAarch64Linux = isLinux && isAarch64;
+in
+assert lib.assertOneOf "GLPreference" GLPreference [
+  "GLVND"
+  "LEGACY"
+];
+stdenv.mkDerivation (finalAttrs: {
+  pname = "openmw";
+  version = "0.49.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  osg' = (openscenegraph.override { colladaSupport = true; }).overrideAttrs (oldAttrs: {
+    patches = (oldAttrs.patches or [ ]) ++ [
+      (fetchpatch {
+        # Darwin: Without this patch, OSG won't build osgdb_png.so, which is required by OpenMW.
+        name = "darwin-osg-plugins-fix.patch";
+        url = "https://gitlab.com/OpenMW/openmw-dep/-/raw/1305497c009dc0e7a6a70fe14f0a2f92b96cbcb4/macos/osg.patch";
+        hash = "sha256-G8Y+fnR6FRGxECWrei/Ixch3A3PkRfH6b5q9iawsSCY=";
+      })
+    ];
+    cmakeFlags =
+      (oldAttrs.cmakeFlags or [ ])
+      ++ [
+        "-Wno-dev"
+        (lib.cmakeFeature "OpenGL_GL_PREFERENCE" GLPreference)
+        (lib.cmakeBool "BUILD_OSG_PLUGINS_BY_DEFAULT" false)
+        (lib.cmakeBool "BUILD_OSG_DEPRECATED_SERIALIZERS" false)
+      ]
+      ++ (map (plugin: lib.cmakeBool "BUILD_OSG_PLUGIN_${plugin}" true) [
+        "BMP"
+        "DAE"
+        "DDS"
+        "FREETYPE"
+        "JPEG"
+        "OSG"
+        "PNG"
+        "TGA"
+      ]);
+  });
+
+  bullet' = bullet.overrideAttrs (oldAttrs: {
+    cmakeFlags = (oldAttrs.cmakeFlags or [ ]) ++ [
+      "-Wno-dev"
+      (lib.cmakeFeature "OpenGL_GL_PREFERENCE" GLPreference)
+      (lib.cmakeBool "USE_DOUBLE_PRECISION" true)
+      (lib.cmakeBool "BULLET2_MULTITHREADING" true)
+    ];
+  });
+
+  src = fetchFromGitLab {
+    owner = "OpenMW";
+    repo = "openmw";
+    tag = "openmw-${finalAttrs.version}";
+    hash = "sha256-Eyjn3jPpo0d7XENg0Ea/3MN60lZBSUAMkz1UtTiIP80=";
+  };
+
+  postPatch = ''
+    sed '1i#include <memory>' -i components/myguiplatform/myguidatamanager.cpp # gcc12
+  ''
+  # Don't fix Darwin app bundle
+  + lib.optionalString isDarwin ''
+    sed -i '/fixup_bundle/d' CMakeLists.txt
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ]
+  ++ (with qt6Packages; [
+    wrapQtAppsHook
+  ]);
+
+  # If not set, OSG plugin .so files become shell scripts on Darwin.
+  dontWrapQtApps = isDarwin;
+
+  buildInputs = [
+    SDL2
+    boost
+    collada-dom
+    ffmpeg
+    libXt
+    (if isAarch64Linux then lua else luajit)
+    lz4
+    mygui
+    openal
+    recastnavigation
+    unshield
+    yaml-cpp
+  ]
+  ++ (with qt6Packages; [
+    qttools
+  ])
+  ++ (with finalAttrs; [
+    bullet'
+    osg'
+  ]);
+
+  cmakeFlags = [
+    (lib.cmakeFeature "OpenGL_GL_PREFERENCE" GLPreference)
+    (lib.cmakeBool "USE_LUAJIT" (!isAarch64Linux))
+    (lib.cmakeBool "OPENMW_USE_SYSTEM_RECASTNAVIGATION" true)
+    (lib.cmakeBool "OPENMW_OSX_DEPLOYMENT" isDarwin)
+  ];
+
+  meta = {
+    description = "Unofficial open source engine reimplementation of the game Morrowind";
+    changelog = "https://gitlab.com/OpenMW/openmw/-/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    homepage = "https://openmw.org";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      marius851000
+      sigmasquadron
+    ];
+    platforms = with lib.platforms; linux ++ darwin ++ windows;
+    # Nixpkgs' NT infrastructure is currently incapable of building this.
+    badPlatforms = lib.platforms.windows;
+  };
+})
diff --git a/pkgs/games/openmw/default.nix b/pkgs/games/openmw/default.nix
deleted file mode 100644
index 89f27270844d..000000000000
--- a/pkgs/games/openmw/default.nix
+++ /dev/null
@@ -1,130 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  fetchpatch,
-
-  SDL2,
-  boost,
-  bullet,
-  cmake,
-  ffmpeg,
-  libXt,
-  luajit,
-  lz4,
-  mygui,
-  openal,
-  openscenegraph,
-  pkg-config,
-  qttools,
-  recastnavigation,
-  unshield,
-  wrapQtAppsHook,
-  yaml-cpp,
-}:
-
-let
-  GL = "GLVND"; # or "LEGACY";
-
-  osg' = (openscenegraph.override { colladaSupport = true; }).overrideDerivation (old: {
-    patches = [
-      (fetchpatch {
-        # Darwin: Without this patch, OSG won't build osgdb_png.so, which is required by OpenMW.
-        name = "darwin-osg-plugins-fix.patch";
-        url = "https://gitlab.com/OpenMW/openmw-dep/-/raw/1305497c009dc0e7a6a70fe14f0a2f92b96cbcb4/macos/osg.patch";
-        sha256 = "sha256-G8Y+fnR6FRGxECWrei/Ixch3A3PkRfH6b5q9iawsSCY=";
-      })
-    ];
-    cmakeFlags =
-      (old.cmakeFlags or [ ])
-      ++ [
-        "-Wno-dev"
-        "-DOpenGL_GL_PREFERENCE=${GL}"
-        "-DBUILD_OSG_PLUGINS_BY_DEFAULT=0"
-        "-DBUILD_OSG_DEPRECATED_SERIALIZERS=0"
-      ]
-      ++ (map (e: "-DBUILD_OSG_PLUGIN_${e}=1") [
-        "BMP"
-        "DAE"
-        "DDS"
-        "FREETYPE"
-        "JPEG"
-        "OSG"
-        "PNG"
-        "TGA"
-      ]);
-  });
-
-  bullet' = bullet.overrideDerivation (old: {
-    cmakeFlags = (old.cmakeFlags or [ ]) ++ [
-      "-Wno-dev"
-      "-DOpenGL_GL_PREFERENCE=${GL}"
-      "-DUSE_DOUBLE_PRECISION=ON"
-      "-DBULLET2_MULTITHREADING=ON"
-    ];
-  });
-
-in
-stdenv.mkDerivation rec {
-  pname = "openmw";
-  version = "0.49.0";
-
-  src = fetchFromGitLab {
-    owner = "OpenMW";
-    repo = "openmw";
-    rev = "${pname}-${version}";
-    hash = "sha256-Eyjn3jPpo0d7XENg0Ea/3MN60lZBSUAMkz1UtTiIP80=";
-  };
-
-  postPatch = ''
-    sed '1i#include <memory>' -i components/myguiplatform/myguidatamanager.cpp # gcc12
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # Don't fix Darwin app bundle
-    sed -i '/fixup_bundle/d' CMakeLists.txt
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  # If not set, OSG plugin .so files become shell scripts on Darwin.
-  dontWrapQtApps = stdenv.hostPlatform.isDarwin;
-
-  buildInputs = [
-    SDL2
-    boost
-    bullet'
-    ffmpeg
-    libXt
-    luajit
-    lz4
-    mygui
-    openal
-    osg'
-    qttools
-    recastnavigation
-    unshield
-    yaml-cpp
-  ];
-
-  cmakeFlags = [
-    "-DOpenGL_GL_PREFERENCE=${GL}"
-    "-DOPENMW_USE_SYSTEM_RECASTNAVIGATION=1"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "-DOPENMW_OSX_DEPLOYMENT=ON"
-  ];
-
-  meta = with lib; {
-    description = "Unofficial open source engine reimplementation of the game Morrowind";
-    homepage = "https://openmw.org";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [
-      marius851000
-    ];
-    platforms = platforms.linux ++ platforms.darwin;
-  };
-}
diff --git a/pkgs/games/openmw/tes3mp-gcc14-fix.patch b/pkgs/games/openmw/tes3mp-gcc14-fix.patch
deleted file mode 100644
index 1c8d8994a598..000000000000
--- a/pkgs/games/openmw/tes3mp-gcc14-fix.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-diff --git a/apps/openmw/mwstate/charactermanager.hpp b/apps/openmw/mwstate/charactermanager.hpp
-index 2daf734..b77d2a8 100644
---- a/apps/openmw/mwstate/charactermanager.hpp
-+++ b/apps/openmw/mwstate/charactermanager.hpp
-@@ -1,6 +1,8 @@
- #ifndef GAME_STATE_CHARACTERMANAGER_H
- #define GAME_STATE_CHARACTERMANAGER_H
- 
-+#include <list>
-+
- #include <boost/filesystem/path.hpp>
- 
- #include "character.hpp"
-diff --git a/components/vfs/filesystemarchive.cpp b/components/vfs/filesystemarchive.cpp
-index 6eef4b9..608323e 100644
---- a/components/vfs/filesystemarchive.cpp
-+++ b/components/vfs/filesystemarchive.cpp
-@@ -1,5 +1,7 @@
- #include "filesystemarchive.hpp"
- 
-+#include <algorithm>
-+
- #include <boost/filesystem.hpp>
- 
- #include <components/debug/debuglog.hpp>
diff --git a/pkgs/games/openmw/tes3mp.nix b/pkgs/games/openmw/tes3mp.nix
deleted file mode 100644
index 60dbf2d23a82..000000000000
--- a/pkgs/games/openmw/tes3mp.nix
+++ /dev/null
@@ -1,179 +0,0 @@
-{
-  lib,
-  stdenv,
-  cmake,
-  openmw,
-  fetchFromGitHub,
-  fetchpatch,
-  luajit,
-  makeWrapper,
-  symlinkJoin,
-}:
-
-# revisions are taken from https://github.com/GrimKriegor/TES3MP-deploy
-
-let
-  # raknet could also be split into dev and lib outputs
-  raknet = stdenv.mkDerivation {
-    pname = "raknet";
-    version = "unstable-2020-01-19";
-
-    src = fetchFromGitHub {
-      owner = "TES3MP";
-      repo = "CrabNet";
-      # usually fixed:
-      # https://github.com/GrimKriegor/TES3MP-deploy/blob/d2a4a5d3acb64b16d9b8ca85906780aeea8d311b/tes3mp-deploy.sh#L589
-      rev = "19e66190e83f53bcdcbcd6513238ed2e54878a21";
-      sha256 = "WIaJkSQnoOm9T7GoAwmWl7fNg79coIo/ILUsWcbH+lA=";
-    };
-
-    patches = [
-      # gcc-13 build fix:
-      #   https://github.com/TES3MP/CrabNet/pull/18
-      (fetchpatch {
-        name = "gcc-13.patch";
-        url = "https://github.com/TES3MP/CrabNet/commit/3ec9a338a7cefd5cc751c9d29095cafa4c73be20.patch";
-        hash = "sha256-zE87icjX9GSnApgKQXj0K4IjlrReV/upFLjVgNYkNfM=";
-      })
-    ];
-
-    cmakeFlags = [
-      "-DCRABNET_ENABLE_DLL=OFF"
-    ];
-
-    nativeBuildInputs = [ cmake ];
-
-    installPhase = ''
-      install -Dm555 lib/libRakNetLibStatic.a $out/lib/libRakNetLibStatic.a
-    '';
-  };
-
-  coreScripts = stdenv.mkDerivation {
-    pname = "corescripts";
-    version = "0.8.1";
-
-    src = fetchFromGitHub {
-      owner = "TES3MP";
-      repo = "CoreScripts";
-      # usually latest in stable branch (e.g. 0.7.1)
-      rev = "6ae0a2a5d16171de3764817a7f8b1067ecde3def";
-      sha256 = "8j/Sr9IRMNFPEVfFzdb42PckHS3KW7FH7x7rRxIh5gY=";
-    };
-
-    buildCommand = ''
-      dir=$out/share/openmw-tes3mp
-      mkdir -p $dir
-      cp -r $src $dir/CoreScripts
-    '';
-  };
-
-  # build an unwrapped version so we don't have to rebuild it all over again in
-  # case the scripts or wrapper scripts change.
-  unwrapped = openmw.overrideAttrs (oldAttrs: rec {
-    pname = "openmw-tes3mp-unwrapped";
-    version = "0.8.1";
-
-    src = fetchFromGitHub {
-      owner = "TES3MP";
-      repo = "TES3MP";
-      # usually latest in stable branch (e.g. 0.7.1)
-      rev = "68954091c54d0596037c4fb54d2812313b7582a1";
-      sha256 = "8/bV4sw7Q8l8bDTHGQ0t4owf6J6h9q468JFx4KegY5o=";
-    };
-
-    nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ makeWrapper ];
-
-    buildInputs = oldAttrs.buildInputs ++ [ luajit ];
-
-    cmakeFlags = oldAttrs.cmakeFlags ++ [
-      "-DBUILD_OPENCS=OFF"
-      "-DRakNet_INCLUDES=${raknet.src}/include"
-      "-DRakNet_LIBRARY_RELEASE=${raknet}/lib/libRakNetLibStatic.a"
-      "-DRakNet_LIBRARY_DEBUG=${raknet}/lib/libRakNetLibStatic.a"
-    ];
-
-    prePatch = ''
-      substituteInPlace components/process/processinvoker.cpp \
-        --replace "\"./\"" "\"$out/bin/\""
-    '';
-
-    patches = [
-      # glibc-2.34 support
-      (fetchpatch {
-        url = "https://gitlab.com/OpenMW/openmw/-/commit/98a7d90ee258ceef9c70b0b2955d0458ec46f048.patch";
-        hash = "sha256-RhbIGeE6GyqnipisiMTwWjcFnIiR055hUPL8IkjPgZw=";
-      })
-
-      # gcc-13 build fix:
-      #   https://github.com/TES3MP/TES3MP/pull/674
-      (fetchpatch {
-        name = "gcc-13.patch";
-        url = "https://github.com/TES3MP/TES3MP/commit/7921f71a79e96f817a2009100e5105a7948b3fe2.patch";
-        hash = "sha256-mpxuOSPA2xixgBeYXsxutEUI7VJL5PxAeZgaNU7YkJQ=";
-      })
-
-      # https://github.com/TES3MP/openmw-tes3mp/issues/552
-      ./tes3mp.patch
-
-      # https://github.com/TES3MP/TES3MP/pull/691
-      ./tes3mp-gcc14-fix.patch
-    ];
-
-    env.NIX_CFLAGS_COMPILE = "-fpermissive";
-
-    preConfigure = ''
-      substituteInPlace files/version.in \
-        --subst-var-by OPENMW_VERSION_COMMITHASH ${src.rev}
-    '';
-
-    # move everything that we wrap out of the way
-    postInstall = ''
-      mkdir -p $out/libexec
-      mv $out/bin/tes3mp-* $out/libexec
-    '';
-
-    meta = with lib; {
-      description = "Multiplayer for TES3:Morrowind based on OpenMW";
-      homepage = "https://tes3mp.com/";
-      license = licenses.gpl3Only;
-      maintainers = with maintainers; [ peterhoeg ];
-      platforms = [
-        "x86_64-linux"
-        "i686-linux"
-      ];
-    };
-  });
-
-  tes3mp-server-run = ''
-    config="''${XDG_CONFIG_HOME:-''$HOME/.config}"/openmw
-    data="''${XDG_DATA_HOME:-''$HOME/.local/share}"/openmw
-    if [[ ! -f "$config"/tes3mp-server.cfg && ! -d "$data"/server ]]; then
-      mkdir -p "$config"
-      echo [Plugins] > "$config"/tes3mp-server.cfg
-      echo "home = $data/server" >> "$config"/tes3mp-server.cfg
-      mkdir -p "$data"
-      cp -r ${coreScripts}/share/openmw-tes3mp/CoreScripts "$data"/server
-      chmod -R u+w "$data"/server
-    fi
-  '';
-
-in
-symlinkJoin {
-  name = "openmw-tes3mp-${unwrapped.version}";
-  inherit (unwrapped) version meta;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  paths = [ unwrapped ];
-
-  postBuild = ''
-    mkdir -p $out/bin
-
-    makeWrapper ${unwrapped}/libexec/tes3mp-browser $out/bin/tes3mp-browser \
-      --chdir "$out/bin"
-
-    makeWrapper ${unwrapped}/libexec/tes3mp-server $out/bin/tes3mp-server \
-      --run '${tes3mp-server-run}' \
-      --chdir "$out/bin"
-  '';
-}
diff --git a/pkgs/games/openmw/tes3mp.patch b/pkgs/games/openmw/tes3mp.patch
deleted file mode 100644
index c2a78f9db9b0..000000000000
--- a/pkgs/games/openmw/tes3mp.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/apps/openmw-mp/Script/Types.hpp b/apps/openmw-mp/Script/Types.hpp
-index be365cfb8..204dcdc7b 100644
---- a/apps/openmw-mp/Script/Types.hpp
-+++ b/apps/openmw-mp/Script/Types.hpp
-@@ -105,7 +105,7 @@ struct ScriptFunctionPointer : public ScriptIdentity
-     void *addr;
- #if (!defined(__clang__) && defined(__GNUC__))
-     template<typename R, typename... Types>
--    constexpr ScriptFunctionPointer(Function<R, Types...> addr) : ScriptIdentity(addr), addr((void*)(addr)) {}
-+    constexpr ScriptFunctionPointer(Function<R, Types...> addr) : ScriptIdentity(addr), addr(addr) {}
- #else
-     template<typename R, typename... Types>
-     constexpr ScriptFunctionPointer(Function<R, Types...> addr) : ScriptIdentity(addr), addr(addr) {}
diff --git a/pkgs/games/tes3mp/default.nix b/pkgs/games/tes3mp/default.nix
new file mode 100644
index 000000000000..60dbf2d23a82
--- /dev/null
+++ b/pkgs/games/tes3mp/default.nix
@@ -0,0 +1,179 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  openmw,
+  fetchFromGitHub,
+  fetchpatch,
+  luajit,
+  makeWrapper,
+  symlinkJoin,
+}:
+
+# revisions are taken from https://github.com/GrimKriegor/TES3MP-deploy
+
+let
+  # raknet could also be split into dev and lib outputs
+  raknet = stdenv.mkDerivation {
+    pname = "raknet";
+    version = "unstable-2020-01-19";
+
+    src = fetchFromGitHub {
+      owner = "TES3MP";
+      repo = "CrabNet";
+      # usually fixed:
+      # https://github.com/GrimKriegor/TES3MP-deploy/blob/d2a4a5d3acb64b16d9b8ca85906780aeea8d311b/tes3mp-deploy.sh#L589
+      rev = "19e66190e83f53bcdcbcd6513238ed2e54878a21";
+      sha256 = "WIaJkSQnoOm9T7GoAwmWl7fNg79coIo/ILUsWcbH+lA=";
+    };
+
+    patches = [
+      # gcc-13 build fix:
+      #   https://github.com/TES3MP/CrabNet/pull/18
+      (fetchpatch {
+        name = "gcc-13.patch";
+        url = "https://github.com/TES3MP/CrabNet/commit/3ec9a338a7cefd5cc751c9d29095cafa4c73be20.patch";
+        hash = "sha256-zE87icjX9GSnApgKQXj0K4IjlrReV/upFLjVgNYkNfM=";
+      })
+    ];
+
+    cmakeFlags = [
+      "-DCRABNET_ENABLE_DLL=OFF"
+    ];
+
+    nativeBuildInputs = [ cmake ];
+
+    installPhase = ''
+      install -Dm555 lib/libRakNetLibStatic.a $out/lib/libRakNetLibStatic.a
+    '';
+  };
+
+  coreScripts = stdenv.mkDerivation {
+    pname = "corescripts";
+    version = "0.8.1";
+
+    src = fetchFromGitHub {
+      owner = "TES3MP";
+      repo = "CoreScripts";
+      # usually latest in stable branch (e.g. 0.7.1)
+      rev = "6ae0a2a5d16171de3764817a7f8b1067ecde3def";
+      sha256 = "8j/Sr9IRMNFPEVfFzdb42PckHS3KW7FH7x7rRxIh5gY=";
+    };
+
+    buildCommand = ''
+      dir=$out/share/openmw-tes3mp
+      mkdir -p $dir
+      cp -r $src $dir/CoreScripts
+    '';
+  };
+
+  # build an unwrapped version so we don't have to rebuild it all over again in
+  # case the scripts or wrapper scripts change.
+  unwrapped = openmw.overrideAttrs (oldAttrs: rec {
+    pname = "openmw-tes3mp-unwrapped";
+    version = "0.8.1";
+
+    src = fetchFromGitHub {
+      owner = "TES3MP";
+      repo = "TES3MP";
+      # usually latest in stable branch (e.g. 0.7.1)
+      rev = "68954091c54d0596037c4fb54d2812313b7582a1";
+      sha256 = "8/bV4sw7Q8l8bDTHGQ0t4owf6J6h9q468JFx4KegY5o=";
+    };
+
+    nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ makeWrapper ];
+
+    buildInputs = oldAttrs.buildInputs ++ [ luajit ];
+
+    cmakeFlags = oldAttrs.cmakeFlags ++ [
+      "-DBUILD_OPENCS=OFF"
+      "-DRakNet_INCLUDES=${raknet.src}/include"
+      "-DRakNet_LIBRARY_RELEASE=${raknet}/lib/libRakNetLibStatic.a"
+      "-DRakNet_LIBRARY_DEBUG=${raknet}/lib/libRakNetLibStatic.a"
+    ];
+
+    prePatch = ''
+      substituteInPlace components/process/processinvoker.cpp \
+        --replace "\"./\"" "\"$out/bin/\""
+    '';
+
+    patches = [
+      # glibc-2.34 support
+      (fetchpatch {
+        url = "https://gitlab.com/OpenMW/openmw/-/commit/98a7d90ee258ceef9c70b0b2955d0458ec46f048.patch";
+        hash = "sha256-RhbIGeE6GyqnipisiMTwWjcFnIiR055hUPL8IkjPgZw=";
+      })
+
+      # gcc-13 build fix:
+      #   https://github.com/TES3MP/TES3MP/pull/674
+      (fetchpatch {
+        name = "gcc-13.patch";
+        url = "https://github.com/TES3MP/TES3MP/commit/7921f71a79e96f817a2009100e5105a7948b3fe2.patch";
+        hash = "sha256-mpxuOSPA2xixgBeYXsxutEUI7VJL5PxAeZgaNU7YkJQ=";
+      })
+
+      # https://github.com/TES3MP/openmw-tes3mp/issues/552
+      ./tes3mp.patch
+
+      # https://github.com/TES3MP/TES3MP/pull/691
+      ./tes3mp-gcc14-fix.patch
+    ];
+
+    env.NIX_CFLAGS_COMPILE = "-fpermissive";
+
+    preConfigure = ''
+      substituteInPlace files/version.in \
+        --subst-var-by OPENMW_VERSION_COMMITHASH ${src.rev}
+    '';
+
+    # move everything that we wrap out of the way
+    postInstall = ''
+      mkdir -p $out/libexec
+      mv $out/bin/tes3mp-* $out/libexec
+    '';
+
+    meta = with lib; {
+      description = "Multiplayer for TES3:Morrowind based on OpenMW";
+      homepage = "https://tes3mp.com/";
+      license = licenses.gpl3Only;
+      maintainers = with maintainers; [ peterhoeg ];
+      platforms = [
+        "x86_64-linux"
+        "i686-linux"
+      ];
+    };
+  });
+
+  tes3mp-server-run = ''
+    config="''${XDG_CONFIG_HOME:-''$HOME/.config}"/openmw
+    data="''${XDG_DATA_HOME:-''$HOME/.local/share}"/openmw
+    if [[ ! -f "$config"/tes3mp-server.cfg && ! -d "$data"/server ]]; then
+      mkdir -p "$config"
+      echo [Plugins] > "$config"/tes3mp-server.cfg
+      echo "home = $data/server" >> "$config"/tes3mp-server.cfg
+      mkdir -p "$data"
+      cp -r ${coreScripts}/share/openmw-tes3mp/CoreScripts "$data"/server
+      chmod -R u+w "$data"/server
+    fi
+  '';
+
+in
+symlinkJoin {
+  name = "openmw-tes3mp-${unwrapped.version}";
+  inherit (unwrapped) version meta;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  paths = [ unwrapped ];
+
+  postBuild = ''
+    mkdir -p $out/bin
+
+    makeWrapper ${unwrapped}/libexec/tes3mp-browser $out/bin/tes3mp-browser \
+      --chdir "$out/bin"
+
+    makeWrapper ${unwrapped}/libexec/tes3mp-server $out/bin/tes3mp-server \
+      --run '${tes3mp-server-run}' \
+      --chdir "$out/bin"
+  '';
+}
diff --git a/pkgs/games/tes3mp/tes3mp-gcc14-fix.patch b/pkgs/games/tes3mp/tes3mp-gcc14-fix.patch
new file mode 100644
index 000000000000..1c8d8994a598
--- /dev/null
+++ b/pkgs/games/tes3mp/tes3mp-gcc14-fix.patch
@@ -0,0 +1,25 @@
+diff --git a/apps/openmw/mwstate/charactermanager.hpp b/apps/openmw/mwstate/charactermanager.hpp
+index 2daf734..b77d2a8 100644
+--- a/apps/openmw/mwstate/charactermanager.hpp
++++ b/apps/openmw/mwstate/charactermanager.hpp
+@@ -1,6 +1,8 @@
+ #ifndef GAME_STATE_CHARACTERMANAGER_H
+ #define GAME_STATE_CHARACTERMANAGER_H
+ 
++#include <list>
++
+ #include <boost/filesystem/path.hpp>
+ 
+ #include "character.hpp"
+diff --git a/components/vfs/filesystemarchive.cpp b/components/vfs/filesystemarchive.cpp
+index 6eef4b9..608323e 100644
+--- a/components/vfs/filesystemarchive.cpp
++++ b/components/vfs/filesystemarchive.cpp
+@@ -1,5 +1,7 @@
+ #include "filesystemarchive.hpp"
+ 
++#include <algorithm>
++
+ #include <boost/filesystem.hpp>
+ 
+ #include <components/debug/debuglog.hpp>
diff --git a/pkgs/games/tes3mp/tes3mp.patch b/pkgs/games/tes3mp/tes3mp.patch
new file mode 100644
index 000000000000..c2a78f9db9b0
--- /dev/null
+++ b/pkgs/games/tes3mp/tes3mp.patch
@@ -0,0 +1,13 @@
+diff --git a/apps/openmw-mp/Script/Types.hpp b/apps/openmw-mp/Script/Types.hpp
+index be365cfb8..204dcdc7b 100644
+--- a/apps/openmw-mp/Script/Types.hpp
++++ b/apps/openmw-mp/Script/Types.hpp
+@@ -105,7 +105,7 @@ struct ScriptFunctionPointer : public ScriptIdentity
+     void *addr;
+ #if (!defined(__clang__) && defined(__GNUC__))
+     template<typename R, typename... Types>
+-    constexpr ScriptFunctionPointer(Function<R, Types...> addr) : ScriptIdentity(addr), addr((void*)(addr)) {}
++    constexpr ScriptFunctionPointer(Function<R, Types...> addr) : ScriptIdentity(addr), addr(addr) {}
+ #else
+     template<typename R, typename... Types>
+     constexpr ScriptFunctionPointer(Function<R, Types...> addr) : ScriptIdentity(addr), addr(addr) {}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8570a74fa8e6..31fe56458bde 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14124,9 +14124,7 @@ with pkgs;
 
   openloco = pkgsi686Linux.callPackage ../games/openloco { };
 
-  openmw = libsForQt5.callPackage ../games/openmw { };
-
-  openmw-tes3mp = libsForQt5.callPackage ../games/openmw/tes3mp.nix { };
+  openmw-tes3mp = libsForQt5.callPackage ../games/tes3mp { };
 
   openraPackages_2019 = import ../games/openra_2019 {
     inherit lib;
