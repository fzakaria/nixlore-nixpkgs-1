From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] luakit: migrate to by-name
Date: Sun, 13 Oct 2024 15:31:14 +0000
Message-ID: <348289.patch.d41f0ad3d800@nixpkgs.nixlore.dev>
In-Reply-To: <348289@nixpkgs.nixlore.dev>
References: <348289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348289/commits/d41f0ad3d8002f1024b13305679753c9be7bbf80
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/luakit/default.nix    | 94 -------------------
 pkgs/by-name/lu/luakit/package.nix            | 94 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 94 insertions(+), 96 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/luakit/default.nix
 create mode 100644 pkgs/by-name/lu/luakit/package.nix

diff --git a/pkgs/applications/networking/browsers/luakit/default.nix b/pkgs/applications/networking/browsers/luakit/default.nix
deleted file mode 100644
index dbdf7bd97988..000000000000
--- a/pkgs/applications/networking/browsers/luakit/default.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, pkg-config
-, wrapGAppsHook3
-, help2man
-, glib-networking
-, gst_all_1
-, gtk3
-, luajitPackages
-, luajit
-, sqlite
-, webkitgtk_4_0
-}:
-
-let
-  inherit (luajitPackages) luafilesystem;
-in
-stdenv.mkDerivation rec {
-  pname = "luakit";
-  version = "2.3.3";
-
-  src = fetchFromGitHub {
-    owner = "luakit";
-    repo = pname;
-    rev = version;
-    hash = "sha256-DtoixcLq+ddbacTAo+Qq6q4k1i6thirACw1zqUeOxXo=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    help2man
-    wrapGAppsHook3
-  ];
-  buildInputs = [
-    gtk3
-    glib-networking # TLS support
-    luafilesystem
-    luajit
-    sqlite
-    webkitgtk_4_0
-  ] ++ ( with gst_all_1; [
-    gstreamer
-    gst-plugins-base
-    gst-plugins-good
-    gst-plugins-bad
-    gst-plugins-ugly
-    gst-libav
-  ]);
-
-
-  # build-utils/docgen/gen.lua:2: module 'lib.lousy.util' not found
-  # TODO: why is not this the default? The test runner adds
-  # ';./lib/?.lua;./lib/?/init.lua' to package.path, but the build-utils
-  # scripts don't add an equivalent
-  preBuild = ''
-    export LUA_PATH="$LUA_PATH;./?.lua;./?/init.lua"
-  '';
-
-  makeFlags = [
-    "DEVELOPMENT_PATHS=0"
-    "USE_LUAJIT=1"
-    "INSTALLDIR=${placeholder "out"}"
-    "PREFIX=${placeholder "out"}"
-    "USE_GTK3=1"
-    "XDGPREFIX=${placeholder "out"}/etc/xdg"
-  ];
-
-  preFixup = let
-    luaKitPath = "$out/share/luakit/lib/?/init.lua;$out/share/luakit/lib/?.lua";
-  in ''
-    gappsWrapperArgs+=(
-      --prefix XDG_CONFIG_DIRS : "$out/etc/xdg"
-      --prefix LUA_PATH ';' "${luaKitPath};$LUA_PATH"
-      --prefix LUA_CPATH ';' "$LUA_CPATH"
-    )
-  '';
-
-  meta = with lib; {
-    homepage = "https://luakit.github.io/";
-    description = "Fast, small, webkit-based browser framework extensible in Lua";
-    mainProgram = "luakit";
-    longDescription = ''
-      Luakit is a highly configurable browser framework based on the WebKit web
-      content engine and the GTK+ toolkit. It is very fast, extensible with Lua,
-      and licensed under the GNU GPLv3 license. It is primarily targeted at
-      power users, developers and anyone who wants to have fine-grained control
-      over their web browser’s behaviour and interface.
-    '';
-    license     = licenses.gpl3Only;
-    maintainers = [ maintainers.AndersonTorres ];
-    platforms   = platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/lu/luakit/package.nix b/pkgs/by-name/lu/luakit/package.nix
new file mode 100644
index 000000000000..dbdf7bd97988
--- /dev/null
+++ b/pkgs/by-name/lu/luakit/package.nix
@@ -0,0 +1,94 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, pkg-config
+, wrapGAppsHook3
+, help2man
+, glib-networking
+, gst_all_1
+, gtk3
+, luajitPackages
+, luajit
+, sqlite
+, webkitgtk_4_0
+}:
+
+let
+  inherit (luajitPackages) luafilesystem;
+in
+stdenv.mkDerivation rec {
+  pname = "luakit";
+  version = "2.3.3";
+
+  src = fetchFromGitHub {
+    owner = "luakit";
+    repo = pname;
+    rev = version;
+    hash = "sha256-DtoixcLq+ddbacTAo+Qq6q4k1i6thirACw1zqUeOxXo=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    help2man
+    wrapGAppsHook3
+  ];
+  buildInputs = [
+    gtk3
+    glib-networking # TLS support
+    luafilesystem
+    luajit
+    sqlite
+    webkitgtk_4_0
+  ] ++ ( with gst_all_1; [
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-plugins-ugly
+    gst-libav
+  ]);
+
+
+  # build-utils/docgen/gen.lua:2: module 'lib.lousy.util' not found
+  # TODO: why is not this the default? The test runner adds
+  # ';./lib/?.lua;./lib/?/init.lua' to package.path, but the build-utils
+  # scripts don't add an equivalent
+  preBuild = ''
+    export LUA_PATH="$LUA_PATH;./?.lua;./?/init.lua"
+  '';
+
+  makeFlags = [
+    "DEVELOPMENT_PATHS=0"
+    "USE_LUAJIT=1"
+    "INSTALLDIR=${placeholder "out"}"
+    "PREFIX=${placeholder "out"}"
+    "USE_GTK3=1"
+    "XDGPREFIX=${placeholder "out"}/etc/xdg"
+  ];
+
+  preFixup = let
+    luaKitPath = "$out/share/luakit/lib/?/init.lua;$out/share/luakit/lib/?.lua";
+  in ''
+    gappsWrapperArgs+=(
+      --prefix XDG_CONFIG_DIRS : "$out/etc/xdg"
+      --prefix LUA_PATH ';' "${luaKitPath};$LUA_PATH"
+      --prefix LUA_CPATH ';' "$LUA_CPATH"
+    )
+  '';
+
+  meta = with lib; {
+    homepage = "https://luakit.github.io/";
+    description = "Fast, small, webkit-based browser framework extensible in Lua";
+    mainProgram = "luakit";
+    longDescription = ''
+      Luakit is a highly configurable browser framework based on the WebKit web
+      content engine and the GTK+ toolkit. It is very fast, extensible with Lua,
+      and licensed under the GNU GPLv3 license. It is primarily targeted at
+      power users, developers and anyone who wants to have fine-grained control
+      over their web browser’s behaviour and interface.
+    '';
+    license     = licenses.gpl3Only;
+    maintainers = [ maintainers.AndersonTorres ];
+    platforms   = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 525acadddf3c..55f73d0d6e9a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30778,8 +30778,6 @@ with pkgs;
 
   lime = callPackage ../development/libraries/lime { };
 
-  luakit = callPackage ../applications/networking/browsers/luakit { };
-
   looking-glass-client = callPackage ../applications/virtualization/looking-glass-client { };
 
   ltc-tools = callPackage ../applications/audio/ltc-tools { };
