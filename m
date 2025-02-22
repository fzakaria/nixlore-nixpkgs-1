From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lincity_ng: 2.9beta.20211125 -> 2.13.1; fix build
Date: Sat, 22 Feb 2025 03:15:41 +0000
Message-ID: <384133.patch.e1f22ddcaaca@nixpkgs.nixlore.dev>
In-Reply-To: <384133@nixpkgs.nixlore.dev>
References: <384133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384133/commits/e1f22ddcaaca11cda58fa28558bc01f587988d6c
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/lincity/ng.nix | 51 ++++++++++++++++++---------------------
 1 file changed, 23 insertions(+), 28 deletions(-)

diff --git a/pkgs/games/lincity/ng.nix b/pkgs/games/lincity/ng.nix
index 6ca8b8c64715..55534357be86 100644
--- a/pkgs/games/lincity/ng.nix
+++ b/pkgs/games/lincity/ng.nix
@@ -5,38 +5,42 @@
   SDL2_image,
   SDL2_mixer,
   SDL2_ttf,
-  autoreconfHook,
+  cmake,
   fetchFromGitHub,
-  jam,
   lib,
   libGL,
   libGLU,
   libX11,
   libxml2,
+  libxmlxx5,
   libxslt,
   physfs,
   pkg-config,
   xorgproto,
   zlib,
+  gettext,
+  include-what-you-use,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "lincity-ng";
-  version = "2.9beta.20211125";
+  version = "2.13.1";
 
   src = fetchFromGitHub {
     owner = "lincity-ng";
     repo = "lincity-ng";
-    rev = "b9062bec252632ca5d26b98d71453b8762c63173";
-    sha256 = "0l07cn8rmpmlqdppjc2ikh5c7xmwib27504zpmn3n9pryp394r46";
+    rev = "lincity-ng-${finalAttrs.version}";
+    hash = "sha256-ACJVhMq2IEJNrbAdmkgHxQV0uKSXpwR8a/5jcrQS+oI=";
   };
 
   hardeningDisable = [ "format" ];
 
   nativeBuildInputs = [
-    autoreconfHook
-    jam
+    cmake
     pkg-config
+    gettext
+    include-what-you-use
+    libxml2
   ];
 
   buildInputs = [
@@ -48,6 +52,7 @@ stdenv.mkDerivation {
     libGL
     libGLU
     libX11
+    libxmlxx5
     libxml2
     libxslt
     physfs
@@ -55,26 +60,16 @@ stdenv.mkDerivation {
     zlib
   ];
 
-  autoreconfPhase = ''
-    ./autogen.sh
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    AR='ar r' jam -j $NIX_BUILD_CORES
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    touch CREDITS
-    AR='ar r' jam install
+  cmakeFlags = [
+    "-DLIBXML2_LIBRARY=${lib.getLib libxml2}/lib/libxml2${stdenv.hostPlatform.extensions.sharedLibrary}"
+    "-DLIBXML2_XMLCATALOG_EXECUTABLE=${lib.getBin libxml2}/bin/xmlcatalog"
+    "-DLIBXML2_XMLLINT_EXECUTABLE=${lib.getBin libxml2}/bin/xmllint"
+  ];
 
-    runHook postInstall
-  '';
+  env.NIX_CFLAGS_COMPILE = "
+    -I${lib.getDev SDL2_image}/include/SDL2
+    -I${lib.getDev SDL2_mixer}/include/SDL2
+  ";
 
   meta = with lib; {
     description = "City building game";
@@ -83,4 +78,4 @@ stdenv.mkDerivation {
     maintainers = with maintainers; [ raskin ];
     platforms = platforms.linux;
   };
-}
+})
