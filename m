From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] hwinfo: replace src-based sanity check with out-based test
Date: Mon, 19 Aug 2024 20:37:05 +0000
Message-ID: <335909.patch.e1830ec5c715@nixpkgs.nixlore.dev>
In-Reply-To: <335909@nixpkgs.nixlore.dev>
References: <335909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335909/commits/e1830ec5c715d6c25e5d0b033d59a24cb3ed4fb4
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hw/hwinfo/package.nix | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/hw/hwinfo/package.nix b/pkgs/by-name/hw/hwinfo/package.nix
index 407a32567487..3193d579f7f7 100644
--- a/pkgs/by-name/hw/hwinfo/package.nix
+++ b/pkgs/by-name/hw/hwinfo/package.nix
@@ -9,6 +9,9 @@
   kmod,
   systemdMinimal,
   testers,
+  binutils,
+  writeText,
+  runCommand,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -45,13 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "/sbin/rmmod" "${kmod}/bin/rmmod" \
       --replace-fail "/usr/bin/udevinfo" "${systemdMinimal}/bin/udevinfo" \
       --replace-fail "/usr/bin/udevadm" "${systemdMinimal}/bin/udevadm"
-
-    # check for leftover references to FHS binaries.
-    if grep /sbin /usr/bin src/hd/hd_int.h
-    then
-      echo "Santity check failed. The above lines should be replaced in src/hd/hd_int.h"
-      exit 1
-    fi
   '';
 
   makeFlags = [
@@ -63,6 +59,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests = {
     version = testers.testVersion { package = finalAttrs.finalPackage; };
+    no-usr = testers.testEqualContents {
+      assertion = "There should be no /usr/ paths in the binaries";
+      # There is a bash script that refers to lshal, which is deprecated and not available in Nixpkgs.
+      # We'll allow this line, but nothing else.
+      expected = writeText "expected" ''
+        if [ -x /usr/bin/lshal ] ; then
+      '';
+      actual = runCommand "actual" { nativeBuildInputs = [ binutils ]; } ''
+        strings ${finalAttrs.finalPackage}/bin/* | grep /usr/ > $out
+      '';
+    };
   };
 
   meta = with lib; {
