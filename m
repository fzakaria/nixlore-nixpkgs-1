From: "TheWanderingCrow" <contact@wanderingcrow.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] run treefmt
Date: Thu, 13 Mar 2025 21:17:13 +0000
Message-ID: <389652.patch.3cd4f72dc8c3@nixpkgs.nixlore.dev>
In-Reply-To: <389652@nixpkgs.nixlore.dev>
References: <389652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389652/commits/3cd4f72dc8c32607e501f8e75d46a6e6e67fb3de
X-GitHub-Login: TheWanderingCrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/mudlet/default.nix | 305 +++++++++++++++++-----------------
 1 file changed, 152 insertions(+), 153 deletions(-)

diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
index 8a1c187005f5..6dfd690b7352 100644
--- a/pkgs/games/mudlet/default.nix
+++ b/pkgs/games/mudlet/default.nix
@@ -23,161 +23,160 @@
   discord-rpc,
   yajl,
   withDiscordRpc ? false,
-}: let
-  overrideLua = let
-    packageOverrides = self: super: {
-      # luasql-sqlite3 master branch broke compatibility with lua 5.1. Pin to
-      # an earlier commit.
-      # https://github.com/lunarmodules/luasql/issues/147
-      luasql-sqlite3 = super.luaLib.overrideLuarocks super.luasql-sqlite3 (drv: {
-        version = "2.6.0-1-custom";
-        src = fetchFromGitHub {
-          owner = "lunarmodules";
-          repo = "luasql";
-          rev = "8c58fd6ee32faf750daf6e99af015a31402578d1";
-          hash = "sha256-XlTB5O81yWCrx56m0cXQp7EFzeOyfNeqGbuiYqMrTUk=";
-        };
-      });
-    };
-  in
-    lua.override {inherit packageOverrides;};
+}:
+let
+  overrideLua =
+    let
+      packageOverrides = self: super: {
+        # luasql-sqlite3 master branch broke compatibility with lua 5.1. Pin to
+        # an earlier commit.
+        # https://github.com/lunarmodules/luasql/issues/147
+        luasql-sqlite3 = super.luaLib.overrideLuarocks super.luasql-sqlite3 (drv: {
+          version = "2.6.0-1-custom";
+          src = fetchFromGitHub {
+            owner = "lunarmodules";
+            repo = "luasql";
+            rev = "8c58fd6ee32faf750daf6e99af015a31402578d1";
+            hash = "sha256-XlTB5O81yWCrx56m0cXQp7EFzeOyfNeqGbuiYqMrTUk=";
+          };
+        });
+      };
+    in
+    lua.override { inherit packageOverrides; };
 
   luaEnv = overrideLua.withPackages (
-    ps:
-      with ps; [
-        luazip
-        luafilesystem
-        lrexlib-pcre
-        luasql-sqlite3
-        lua-yajl
-        luautf8
-      ]
+    ps: with ps; [
+      luazip
+      luafilesystem
+      lrexlib-pcre
+      luasql-sqlite3
+      lua-yajl
+      luautf8
+    ]
   );
 in
-  stdenv.mkDerivation rec {
-    pname = "mudlet";
-    version = "4.17.2";
-
-    src = fetchFromGitHub {
-      owner = "Mudlet";
-      repo = "Mudlet";
-      rev = "Mudlet-${version}";
-      fetchSubmodules = true;
-      hash = "sha256-K75frptePKfHeGQNXaX4lKsLwO6Rs6AAka6hvP8MA+k=";
-    };
-
-    patches = [
-      (fetchpatch {
-        name = "darwin-AppKit.patch";
-        url = "https://github.com/Mudlet/Mudlet/commit/68cdd404f81a6d16c80068c45fe0f10802f08d9e.patch";
-        hash = "sha256-74FtcjOR/lu9ohtcoup0+gUfCQRznO48zMmb97INhdY=";
-      })
+stdenv.mkDerivation rec {
+  pname = "mudlet";
+  version = "4.17.2";
+
+  src = fetchFromGitHub {
+    owner = "Mudlet";
+    repo = "Mudlet";
+    rev = "Mudlet-${version}";
+    fetchSubmodules = true;
+    hash = "sha256-K75frptePKfHeGQNXaX4lKsLwO6Rs6AAka6hvP8MA+k=";
+  };
+
+  patches = [
+    (fetchpatch {
+      name = "darwin-AppKit.patch";
+      url = "https://github.com/Mudlet/Mudlet/commit/68cdd404f81a6d16c80068c45fe0f10802f08d9e.patch";
+      hash = "sha256-74FtcjOR/lu9ohtcoup0+gUfCQRznO48zMmb97INhdY=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    git
+    luaEnv
+    pkg-config
+    qttools
+    which
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    boost
+    hunspell
+    libGLU
+    libsForQt5.qtkeychain
+    libsecret
+    libzip
+    luaEnv
+    pcre
+    pugixml
+    qtbase
+    qtmultimedia
+    yajl
+  ]
+  ++ lib.optional withDiscordRpc discord-rpc;
+
+  cmakeFlags = [
+    # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
+    "-DCMAKE_SKIP_BUILD_RPATH=ON"
+  ];
+
+  WITH_FONTS = "NO";
+  WITH_UPDATER = "NO";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -pv $out/lib
+    cp 3rdparty/edbee-lib/edbee-lib/qslog/lib/libQsLog${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib
+    mkdir -pv $out/share/mudlet
+    cp -r ../src/mudlet-lua/lua $out/share/mudlet/
+
+    mkdir -pv $out/share/pixmaps
+    cp -r ../mudlet.png $out/share/pixmaps/
+
+    cp -r ../translations $out/share/
+
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications
+    cp -r src/mudlet.app/ $out/Applications/mudlet.app
+    mv $out/Applications/mudlet.app/Contents/MacOS/mudlet $out/Applications/mudlet.app/Contents/MacOS/mudlet-unwrapped
+    makeQtWrapper $out/Applications/Mudlet.app/Contents/MacOS/mudlet-unwrapped $out/Applications/Mudlet.app/Contents/MacOS/mudlet \
+      --set LUA_CPATH "${luaEnv}/lib/lua/${lua.luaversion}/?.so" \
+      --prefix LUA_PATH : "$NIX_LUA_PATH" \
+      --prefix DYLD_LIBRARY_PATH : "${
+        lib.makeLibraryPath (
+          [
+            libsForQt5.qtkeychain
+          ]
+          ++ lib.optional withDiscordRpc discord-rpc
+        )
+      }:$out/lib" \
+      --chdir "$out";
+
+  ''
+  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+    mkdir -pv $out/bin
+    cp src/mudlet $out/bin/mudlet-unwrapped
+    makeQtWrapper $out/bin/mudlet-unwrapped $out/bin/mudlet \
+      --set LUA_CPATH "${luaEnv}/lib/lua/${lua.luaversion}/?.so" \
+      --prefix LUA_PATH : "$NIX_LUA_PATH" \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath (
+          [
+            libsForQt5.qtkeychain
+          ]
+          ++ lib.optional withDiscordRpc discord-rpc
+        )
+      }" \
+      --chdir "$out";
+
+    mkdir -pv $out/share/applications
+    cp ../mudlet.desktop $out/share/applications/
+
+  ''
+  + ''
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Crossplatform mud client";
+    homepage = "https://www.mudlet.org/";
+    maintainers = with maintainers; [
+      wyvie
+      pstn
+      cpu
+      felixalbrigtsen
+      TheWanderingCrow
     ];
-
-    nativeBuildInputs = [
-      cmake
-      git
-      luaEnv
-      pkg-config
-      qttools
-      which
-      wrapQtAppsHook
-    ];
-
-    buildInputs =
-      [
-        boost
-        hunspell
-        libGLU
-        libsForQt5.qtkeychain
-        libsecret
-        libzip
-        luaEnv
-        pcre
-        pugixml
-        qtbase
-        qtmultimedia
-        yajl
-      ]
-      ++ lib.optional withDiscordRpc discord-rpc;
-
-    cmakeFlags = [
-      # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
-      "-DCMAKE_SKIP_BUILD_RPATH=ON"
-    ];
-
-    WITH_FONTS = "NO";
-    WITH_UPDATER = "NO";
-
-    installPhase =
-      ''
-        runHook preInstall
-
-        mkdir -pv $out/lib
-        cp 3rdparty/edbee-lib/edbee-lib/qslog/lib/libQsLog${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib
-        mkdir -pv $out/share/mudlet
-        cp -r ../src/mudlet-lua/lua $out/share/mudlet/
-
-        mkdir -pv $out/share/pixmaps
-        cp -r ../mudlet.png $out/share/pixmaps/
-
-        cp -r ../translations $out/share/
-
-      ''
-      + lib.optionalString stdenv.hostPlatform.isDarwin ''
-        mkdir -p $out/Applications
-        cp -r src/mudlet.app/ $out/Applications/mudlet.app
-        mv $out/Applications/mudlet.app/Contents/MacOS/mudlet $out/Applications/mudlet.app/Contents/MacOS/mudlet-unwrapped
-        makeQtWrapper $out/Applications/Mudlet.app/Contents/MacOS/mudlet-unwrapped $out/Applications/Mudlet.app/Contents/MacOS/mudlet \
-          --set LUA_CPATH "${luaEnv}/lib/lua/${lua.luaversion}/?.so" \
-          --prefix LUA_PATH : "$NIX_LUA_PATH" \
-          --prefix DYLD_LIBRARY_PATH : "${
-          lib.makeLibraryPath (
-            [
-              libsForQt5.qtkeychain
-            ]
-            ++ lib.optional withDiscordRpc discord-rpc
-          )
-        }:$out/lib" \
-          --chdir "$out";
-
-      ''
-      + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-        mkdir -pv $out/bin
-        cp src/mudlet $out/bin/mudlet-unwrapped
-        makeQtWrapper $out/bin/mudlet-unwrapped $out/bin/mudlet \
-          --set LUA_CPATH "${luaEnv}/lib/lua/${lua.luaversion}/?.so" \
-          --prefix LUA_PATH : "$NIX_LUA_PATH" \
-          --prefix LD_LIBRARY_PATH : "${
-          lib.makeLibraryPath (
-            [
-              libsForQt5.qtkeychain
-            ]
-            ++ lib.optional withDiscordRpc discord-rpc
-          )
-        }" \
-          --chdir "$out";
-
-        mkdir -pv $out/share/applications
-        cp ../mudlet.desktop $out/share/applications/
-
-      ''
-      + ''
-        runHook postInstall
-      '';
-
-    meta = with lib; {
-      description = "Crossplatform mud client";
-      homepage = "https://www.mudlet.org/";
-      maintainers = with maintainers; [
-        wyvie
-        pstn
-        cpu
-        felixalbrigtsen
-        TheWanderingCrow
-      ];
-      platforms = platforms.linux ++ platforms.darwin;
-      license = licenses.gpl2Plus;
-      mainProgram = "mudlet";
-    };
-  }
+    platforms = platforms.linux ++ platforms.darwin;
+    license = licenses.gpl2Plus;
+    mainProgram = "mudlet";
+  };
+}
