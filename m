From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mecab: fix cross build
Date: Tue, 14 Jan 2025 17:39:53 +0000
Message-ID: <373789.patch.c0e246d9a99e@nixpkgs.nixlore.dev>
In-Reply-To: <373789@nixpkgs.nixlore.dev>
References: <373789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373789/commits/c0e246d9a99e196b0915dce6355564105b381876
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/mecab/ipadic.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/text/mecab/ipadic.nix b/pkgs/tools/text/mecab/ipadic.nix
index 5eb1439ed0db..1a44af2d3eb8 100644
--- a/pkgs/tools/text/mecab/ipadic.nix
+++ b/pkgs/tools/text/mecab/ipadic.nix
@@ -1,7 +1,9 @@
 {
+  lib,
   stdenv,
   fetchurl,
   mecab-nodic,
+  buildPackages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -16,8 +18,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ mecab-nodic ];
 
-  configureFlags = [
-    "--with-charset=utf8"
-    "--with-dicdir=${placeholder "out"}"
-  ];
+  configureFlags =
+    [
+      "--with-charset=utf8"
+      "--with-dicdir=${placeholder "out"}"
+    ]
+    ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+      "--with-mecab-config=${lib.getExe' buildPackages.mecab "mecab-config"}"
+    ]
+    ++ lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+      "--with-mecab-config=${lib.getExe' (lib.getDev mecab-nodic) "mecab-config"}"
+    ];
 })
