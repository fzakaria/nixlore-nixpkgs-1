From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lvtk: 1.2.0 -> 1.2.0-unstable-2024-11-06
Date: Sun, 24 Nov 2024 11:30:50 +0000
Message-ID: <358677.patch.652bb2f26e5b@nixpkgs.nixlore.dev>
In-Reply-To: <358677@nixpkgs.nixlore.dev>
References: <358677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358677/commits/652bb2f26e5bbb0316a82ffbdc2bebd26db692c4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f3f2f65e6343ba5e806733cc7e70750198bd799a)
---
 pkgs/by-name/lv/lvtk/package.nix | 69 ++++++++++++++++++--------------
 1 file changed, 40 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/lv/lvtk/package.nix b/pkgs/by-name/lv/lvtk/package.nix
index 54c76e5bc60c..fc5dacaba82d 100644
--- a/pkgs/by-name/lv/lvtk/package.nix
+++ b/pkgs/by-name/lv/lvtk/package.nix
@@ -1,43 +1,54 @@
-{ lib, stdenv, fetchFromGitHub, boost, gtkmm2, lv2, pkg-config, python3, wafHook }:
-
-stdenv.mkDerivation rec {
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  boost,
+  gtkmm2,
+  lv2,
+  pkg-config,
+  python3,
+  meson,
+  pugl,
+  ninja,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "lvtk";
-  version = "1.2.0";
+  version = "1.2.0-unstable-2024-11-06";
 
   src = fetchFromGitHub {
     owner = "lvtk";
     repo = "lvtk";
-    rev = version;
-    sha256 = "sha256-6IoyhBig3Nvc4Y8F0w8b1up6sn8O2RmoUVaBQ//+Aaw=";
+    rev = "0797fdcabef84f57b064c7b4507743afebc66589";
+    hash = "sha256-Z79zy2/OZTO6RTrAqgTHTzB00LtFTFiJ272RvQRpbH8=";
   };
 
-  nativeBuildInputs = [ pkg-config python3 wafHook ];
-  buildInputs = [ boost gtkmm2 lv2 ];
-
-  enableParallelBuilding = true;
-
-  postPatch = ''
-    # Fix including the boost libraries during linking
-    sed -i '/target[ ]*= "ttl2c"/ ilib=["boost_system"],' tools/wscript_build
-
-    # don't use bundled waf
-    rm waf
-
-    # remove (useless) python2 based print
-    sed -e '/print/d' -i wscript
-  '';
+  nativeBuildInputs = [
+    pkg-config
+    python3
+    meson
+    ninja
+  ];
 
-  wafConfigureFlags = [
-    "--boost-includes=${boost.dev}/include"
-    "--boost-libs=${boost.out}/lib"
+  buildInputs = [
+    boost
+    gtkmm2
+    lv2
+    pugl
   ];
 
-  meta = with lib; {
+  enableParallelBuilding = true;
+
+  meta = {
     description = "Set C++ wrappers around the LV2 C API";
     mainProgram = "ttl2c";
     homepage = "https://lvtk.org/";
-    license = licenses.gpl3;
-    maintainers = [ ];
-    platforms = platforms.unix;
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    platforms = lib.platforms.unix;
+    badPlatforms = [
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
   };
-}
+})
