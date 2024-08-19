From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] hwinfo: add pkg-config validation
Date: Mon, 19 Aug 2024 20:37:08 +0000
Message-ID: <335909.patch.29c2d53747ed@nixpkgs.nixlore.dev>
In-Reply-To: <335909@nixpkgs.nixlore.dev>
References: <335909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335909/commits/29c2d53747ed6449ef7e9ad8527b9b1785d85672
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hw/hwinfo/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hw/hwinfo/package.nix b/pkgs/by-name/hw/hwinfo/package.nix
index b6bb806a393a..ff2d6a351f60 100644
--- a/pkgs/by-name/hw/hwinfo/package.nix
+++ b/pkgs/by-name/hw/hwinfo/package.nix
@@ -12,6 +12,7 @@
   binutils,
   writeText,
   runCommand,
+  validatePkgConfig,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -25,7 +26,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-YAhsnE1DJ5UlYAuhDxS/5IpfIJB6DrhCT3E0YiKENjU=";
   };
 
-  nativeBuildInputs = [ flex ];
+  nativeBuildInputs = [
+    flex
+    validatePkgConfig
+  ];
 
   buildInputs = [
     libuuid
@@ -62,6 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests = {
     version = testers.testVersion { package = finalAttrs.finalPackage; };
+    pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
     no-usr = testers.testEqualContents {
       assertion = "There should be no /usr/ paths in the binaries";
       # There is a bash script that refers to lshal, which is deprecated and not available in Nixpkgs.
@@ -82,5 +87,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with maintainers; [ bobvanderlinden ];
     platforms = platforms.linux;
     mainProgram = "hwinfo";
+    pkgConfigModules = [ "hwinfo" ];
   };
 })
