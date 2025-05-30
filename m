From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neomutt: fix and enable strictDeps build
Date: Fri, 30 May 2025 21:58:06 +0000
Message-ID: <412489.patch.66496d64caba@nixpkgs.nixlore.dev>
In-Reply-To: <412489@nixpkgs.nixlore.dev>
References: <412489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412489/commits/66496d64caba3b0ba1f12a4401cfdab725b85afe
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ne/neomutt/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/neomutt/package.nix b/pkgs/by-name/ne/neomutt/package.nix
index 3540be19f81d..f26838ae395d 100644
--- a/pkgs/by-name/ne/neomutt/package.nix
+++ b/pkgs/by-name/ne/neomutt/package.nix
@@ -51,6 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-30uagr4Z748U34yaTpw0lqxifuMlQRqccuZHKpbkXVE=";
   };
 
+  strictDeps = true;
+
   buildInputs =
     [
       cyrus_sasl
@@ -70,17 +72,19 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional withNotmuch notmuch;
 
   nativeBuildInputs = [
-    docbook_xsl
     docbook_xml_dtd_42
+    docbook_xsl
     gettext
+    libkrb5
     libxml2
     libxslt.bin
     makeWrapper
+    perl
+    pkg-config
     tcl
+    w3m
     which
     zlib
-    w3m
-    pkg-config
   ];
 
   enableParallelBuilding = true;
