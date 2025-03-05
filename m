From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vips: fix build on FreeBSD
Date: Wed, 05 Mar 2025 21:35:30 +0000
Message-ID: <387409.patch.652b84a9a56c@nixpkgs.nixlore.dev>
In-Reply-To: <387409@nixpkgs.nixlore.dev>
References: <387409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387409/commits/652b84a9a56cb0e85782c9b431502089635dd928
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This dependency doesn't work on Darwin and it doesn't work on FreeBSD
either.
---
 pkgs/by-name/vi/vips/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vips/package.nix b/pkgs/by-name/vi/vips/package.nix
index cbfffd772b13..c76857b0a371 100644
--- a/pkgs/by-name/vi/vips/package.nix
+++ b/pkgs/by-name/vi/vips/package.nix
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     "out"
     "man"
     "dev"
-  ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ "devdoc" ];
+  ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isFreeBSD) [ "devdoc" ];
 
   src = fetchFromGitHub {
     owner = "libvips";
@@ -83,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
       ninja
       pkg-config
     ]
-    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    ++ lib.optionals (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isFreeBSD) [
       gtk-doc
     ];
 
@@ -134,7 +134,9 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.mesonEnable "nifti" false)
       (lib.mesonEnable "introspection" withIntrospection)
     ]
-    ++ lib.optional (!stdenv.hostPlatform.isDarwin) (lib.mesonBool "gtk_doc" true)
+    ++ lib.optional (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isFreeBSD) (
+      lib.mesonBool "gtk_doc" true
+    )
     ++ lib.optional (imagemagick == null) (lib.mesonEnable "magick" false);
 
   passthru = {
