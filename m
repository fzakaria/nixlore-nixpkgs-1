From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] fontconfig: add updateScript
Date: Wed, 23 Apr 2025 06:30:27 +0000
Message-ID: <401037.patch.ad4e04502c00@nixpkgs.nixlore.dev>
In-Reply-To: <401037@nixpkgs.nixlore.dev>
References: <401037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401037/commits/ad4e04502c006ab259eda808a677e286489e4849
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fontconfig/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
index 41ad0bf9541f..bf1dc0aeac8b 100644
--- a/pkgs/development/libraries/fontconfig/default.nix
+++ b/pkgs/development/libraries/fontconfig/default.nix
@@ -11,6 +11,7 @@
   dejavu_fonts,
   autoreconfHook,
   testers,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -89,10 +90,14 @@ stdenv.mkDerivation (finalAttrs: {
     mv fonts.conf.tmp $out/etc/fonts/fonts.conf
   '';
 
-  passthru.tests = {
-    pkg-config = testers.hasPkgConfigModules {
-      package = finalAttrs.finalPackage;
+  passthru = {
+    tests = {
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+      };
     };
+
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
