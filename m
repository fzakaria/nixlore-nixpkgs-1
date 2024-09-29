From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpeas2: fix cross compilation
Date: Sun, 29 Sep 2024 14:49:12 +0000
Message-ID: <345305.patch.7062afb2ff42@nixpkgs.nixlore.dev>
In-Reply-To: <345305@nixpkgs.nixlore.dev>
References: <345305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345305/commits/7062afb2ff428fa0ee8b5635ae06d5adb6fbb396
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libpeas/2.x.nix | 29 +++++++++++++++++-----
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/libpeas/2.x.nix b/pkgs/development/libraries/libpeas/2.x.nix
index f223231eaf0b..2c3a5cb34d43 100644
--- a/pkgs/development/libraries/libpeas/2.x.nix
+++ b/pkgs/development/libraries/libpeas/2.x.nix
@@ -1,6 +1,8 @@
 { stdenv
 , lib
+, buildPackages
 , fetchurl
+, pkgsCross
 , substituteAll
 , pkg-config
 , gi-docgen
@@ -15,6 +17,9 @@
 , gnome
 }:
 
+let
+  luaEnv = lua5_1.withPackages (ps: with ps; [ lgi ]);
+in
 stdenv.mkDerivation rec {
   pname = "libpeas";
   version = "2.0.3";
@@ -51,8 +56,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     gjs
     glib
-    lua5_1
-    lua5_1.pkgs.lgi
+    luaEnv
     python3
     python3.pkgs.pygobject3
     spidermonkey_115
@@ -67,11 +71,22 @@ stdenv.mkDerivation rec {
     "-Dgtk_doc=true"
   ];
 
+  # required for locating lua dependencies at build time (when cross compiling):
+  env.LUA_CPATH = "${luaEnv}/lib/lua/${luaEnv.luaversion}/?.so";
+  env.LUA_PATH = "${luaEnv}/share/lua/${luaEnv.luaversion}/?.lua";
+
+  strictDeps = true;
+
   postPatch = ''
-    # Checks lua51 and lua5.1 executable but we have non of them.
-    substituteInPlace meson.build --replace \
-      "find_program('lua51', required: false)" \
-      "find_program('lua', required: false)"
+    # Checks lua51 and lua5.1 executable but we have none of them.
+    # Then it tries to invoke lua to check for LGI, which requires emulation for cross.
+    substituteInPlace meson.build \
+      --replace-fail \
+        "find_program('lua51', required: false)" \
+        "find_program('${lib.getExe' lua5_1 "lua"}', required: false)" \
+      --replace-fail \
+        "run_command(lua_prg, [" \
+        "run_command('${stdenv.hostPlatform.emulator buildPackages}', [lua_prg, "
   '';
 
   postFixup = ''
@@ -85,6 +100,8 @@ stdenv.mkDerivation rec {
       packageName = "libpeas";
       versionPolicy = "odd-unstable";
     };
+
+    tests.cross = pkgsCross.aarch64-multiplatform.libpeas2;
   };
 
   meta = with lib; {
