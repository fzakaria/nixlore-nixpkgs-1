From: "Felix Albrigtsen" <felix@albrigtsen.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mudlet: Fix build on darwin
Date: Thu, 18 Jan 2024 00:23:21 +0000
Message-ID: <281657.patch.b8d0be4f687f@nixpkgs.nixlore.dev>
In-Reply-To: <281657@nixpkgs.nixlore.dev>
References: <281657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281657/commits/b8d0be4f687f97ef2cb7e3564ea624dee4b85866
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/mudlet/darwin-AppKit.patch | 16 ++++++++++++
 pkgs/games/mudlet/default.nix         | 35 ++++++++++++++++++++++++---
 pkgs/top-level/all-packages.nix       |  1 +
 3 files changed, 49 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/games/mudlet/darwin-AppKit.patch

diff --git a/pkgs/games/mudlet/darwin-AppKit.patch b/pkgs/games/mudlet/darwin-AppKit.patch
new file mode 100644
index 000000000000..601a7347c71c
--- /dev/null
+++ b/pkgs/games/mudlet/darwin-AppKit.patch
@@ -0,0 +1,16 @@
+diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
+index d4fbccb3..f687eb9f 100644
+--- a/src/CMakeLists.txt
++++ b/src/CMakeLists.txt
+@@ -562,8 +562,10 @@ if(WIN32)
+ endif()
+
+ if(APPLE)
++  target_link_libraries(mudlet "-framework AppKit")
++
+   if(USE_UPDATER)
+-    target_link_libraries(mudlet cocoa-qt-glue "-framework AppKit")
++    target_link_libraries(mudlet cocoa-qt-glue)
+   endif(USE_UPDATER)
+
+   set_target_properties(mudlet PROPERTIES
diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
index 39faa5d4fb9b..9a2396736e93 100644
--- a/pkgs/games/mudlet/default.nix
+++ b/pkgs/games/mudlet/default.nix
@@ -20,6 +20,7 @@
 , qtmultimedia
 , discord-rpc
 , yajl
+, AppKit
 }:
 
 let
@@ -64,6 +65,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-K75frptePKfHeGQNXaX4lKsLwO6Rs6AAka6hvP8MA+k=";
   };
 
+  patches = [
+    ./darwin-AppKit.patch
+  ];
+
   nativeBuildInputs = [
     cmake
     git
@@ -87,6 +92,8 @@ stdenv.mkDerivation rec {
     qtmultimedia
     yajl
     discord-rpc
+  ] ++ lib.optional stdenv.isDarwin [
+    AppKit
   ];
 
   cmakeFlags = [
@@ -97,7 +104,29 @@ stdenv.mkDerivation rec {
   WITH_FONTS = "NO";
   WITH_UPDATER = "NO";
 
-  installPhase = ''
+  installPhase = if stdenv.isDarwin then ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r src/mudlet.app/ $out/Applications/mudlet.app
+    mv $out/Applications/mudlet.app/Contents/MacOS/mudlet $out/Applications/mudlet.app/Contents/MacOS/mudlet-unwrapped
+    makeQtWrapper $out/Applications/Mudlet.app/Contents/MacOS/mudlet-unwrapped $out/Applications/Mudlet.app/Contents/MacOS/mudlet \
+      --set LUA_CPATH "${luaEnv}/lib/lua/${lua.luaversion}/?.so" \
+      --prefix LUA_PATH : "$NIX_LUA_PATH" \
+      --prefix DYLD_LIBRARY_PATH : "${lib.makeLibraryPath [ libsForQt5.qtkeychain discord-rpc ]}:$out/lib" \
+      --chdir "$out";
+
+    mkdir -pv $out/lib
+    cp 3rdparty/edbee-lib/edbee-lib/qslog/lib/libQsLog.dylib $out/lib
+
+    mkdir -pv $out/share/mudlet
+    cp -r ../src/mudlet-lua/lua $out/share/mudlet/
+    mkdir -pv $out/share/pixmaps
+    cp -r ../mudlet.png $out/share/pixmaps/
+    cp -r ../translations $out/share/
+
+    runHook postInstall
+  '' else ''
     runHook preInstall
 
     mkdir -pv $out/lib
@@ -127,8 +156,8 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Crossplatform mud client";
     homepage = "https://www.mudlet.org/";
-    maintainers = with maintainers; [ wyvie pstn cpu ];
-    platforms = platforms.linux;
+    maintainers = with maintainers; [ wyvie pstn cpu felixalbrigtsen ];
+    platforms = platforms.linux ++ platforms.darwin;
     license = licenses.gpl2Plus;
     mainProgram = "mudlet";
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4a86175d934a..29c6035d61bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37959,6 +37959,7 @@ with pkgs;
 
   mudlet = libsForQt5.callPackage ../games/mudlet {
     lua = lua5_1;
+    inherit (darwin.apple_sdk_11_0.frameworks) AppKit;
   };
 
   blightmud = callPackage ../games/blightmud { };
