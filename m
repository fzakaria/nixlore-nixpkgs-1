From: "Adrian Pistol" <vifino@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] chrony: correct platform list; fix build on darwin
Date: Sun, 06 Oct 2024 11:11:49 +0000
Message-ID: <346858.patch.8c67eec66808@nixpkgs.nixlore.dev>
In-Reply-To: <346858@nixpkgs.nixlore.dev>
References: <346858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346858/commits/8c67eec66808f992c264cd1eea0d111e5aa54867
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chrony/package.nix | 25 ++++++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chrony/package.nix b/pkgs/by-name/ch/chrony/package.nix
index 231695be6ebe..8a0a47eaea88 100644
--- a/pkgs/by-name/ch/chrony/package.nix
+++ b/pkgs/by-name/ch/chrony/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  overrideSDK,
   fetchurl,
   pkg-config,
   gnutls,
@@ -12,7 +13,17 @@
   nixosTests,
 }:
 
-stdenv.mkDerivation rec {
+let
+  stdenv' =
+    if stdenv.hostPlatform.isDarwin then
+      overrideSDK stdenv {
+        darwinSdkVersion = "11.0";
+        darwinMinVersion = "10.13";
+      }
+    else
+      stdenv;
+in
+stdenv'.mkDerivation rec {
   pname = "chrony";
   version = "4.5";
 
@@ -55,7 +66,7 @@ stdenv.mkDerivation rec {
     patchShebangs test
   '';
 
-  hardeningEnable = [ "pie" ];
+  hardeningEnable = lib.optionals (!stdenv.hostPlatform.isDarwin) [ "pie" ];
 
   passthru.tests = {
     inherit (nixosTests) chrony chrony-ptp;
@@ -65,7 +76,15 @@ stdenv.mkDerivation rec {
     description = "Sets your computer's clock from time servers on the Net";
     homepage = "https://chrony.tuxfamily.org/";
     license = lib.licenses.gpl2Only;
-    platforms = with lib.platforms; linux ++ freebsd ++ openbsd;
+    platforms =
+      with lib.platforms;
+      builtins.concatLists [
+        linux
+        freebsd
+        netbsd
+        darwin
+        illumos
+      ];
     maintainers = with lib.maintainers; [
       fpletz
       thoughtpolice
