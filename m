From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] graphicsmagick-imagemagick-compat: hide it inside graphicsmagick.passthru
Date: Sun, 24 Mar 2024 04:34:06 +0000
Message-ID: <298535.patch.94723d065103@nixpkgs.nixlore.dev>
In-Reply-To: <298535@nixpkgs.nixlore.dev>
References: <298535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298535/commits/94723d06510339297c84acc39abe4b4e4704522a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/graphicsmagick/default.nix | 4 ++++
 pkgs/top-level/all-packages.nix                       | 2 +-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/graphicsmagick/default.nix b/pkgs/applications/graphics/graphicsmagick/default.nix
index 41f6bfb069c0..7dc5273a4544 100644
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
index 0e6240d137a5..04e18dc221fb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31670,7 +31670,7 @@ with pkgs;
 
   graphicsmagick = callPackage ../applications/graphics/graphicsmagick { };
   graphicsmagick_q16 = graphicsmagick.override { quantumdepth = 16; };
-  graphicsmagick-imagemagick-compat = callPackage ../applications/graphics/graphicsmagick/imagemagick-compat.nix { };
+  graphicsmagick-imagemagick-compat = graphicsmagick.imagemagick-compat;
 
   grisbi = callPackage ../applications/office/grisbi { gtk = gtk3; };
 
