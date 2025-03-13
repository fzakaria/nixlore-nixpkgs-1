From: "TheWanderingCrow" <contact@wanderingcrow.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] perform formatting
Date: Thu, 13 Mar 2025 21:17:08 +0000
Message-ID: <389652.patch.ae38fb8fac2c@nixpkgs.nixlore.dev>
In-Reply-To: <389652@nixpkgs.nixlore.dev>
References: <389652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389652/commits/ae38fb8fac2cc9f722b72050c10431d7cbcdaddb
X-GitHub-Login: TheWanderingCrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/mudlet/default.nix | 308 +++++++++++++++++-----------------
 1 file changed, 157 insertions(+), 151 deletions(-)

diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
index 2a51a48721d9..3ce4c135e1cf 100644
--- a/pkgs/games/mudlet/default.nix
+++ b/pkgs/games/mudlet/default.nix
@@ -1,152 +1,158 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, fetchpatch
-, cmake
-, git
-, pkg-config
-, qttools
-, which
-, wrapQtAppsHook
-, boost
-, hunspell
-, libGLU
-, libsForQt5
-, libsecret
-, libzip
-, lua
-, pcre
-, pugixml
-, qtbase
-, qtmultimedia
-, discord-rpc
-, yajl
-, AppKit
-}:
-
-let
-  overrideLua =
-    let
-      packageOverrides = self: super: {
-        # luasql-sqlite3 master branch broke compatibility with lua 5.1. Pin to
-        # an earlier commit.
-        # https://github.com/lunarmodules/luasql/issues/147
-        luasql-sqlite3 = super.luaLib.overrideLuarocks super.luasql-sqlite3
-          (drv: {
-            version = "2.6.0-1-custom";
-            src = fetchFromGitHub {
-              owner = "lunarmodules";
-              repo = "luasql";
-              rev = "8c58fd6ee32faf750daf6e99af015a31402578d1";
-              hash = "sha256-XlTB5O81yWCrx56m0cXQp7EFzeOyfNeqGbuiYqMrTUk=";
-            };
-          });
-      };
-    in
-    lua.override { inherit packageOverrides; };
-
-  luaEnv = overrideLua.withPackages (ps: with ps; [
-    luazip
-    luafilesystem
-    lrexlib-pcre
-    luasql-sqlite3
-    lua-yajl
-    luautf8
-  ]);
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  git,
+  pkg-config,
+  qttools,
+  which,
+  wrapQtAppsHook,
+  boost,
+  hunspell,
+  libGLU,
+  libsForQt5,
+  libsecret,
+  libzip,
+  lua,
+  pcre,
+  pugixml,
+  qtbase,
+  qtmultimedia,
+  discord-rpc,
+  yajl,
+  AppKit,
+}: let
+  overrideLua = let
+    packageOverrides = self: super: {
+      # luasql-sqlite3 master branch broke compatibility with lua 5.1. Pin to
+      # an earlier commit.
+      # https://github.com/lunarmodules/luasql/issues/147
+      luasql-sqlite3 =
+        super.luaLib.overrideLuarocks super.luasql-sqlite3
+        (drv: {
+          version = "2.6.0-1-custom";
+          src = fetchFromGitHub {
+            owner = "lunarmodules";
+            repo = "luasql";
+            rev = "8c58fd6ee32faf750daf6e99af015a31402578d1";
+            hash = "sha256-XlTB5O81yWCrx56m0cXQp7EFzeOyfNeqGbuiYqMrTUk=";
+          };
+        });
+    };
+  in
+    lua.override {inherit packageOverrides;};
+
+  luaEnv = overrideLua.withPackages (ps:
+    with ps; [
+      luazip
+      luafilesystem
+      lrexlib-pcre
+      luasql-sqlite3
+      lua-yajl
+      luautf8
+    ]);
 in
-stdenv.mkDerivation rec {
-  pname = "mudlet";
-  version = "4.19.1";
-
-  src = fetchFromGitHub {
-    owner = "Mudlet";
-    repo = "Mudlet";
-    rev = "Mudlet-${version}";
-    fetchSubmodules = true;
-    hash = "sha256-I4RRIfHw9kZwxMlc9pvdtwPpq9EvNJU69WpGgZ+0uiw=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    git
-    luaEnv
-    pkg-config
-    qttools
-    which
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    boost
-    hunspell
-    libGLU
-    libsForQt5.qtkeychain
-    libsecret
-    libzip
-    luaEnv
-    pcre
-    pugixml
-    qtbase
-    qtmultimedia
-    yajl
-    discord-rpc
-  ] ++ lib.optional stdenv.hostPlatform.isDarwin [
-    AppKit
-  ];
-
-  cmakeFlags = [
-    # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
-    "-DCMAKE_SKIP_BUILD_RPATH=ON"
-  ];
-
-  WITH_FONTS = "NO";
-  WITH_UPDATER = "NO";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -pv $out/lib
-    cp 3rdparty/edbee-lib/edbee-lib/qslog/lib/libQsLog${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib
-    mkdir -pv $out/share/mudlet
-    cp -r ../src/mudlet-lua/lua $out/share/mudlet/
-
-    mkdir -pv $out/share/pixmaps
-    cp -r ../mudlet.png $out/share/pixmaps/
-
-    cp -r ../translations $out/share/
-
-  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/Applications
-    cp -r src/mudlet.app/ $out/Applications/mudlet.app
-    mv $out/Applications/mudlet.app/Contents/MacOS/mudlet $out/Applications/mudlet.app/Contents/MacOS/mudlet-unwrapped
-    makeQtWrapper $out/Applications/Mudlet.app/Contents/MacOS/mudlet-unwrapped $out/Applications/Mudlet.app/Contents/MacOS/mudlet \
-      --set LUA_CPATH "${luaEnv}/lib/lua/${lua.luaversion}/?.so" \
-      --prefix LUA_PATH : "$NIX_LUA_PATH" \
-      --prefix DYLD_LIBRARY_PATH : "${lib.makeLibraryPath [ libsForQt5.qtkeychain discord-rpc ]}:$out/lib" \
-      --chdir "$out";
-
-  '' + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    mkdir -pv $out/bin
-    cp src/mudlet $out/bin/mudlet-unwrapped
-    makeQtWrapper $out/bin/mudlet-unwrapped $out/bin/mudlet \
-      --set LUA_CPATH "${luaEnv}/lib/lua/${lua.luaversion}/?.so" \
-      --prefix LUA_PATH : "$NIX_LUA_PATH" \
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libsForQt5.qtkeychain discord-rpc ]}" \
-      --chdir "$out";
-
-    mkdir -pv $out/share/applications
-    cp ../mudlet.desktop $out/share/applications/
-
-  '' + ''
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Crossplatform mud client";
-    homepage = "https://www.mudlet.org/";
-    maintainers = with maintainers; [ wyvie pstn cpu felixalbrigtsen ];
-    platforms = platforms.linux ++ platforms.darwin;
-    license = licenses.gpl2Plus;
-    mainProgram = "mudlet";
-  };
-}
+  stdenv.mkDerivation rec {
+    pname = "mudlet";
+    version = "4.19.1";
+
+    src = fetchFromGitHub {
+      owner = "Mudlet";
+      repo = "Mudlet";
+      rev = "Mudlet-${version}";
+      fetchSubmodules = true;
+      hash = "sha256-I4RRIfHw9kZwxMlc9pvdtwPpq9EvNJU69WpGgZ+0uiw=";
+    };
+
+    nativeBuildInputs = [
+      cmake
+      git
+      luaEnv
+      pkg-config
+      qttools
+      which
+      wrapQtAppsHook
+    ];
+
+    buildInputs =
+      [
+        boost
+        hunspell
+        libGLU
+        libsForQt5.qtkeychain
+        libsecret
+        libzip
+        luaEnv
+        pcre
+        pugixml
+        qtbase
+        qtmultimedia
+        yajl
+        discord-rpc
+      ]
+      ++ lib.optional stdenv.hostPlatform.isDarwin [
+        AppKit
+      ];
+
+    cmakeFlags = [
+      # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
+      "-DCMAKE_SKIP_BUILD_RPATH=ON"
+    ];
+
+    WITH_FONTS = "NO";
+    WITH_UPDATER = "NO";
+
+    installPhase =
+      ''
+        runHook preInstall
+
+        mkdir -pv $out/lib
+        cp 3rdparty/edbee-lib/edbee-lib/qslog/lib/libQsLog${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib
+        mkdir -pv $out/share/mudlet
+        cp -r ../src/mudlet-lua/lua $out/share/mudlet/
+
+        mkdir -pv $out/share/pixmaps
+        cp -r ../mudlet.png $out/share/pixmaps/
+
+        cp -r ../translations $out/share/
+
+      ''
+      + lib.optionalString stdenv.hostPlatform.isDarwin ''
+        mkdir -p $out/Applications
+        cp -r src/mudlet.app/ $out/Applications/mudlet.app
+        mv $out/Applications/mudlet.app/Contents/MacOS/mudlet $out/Applications/mudlet.app/Contents/MacOS/mudlet-unwrapped
+        makeQtWrapper $out/Applications/Mudlet.app/Contents/MacOS/mudlet-unwrapped $out/Applications/Mudlet.app/Contents/MacOS/mudlet \
+          --set LUA_CPATH "${luaEnv}/lib/lua/${lua.luaversion}/?.so" \
+          --prefix LUA_PATH : "$NIX_LUA_PATH" \
+          --prefix DYLD_LIBRARY_PATH : "${lib.makeLibraryPath [libsForQt5.qtkeychain discord-rpc]}:$out/lib" \
+          --chdir "$out";
+
+      ''
+      + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+        mkdir -pv $out/bin
+        cp src/mudlet $out/bin/mudlet-unwrapped
+        makeQtWrapper $out/bin/mudlet-unwrapped $out/bin/mudlet \
+          --set LUA_CPATH "${luaEnv}/lib/lua/${lua.luaversion}/?.so" \
+          --prefix LUA_PATH : "$NIX_LUA_PATH" \
+          --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [libsForQt5.qtkeychain discord-rpc]}" \
+          --chdir "$out";
+
+        mkdir -pv $out/share/applications
+        cp ../mudlet.desktop $out/share/applications/
+
+      ''
+      + ''
+        runHook postInstall
+      '';
+
+    meta = with lib; {
+      description = "Crossplatform mud client";
+      homepage = "https://www.mudlet.org/";
+      maintainers = with maintainers; [wyvie pstn cpu felixalbrigtsen];
+      platforms = platforms.linux ++ platforms.darwin;
+      license = licenses.gpl2Plus;
+      mainProgram = "mudlet";
+    };
+  }
