From: "rczb" <rc-zb@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] docbook: add versions 5.1 and 5.2
Date: Sun, 27 Oct 2024 17:01:12 +0000
Message-ID: <351706.patch.c0a0f164cbd6@nixpkgs.nixlore.dev>
In-Reply-To: <351706@nixpkgs.nixlore.dev>
References: <351706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351706/commits/c0a0f164cbd6f41ed71bedc9767ee570fd4beede
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docbook/package.nix  |  2 +-
 pkgs/by-name/do/docbook/versions.nix | 57 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 +
 3 files changed, 60 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/docbook/package.nix b/pkgs/by-name/do/docbook/package.nix
index 21adefbc9ddc..07937ee63845 100644
--- a/pkgs/by-name/do/docbook/package.nix
+++ b/pkgs/by-name/do/docbook/package.nix
@@ -1,6 +1,6 @@
 {
   callPackage,
-  releaseVersion ? "5.0",
+  releaseVersion ? "5.2",
 }:
 
 (callPackage ./versions.nix { }).${releaseVersion}
diff --git a/pkgs/by-name/do/docbook/versions.nix b/pkgs/by-name/do/docbook/versions.nix
index 2338dac06ee8..7266bf8146ab 100644
--- a/pkgs/by-name/do/docbook/versions.nix
+++ b/pkgs/by-name/do/docbook/versions.nix
@@ -8,6 +8,63 @@ let
     era: pkgInfo: callPackage (import (lib.path.append ./. ("build-" + era + ".nix")) pkgInfo) { };
 in
 {
+  "5.2" =
+    (makeDocBookVersion "xml-rng" {
+      version = "5.2";
+      hash = "sha256-grMb+6HEo18TiZWr1Ofko9yf4XIX3vlSeXm/QsFpiWI=";
+    }).overrideAttrs
+      {
+        installPhase = ''
+          runHook preInstall
+
+          dst_xml=$out/share/xml/docbook-5.2
+          dst_doc=$out/share/doc/docbook-5.2
+          mkdir -p $dst_xml $dst_doc
+
+          rm -r release-notes
+          mv -t $dst_doc *.{docx,html,pdf}
+          cp -pr -t $dst_xml *
+
+          runHook postInstall
+        '';
+
+        fixupPhase = ''
+          runHook preFixup
+
+          substituteInPlace $dst_xml/catalog.xml \
+              --replace-fail uri=\" uri=\"$dst_xml/
+
+          runHook postFixup
+        '';
+      };
+  "5.1" =
+    (makeDocBookVersion "xml-rng" {
+      version = "5.1";
+      hash = "sha256-s/NBNlQAPB53M2DX/GDruKvQ6Mmvjn1sS1XxJPNNHn8=";
+    }).overrideAttrs
+      {
+        installPhase = ''
+          runHook preInstall
+
+          dst_xml=$out/share/xml/docbook-5.1
+          dst_doc=$out/share/doc/docbook-5.1
+          mkdir -p $dst_xml $dst_doc
+
+          cp -pr -t $dst_xml schemas/*
+          cp -pr -t $dst_doc *.{xml,html,pdf}
+
+          runHook postInstall
+        '';
+
+        fixupPhase = ''
+          runHook preFixup
+
+          substituteInPlace $dst_xml/catalog.xml \
+              --replace-fail uri=\" uri=\"$dst_xml/
+
+          runHook postFixup
+        '';
+      };
   "5.0" =
     (makeDocBookVersion "xml-rng" rec {
       version = "5.0.1";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ce5ca036963f..919224a15093 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13081,6 +13081,8 @@ with pkgs;
     paths = [ dejavu_fonts.out ];
   };
 
+  docbook_5_2 = docbook.override { releaseVersion = "5.2"; };
+  docbook_5_1 = docbook.override { releaseVersion = "5.1"; };
   docbook_5_0 = docbook.override { releaseVersion = "5.0"; };
   docbook_4_5 = docbook.override { releaseVersion = "4.5"; };
   docbook_4_4 = docbook.override { releaseVersion = "4.4"; };
