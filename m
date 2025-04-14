From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cope: Hardcode attrs and remove dependence on toplevel
Date: Mon, 14 Apr 2025 14:57:20 +0000
Message-ID: <398584.patch.7a9726a48c95@nixpkgs.nixlore.dev>
In-Reply-To: <398584@nixpkgs.nixlore.dev>
References: <398584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398584/commits/7a9726a48c95e0b68d60115491a31581f5d9af23
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cope/package.nix | 12 ++++++------
 pkgs/top-level/all-packages.nix  |  5 -----
 2 files changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/co/cope/package.nix b/pkgs/by-name/co/cope/package.nix
index d1aed0b02c5b..e74792e31918 100644
--- a/pkgs/by-name/co/cope/package.nix
+++ b/pkgs/by-name/co/cope/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
   fetchFromGitHub,
-  perl,
-  perlPackages,
+  perl538,
+  perl538Packages,
 }:
 
-perlPackages.buildPerlPackage {
+perl538Packages.buildPerlPackage {
   pname = "cope";
   version = "0-unstable-2024-03-27";
 
@@ -16,7 +16,7 @@ perlPackages.buildPerlPackage {
     hash = "sha256-LMAir7tUkjHtKz+KME/Raa9QHGN1g0bzr56fNxfURQY=";
   };
 
-  buildInputs = with perlPackages; [
+  buildInputs = with perl538Packages; [
     EnvPath
     FileShareDir
     IOPty
@@ -28,8 +28,8 @@ perlPackages.buildPerlPackage {
 
   postInstall = ''
     mkdir -p $out/bin
-    mv $out/${perlPackages.perl.libPrefix}/${perlPackages.perl.version}/auto/share/dist/Cope/* $out/bin/
-    rm -r $out/${perlPackages.perl.libPrefix}/${perlPackages.perl.version}/auto
+    mv $out/${perl538Packages.perl538.libPrefix}/${perl538Packages.perl538.version}/auto/share/dist/Cope/* $out/bin/
+    rm -r $out/${perl538Packages.perl538.libPrefix}/${perl538Packages.perl538.version}/auto
   '';
 
   meta = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a5f2baf5a3bf..31688f90f06d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -348,11 +348,6 @@ with pkgs;
     stdenv = clangStdenv;
   };
 
-  cope = callPackage ../by-name/co/cope/package.nix {
-    perl = perl538;
-    perlPackages = perl538Packages;
-  };
-
   collision = callPackage ../applications/misc/collision { };
 
   coolercontrol = recurseIntoAttrs (callPackage ../applications/system/coolercontrol { });
