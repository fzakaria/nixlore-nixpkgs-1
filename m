From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] sherpa: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:23:55 +0000
Message-ID: <601010.patch.2c867e69a912@nixpkgs.nixlore.dev>
In-Reply-To: <601010@nixpkgs.nixlore.dev>
References: <601010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601010/commits/2c867e69a912e2176209efad382e40bdf31bf837
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/sherpa/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sh/sherpa/package.nix b/pkgs/by-name/sh/sherpa/package.nix
index a46a794617b0..a8c7252873f1 100644
--- a/pkgs/by-name/sh/sherpa/package.nix
+++ b/pkgs/by-name/sh/sherpa/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  bashNonInteractive,
   cmake,
   gfortran,
   libzip,
@@ -24,12 +25,16 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i -e '/sys\/sysctl.h/d' ATOOLS/Org/Run_Parameter.C
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     gfortran
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of installed scripts
     libzip
     lhapdf
   ];
@@ -38,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Needed to initialize a valid SHERPA_LIBRARY_PATH
     "-DCMAKE_INSTALL_LIBDIR=lib"
     (lib.cmakeFeature "CMAKE_INSTALL_NAME_DIR" "${placeholder "out"}/lib/SHERPA-MC")
+    (lib.cmakeFeature "LHAPDF_CONFIG_EXE" (lib.getExe' lhapdf "lhapdf-config"))
   ];
 
   passthru.tests.version = testers.testVersion {
