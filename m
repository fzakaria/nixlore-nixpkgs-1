From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libsidplayfp: nixfmt
Date: Sun, 20 Oct 2024 00:33:46 +0000
Message-ID: <349889.patch.17e9aca900ed@nixpkgs.nixlore.dev>
In-Reply-To: <349889@nixpkgs.nixlore.dev>
References: <349889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349889/commits/17e9aca900edce72bb13c8336713b156a7430cd2
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libsidplayfp/default.nix        | 78 +++++++++----------
 1 file changed, 38 insertions(+), 40 deletions(-)

diff --git a/pkgs/development/libraries/libsidplayfp/default.nix b/pkgs/development/libraries/libsidplayfp/default.nix
index 64009937eb5f..de88a7c10adc 100644
--- a/pkgs/development/libraries/libsidplayfp/default.nix
+++ b/pkgs/development/libraries/libsidplayfp/default.nix
@@ -1,19 +1,20 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, makeFontsConf
-, nix-update-script
-, testers
-, autoreconfHook
-, docSupport ? true
-, doxygen
-, graphviz
-, libexsid
-, libgcrypt
-, perl
-, pkg-config
-, unittest-cpp
-, xa
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  makeFontsConf,
+  nix-update-script,
+  testers,
+  autoreconfHook,
+  docSupport ? true,
+  doxygen,
+  graphviz,
+  libexsid,
+  libgcrypt,
+  perl,
+  pkg-config,
+  unittest-cpp,
+  xa,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -28,11 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-pW2B/KClCpfWQjZNQQnXPtXDJlm5NKb4ivPlFUI/vFA=";
   };
 
-  outputs = [
-    "out"
-  ] ++ lib.optionals docSupport [
-    "doc"
-  ];
+  outputs = [ "out" ] ++ lib.optionals docSupport [ "doc" ];
 
   postPatch = ''
     patchShebangs .
@@ -40,24 +37,24 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  nativeBuildInputs = [
-    autoreconfHook
-    perl
-    pkg-config
-    xa
-  ] ++ lib.optionals docSupport [
-    doxygen
-    graphviz
-  ];
+  nativeBuildInputs =
+    [
+      autoreconfHook
+      perl
+      pkg-config
+      xa
+    ]
+    ++ lib.optionals docSupport [
+      doxygen
+      graphviz
+    ];
 
   buildInputs = [
     libexsid
     libgcrypt
   ];
 
-  checkInputs = [
-    unittest-cpp
-  ];
+  checkInputs = [ unittest-cpp ];
 
   enableParallelBuilding = true;
 
@@ -69,18 +66,16 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # Make Doxygen happy with the setup, reduce log noise
-  FONTCONFIG_FILE = lib.optionalString docSupport (makeFontsConf { fontDirectories = [ ]; });
+  FONTCONFIG_FILE = lib.optionalString docSupport (makeFontsConf {
+    fontDirectories = [ ];
+  });
 
   preBuild = ''
     # Reduce noise from fontconfig during doc building
     export XDG_CACHE_HOME=$TMPDIR
   '';
 
-  buildFlags = [
-    "all"
-  ] ++ lib.optionals docSupport [
-    "doc"
-  ];
+  buildFlags = [ "all" ] ++ lib.optionals docSupport [ "doc" ];
 
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
@@ -104,7 +99,10 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://github.com/libsidplayfp/libsidplayfp";
     license = with licenses; [ gpl2Plus ];
-    maintainers = with maintainers; [ ramkromberg OPNA2608 ];
+    maintainers = with maintainers; [
+      ramkromberg
+      OPNA2608
+    ];
     platforms = platforms.all;
     pkgConfigModules = [
       "libsidplayfp"
