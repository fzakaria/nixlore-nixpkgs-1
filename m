From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] castget: reorder arguments & inputs
Date: Wed, 12 Mar 2025 07:51:10 +0000
Message-ID: <389161.patch.b37cbd7283f4@nixpkgs.nixlore.dev>
In-Reply-To: <389161@nixpkgs.nixlore.dev>
References: <389161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389161/commits/b37cbd7283f47a617676f67996b1cc7a480d9e1c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/castget/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/castget/package.nix b/pkgs/by-name/ca/castget/package.nix
index 5d23ba1edc10..3b73c5e47f38 100644
--- a/pkgs/by-name/ca/castget/package.nix
+++ b/pkgs/by-name/ca/castget/package.nix
@@ -2,13 +2,17 @@
   lib,
   stdenv,
   fetchurl,
+
+  # native
+  glibcLocales,
   pkg-config,
-  glib,
   ronn,
+
+  # host
   curl,
+  glib,
   id3lib,
   libxml2,
-  glibcLocales,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -29,16 +33,16 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   buildInputs = [
-    glib
     curl
+    glib
     id3lib
     libxml2
   ];
   nativeBuildInputs = [
-    ronn
     # See comment on locale above
     glibcLocales
     pkg-config
+    ronn
   ];
 
   meta = with lib; {
