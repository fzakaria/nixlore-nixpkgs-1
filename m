From: "hex3562" <andre.nyman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix build for msp430 target
Date: Thu, 12 Dec 2024 11:35:37 +0000
Message-ID: <364557.patch.63a17338eabf@nixpkgs.nixlore.dev>
In-Reply-To: <364557@nixpkgs.nixlore.dev>
References: <364557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364557/commits/63a17338eabf4309a1f85e62d14ffc064b990c1d
X-GitHub-Login: hex3562
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/msp430/newlib.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/misc/msp430/newlib.nix b/pkgs/development/misc/msp430/newlib.nix
index 323c26c8d3a7..7aeb992a8600 100644
--- a/pkgs/development/misc/msp430/newlib.nix
+++ b/pkgs/development/misc/msp430/newlib.nix
@@ -1,9 +1,4 @@
-{
-  stdenvNoCC,
-  xorg,
-  newlib,
-  msp430GccSupport,
-}:
+{ stdenvNoCC, xorg, newlib, msp430GccSupport }:
 
 stdenvNoCC.mkDerivation {
   name = "msp430-${newlib.name}";
@@ -13,11 +8,13 @@ stdenvNoCC.mkDerivation {
   preferLocalBuild = true;
   allowSubstitutes = false;
 
+  depsBuildBuild = [ xorg.lndir ];
+
   buildCommand = ''
     mkdir $out
-    ${xorg.lndir}/bin/lndir -silent $newlib $out
-    ${xorg.lndir}/bin/lndir -silent $msp430GccSupport/include $out/${newlib.incdir}
-    ${xorg.lndir}/bin/lndir -silent $msp430GccSupport/lib $out/${newlib.libdir}
+    lndir -silent $newlib $out
+    lndir -silent $msp430GccSupport/include $out/${newlib.incdir}
+    lndir -silent $msp430GccSupport/lib $out/${newlib.libdir}
   '';
 
   passthru = {
