From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] hwinfo: add updater
Date: Mon, 19 Aug 2024 20:37:09 +0000
Message-ID: <335909.patch.5e5aa9d27464@nixpkgs.nixlore.dev>
In-Reply-To: <335909@nixpkgs.nixlore.dev>
References: <335909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335909/commits/5e5aa9d27464df5632b6755f43c156b8ef9152c4
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hw/hwinfo/package.nix | 30 +++++++++++++++++-------------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/hw/hwinfo/package.nix b/pkgs/by-name/hw/hwinfo/package.nix
index ff2d6a351f60..c0de2d264862 100644
--- a/pkgs/by-name/hw/hwinfo/package.nix
+++ b/pkgs/by-name/hw/hwinfo/package.nix
@@ -13,6 +13,7 @@
   writeText,
   runCommand,
   validatePkgConfig,
+  gitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -64,20 +65,23 @@ stdenv.mkDerivation (finalAttrs: {
 
   installFlags = [ "DESTDIR=$(out)" ];
 
-  passthru.tests = {
-    version = testers.testVersion { package = finalAttrs.finalPackage; };
-    pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
-    no-usr = testers.testEqualContents {
-      assertion = "There should be no /usr/ paths in the binaries";
-      # There is a bash script that refers to lshal, which is deprecated and not available in Nixpkgs.
-      # We'll allow this line, but nothing else.
-      expected = writeText "expected" ''
-        if [ -x /usr/bin/lshal ] ; then
-      '';
-      actual = runCommand "actual" { nativeBuildInputs = [ binutils ]; } ''
-        strings ${finalAttrs.finalPackage}/bin/* | grep /usr/ > $out
-      '';
+  passthru = {
+    tests = {
+      version = testers.testVersion { package = finalAttrs.finalPackage; };
+      pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
+      no-usr = testers.testEqualContents {
+        assertion = "There should be no /usr/ paths in the binaries";
+        # There is a bash script that refers to lshal, which is deprecated and not available in Nixpkgs.
+        # We'll allow this line, but nothing else.
+        expected = writeText "expected" ''
+          if [ -x /usr/bin/lshal ] ; then
+        '';
+        actual = runCommand "actual" { nativeBuildInputs = [ binutils ]; } ''
+          strings ${finalAttrs.finalPackage}/bin/* | grep /usr/ > $out
+        '';
+      };
     };
+    updateScript = gitUpdater { };
   };
 
   meta = with lib; {
