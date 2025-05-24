From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] cubeb: add pkg-config validation
Date: Sat, 24 May 2025 21:52:39 +0000
Message-ID: <410640.patch.a5b3ae44a55f@nixpkgs.nixlore.dev>
In-Reply-To: <410640@nixpkgs.nixlore.dev>
References: <410640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410640/commits/a5b3ae44a55fe759a675c175c99449ddc28b36c5
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/cu/cubeb/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cu/cubeb/package.nix b/pkgs/by-name/cu/cubeb/package.nix
index 41b4d079600b..2592fc06bc7c 100644
--- a/pkgs/by-name/cu/cubeb/package.nix
+++ b/pkgs/by-name/cu/cubeb/package.nix
@@ -10,6 +10,8 @@
   libpulseaudio,
   sndio,
   speexdsp,
+  validatePkgConfig,
+  testers,
   alsaSupport ? !stdenv.hostPlatform.isDarwin,
   pulseSupport ? !stdenv.hostPlatform.isDarwin,
   jackSupport ? !stdenv.hostPlatform.isDarwin,
@@ -17,7 +19,7 @@
   buildSharedLibs ? true,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "cubeb";
   version = "0-unstable-2025-04-02";
 
@@ -37,6 +39,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     cmake
     pkg-config
+    validatePkgConfig
   ];
 
   buildInputs =
@@ -68,6 +71,7 @@ stdenv.mkDerivation {
 
   passthru = {
     updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
   meta = {
@@ -80,5 +84,6 @@ stdenv.mkDerivation {
       zhaofengli
       marcin-serwin
     ];
+    pkgConfigModules = [ "libcubeb" ];
   };
-}
+})
