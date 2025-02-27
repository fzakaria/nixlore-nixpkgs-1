From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] chromaprint: add pkg-config validation
Date: Thu, 27 Feb 2025 22:05:15 +0000
Message-ID: <385652.patch.4c97e7d59655@nixpkgs.nixlore.dev>
In-Reply-To: <385652@nixpkgs.nixlore.dev>
References: <385652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385652/commits/4c97e7d59655177ee84f52a33a86ee1b92d6785e
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chromaprint/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ch/chromaprint/package.nix b/pkgs/by-name/ch/chromaprint/package.nix
index 88bdec77a49b..742243276234 100644
--- a/pkgs/by-name/ch/chromaprint/package.nix
+++ b/pkgs/by-name/ch/chromaprint/package.nix
@@ -9,6 +9,8 @@
   ffmpeg-headless,
   darwin,
   zlib,
+  testers,
+  validatePkgConfig,
   withExamples ? true,
   withTools ? true,
 }:
@@ -48,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     ninja
+    validatePkgConfig
   ];
 
   buildInputs =
@@ -67,12 +70,15 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_TOOLS" withTools)
   ];
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta =
     {
       homepage = "https://acoustid.org/chromaprint";
       description = "AcoustID audio fingerprinting library";
       license = lib.licenses.lgpl21Plus;
       platforms = lib.platforms.unix;
+      pkgConfigModules = [ "libchromaprint" ];
     }
     // lib.attrsets.optionalAttrs withTools {
       mainProgram = "fpcalc";
