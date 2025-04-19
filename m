From: =?utf-8?q?Marcell_T=C3=B3th?= <elfenermarcell@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] doc, nixos/doc: include roboto font
Date: Sat, 19 Apr 2025 09:15:09 +0000
Message-ID: <400012.patch.83f511e1b318@nixpkgs.nixlore.dev>
In-Reply-To: <400012@nixpkgs.nixlore.dev>
References: <400012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400012/commits/83f511e1b31831b80fd1eb8fa79797d19b4a6fe6
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Roboto was already set as the font for the manuals,
but without a way to get it, so people who didn't
happen to have it installed saw their default font
---
 doc/doc-support/package.nix  | 3 +++
 doc/style.css                | 5 +++++
 nixos/doc/manual/default.nix | 2 ++
 3 files changed, 10 insertions(+)

diff --git a/doc/doc-support/package.nix b/doc/doc-support/package.nix
index dfe7a3c4cc9b..c2cf596fd09a 100644
--- a/doc/doc-support/package.nix
+++ b/doc/doc-support/package.nix
@@ -13,6 +13,7 @@
   writeShellScriptBin,
   nixpkgs ? { },
   markdown-code-runner,
+  roboto,
 }:
 
 stdenvNoCC.mkDerivation (
@@ -92,6 +93,8 @@ stdenvNoCC.mkDerivation (
       mv out "$dest"
       mv "$dest/index.html" "$dest/manual.html"
 
+      cp ${roboto.src}/web/Roboto\[ital\,wdth\,wght\].ttf "$dest/Roboto.ttf"
+
       cp ${epub} "$dest/nixpkgs-manual.epub"
 
       mkdir -p $out/nix-support/
diff --git a/doc/style.css b/doc/style.css
index ed8c453472fb..4ba76cc39114 100644
--- a/doc/style.css
+++ b/doc/style.css
@@ -486,3 +486,8 @@ div.appendix .variablelist .term {
         font-weight: 400;
     }
 }
+
+@font-face {
+    font-family: Roboto;
+    src: url(Roboto.ttf);
+}
diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index 824b5eabb965..fd9f6761ac17 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -160,6 +160,8 @@ rec {
           ./manual.md \
           $dst/${common.indexPath}
 
+        cp ${pkgs.roboto.src}/web/Roboto\[ital\,wdth\,wght\].ttf "$dst/Roboto.ttf"
+
         mkdir -p $out/nix-support
         echo "nix-build out $out" >> $out/nix-support/hydra-build-products
         echo "doc manual $dst" >> $out/nix-support/hydra-build-products
