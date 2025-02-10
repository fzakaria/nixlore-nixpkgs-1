From: "Colin King" <colin@mercury.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] shen-sbcl: 3.0.3 -> 39.1
Date: Mon, 10 Feb 2025 03:42:20 +0000
Message-ID: <380807.patch.92638efdc4e9@nixpkgs.nixlore.dev>
In-Reply-To: <380807@nixpkgs.nixlore.dev>
References: <380807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380807/commits/92638efdc4e96a2d004477f6fdd02d475d24ea31
X-GitHub-Login: hakujin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrates to the new "S"-style Shen kernels which brings with them a new
build system. Removes the (now deprecated) shen-sources package.
---
 pkgs/by-name/sh/shen-sbcl/package.nix    | 47 ++++++++++++------------
 pkgs/by-name/sh/shen-sources/package.nix | 31 ----------------
 2 files changed, 24 insertions(+), 54 deletions(-)
 delete mode 100644 pkgs/by-name/sh/shen-sources/package.nix

diff --git a/pkgs/by-name/sh/shen-sbcl/package.nix b/pkgs/by-name/sh/shen-sbcl/package.nix
index fac033bcf2e4..71a975b1413c 100644
--- a/pkgs/by-name/sh/shen-sbcl/package.nix
+++ b/pkgs/by-name/sh/shen-sbcl/package.nix
@@ -1,43 +1,44 @@
 {
   lib,
-  stdenv,
-  fetchurl,
-  shen-sources,
+  stdenvNoCC,
+  fetchzip,
   sbcl,
 }:
-
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "shen-sbcl";
-  version = "3.0.3";
+  version = "39.1";
 
-  src = fetchurl {
-    url = "https://github.com/Shen-Language/shen-cl/releases/download/v${version}/shen-cl-v${version}-sources.tar.gz";
-    sha256 = "0mc10jlrxqi337m6ngwbr547zi4qgk69g1flz5dsddjy5x41j0yz";
+  src = fetchzip {
+    url = "https://www.shenlanguage.org/Download/S${finalAttrs.version}.zip";
+    hash = "sha256-reN9avgYGYCMiA5BeHLhRK51liKF2ctqIgxf+4IWjVY=";
   };
 
   nativeBuildInputs = [ sbcl ];
+  dontStrip = true; # necessary to prevent runtime errors with sbcl
 
-  preBuild = ''
-    ln -s ${shen-sources} kernel
-  '';
-
-  buildFlags = [ "build-sbcl" ];
+  buildPhase = ''
+    runHook preBuild
 
-  checkTarget = "test-sbcl";
+    sbcl --noinform --no-sysinit --no-userinit --load install.lsp
 
-  doCheck = true;
+    runHook postBuild
+  '';
 
   installPhase = ''
-    install -m755 -D bin/sbcl/shen $out/bin/shen-sbcl
+    runHook preInstall
+
+    install -Dm755 sbcl-shen.exe $out/bin/shen-sbcl
+
+    runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://shenlanguage.org";
     description = "Port of Shen running on Steel Bank Common Lisp";
-    changelog = "https://github.com/Shen-Language/shen-cl/raw/v${version}/CHANGELOG.md";
+    changelog = "https://shenlanguage.org/download.html#kernel";
     platforms = sbcl.meta.platforms;
-    maintainers = with maintainers; [ bsima ];
-    broken = true;
-    license = licenses.bsd3;
+    maintainers = with lib.maintainers; [ bsima ];
+    license = lib.licenses.bsd3;
+    mainProgram = "shen-sbcl";
   };
-}
+})
diff --git a/pkgs/by-name/sh/shen-sources/package.nix b/pkgs/by-name/sh/shen-sources/package.nix
deleted file mode 100644
index 595467dbe635..000000000000
--- a/pkgs/by-name/sh/shen-sources/package.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "shen-sources";
-  version = "22.4";
-
-  src = fetchurl {
-    url = "https://github.com/Shen-Language/shen-sources/releases/download/shen-${version}/ShenOSKernel-${version}.tar.gz";
-    sha256 = "1wlyh4rbzr615iykq1s779jvq28812rb4dascx1kzpakhw8z0260";
-  };
-
-  dontBuild = true;
-
-  installPhase = ''
-    mkdir -p $out
-    cp . $out -R
-  '';
-
-  meta = with lib; {
-    homepage = "https://shenlanguage.org";
-    description = "Source code for the Shen Language";
-    changelog = "https://github.com/Shen-Language/shen-sources/raw/shen-${version}/CHANGELOG.md";
-    platforms = platforms.all;
-    maintainers = with maintainers; [ bsima ];
-    license = licenses.bsd3;
-  };
-}
