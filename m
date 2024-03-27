From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] graphicsmagick-imagemagick-compat: hide it inside graphicsmagick.passthru
Date: Wed, 27 Mar 2024 03:07:38 +0000
Message-ID: <299388.patch.6503efacb405@nixpkgs.nixlore.dev>
In-Reply-To: <299388@nixpkgs.nixlore.dev>
References: <299388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299388/commits/6503efacb40598161f0db021fdf63c332d1c8a76
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 94723d06510339297c84acc39abe4b4e4704522a)
---
 pkgs/applications/graphics/graphicsmagick/default.nix | 4 ++++
 pkgs/top-level/all-packages.nix                       | 2 +-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/graphicsmagick/default.nix b/pkgs/applications/graphics/graphicsmagick/default.nix
index 28a63357bb84..d19701d4f31a 100644
--- a/pkgs/applications/graphics/graphicsmagick/default.nix
+++ b/pkgs/applications/graphics/graphicsmagick/default.nix
@@ -1,5 +1,6 @@
 { lib
 , bzip2
+, callPackage
 , coreutils
 , fetchurl
 , fixDarwinDylibNames
@@ -81,6 +82,9 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
+    imagemagick-compat = callPackage ./imagemagick-compat.nix {
+      graphicsmagick = finalAttrs.finalPackage;
+    };
     tests = {
       issue-157920 = runCommand "issue-157920-regression-test" {
         buildInputs = [ finalAttrs.finalPackage ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ed0adf25aead..e4d9de49206c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32303,7 +32303,7 @@ with pkgs;
 
   graphicsmagick = callPackage ../applications/graphics/graphicsmagick { };
   graphicsmagick_q16 = graphicsmagick.override { quantumdepth = 16; };
-  graphicsmagick-imagemagick-compat = callPackage ../applications/graphics/graphicsmagick/imagemagick-compat.nix { };
+  graphicsmagick-imagemagick-compat = graphicsmagick.imagemagick-compat;
 
   grisbi = callPackage ../applications/office/grisbi { gtk = gtk3; };
 
