From: "Benedikt Fein" <fein@fim.uni-passau.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] gentium-plus: rename from gentium
Date: Wed, 04 Jun 2025 18:14:05 +0000
Message-ID: <414001.patch.c93299fd4476@nixpkgs.nixlore.dev>
In-Reply-To: <414001@nixpkgs.nixlore.dev>
References: <414001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414001/commits/c93299fd4476ee36795f111759455633e611f374
X-GitHub-Login: b-fein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has named this font 'GentiumPlus' all the time, and stopped
releasing new versions of this font, but began to release a font named
simply 'Gentium' straight at version 7.000.
---
 nixos/tests/fontconfig-default-fonts.nix |  2 +-
 pkgs/by-name/ge/gentium-plus/package.nix | 52 ++++++++++++++++++++++++
 pkgs/by-name/ge/gentium/package.nix      | 52 ------------------------
 pkgs/by-name/ho/hottext/package.nix      |  4 +-
 pkgs/by-name/si/sile/package.nix         |  4 +-
 5 files changed, 57 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/ge/gentium-plus/package.nix
 delete mode 100644 pkgs/by-name/ge/gentium/package.nix

diff --git a/nixos/tests/fontconfig-default-fonts.nix b/nixos/tests/fontconfig-default-fonts.nix
index 674192e7bba2..e3af3aa39f99 100644
--- a/nixos/tests/fontconfig-default-fonts.nix
+++ b/nixos/tests/fontconfig-default-fonts.nix
@@ -15,7 +15,7 @@
         cantarell-fonts
         twitter-color-emoji
         source-code-pro
-        gentium
+        gentium-plus
       ];
       fonts.fontconfig.defaultFonts = {
         serif = [ "Gentium Plus" ];
diff --git a/pkgs/by-name/ge/gentium-plus/package.nix b/pkgs/by-name/ge/gentium-plus/package.nix
new file mode 100644
index 000000000000..cd043d91e477
--- /dev/null
+++ b/pkgs/by-name/ge/gentium-plus/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "gentium-plus";
+  version = "6.200";
+
+  src = fetchzip {
+    url = "http://software.sil.org/downloads/r/gentium/GentiumPlus-${finalAttrs.version}.zip";
+    hash = "sha256-gpVOtmF4Kp3y1Rm00c4o3WQEskO7mY1Z5SVaYHI0hzg=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 *.ttf -t $out/share/fonts/truetype
+    install -Dm644 FONTLOG.txt README.txt -t $out/share/doc/${finalAttrs.pname}-${finalAttrs.version}
+    cp -r documentation $out/share/doc/${finalAttrs.pname}-${finalAttrs.version}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://software.sil.org/gentium/";
+    description = "High-quality typeface family for Latin, Cyrillic, and Greek";
+    longDescription = ''
+      Gentium is a typeface family designed to enable the diverse ethnic groups
+      around the world who use the Latin, Cyrillic and Greek scripts to produce
+      readable, high-quality publications. It supports a wide range of Latin and
+      Cyrillic-based alphabets.
+
+      The design is intended to be highly readable, reasonably compact, and
+      visually attractive. The additional ‘extended’ Latin letters are designed
+      to naturally harmonize with the traditional 26 ones. Diacritics are
+      treated with careful thought and attention to their use. Gentium Plus also
+      supports both polytonic and monotonic Greek.
+
+      This package contains the regular and italic styles for the Gentium Plus
+      font family, along with documentation.
+    '';
+    downloadPage = "https://software.sil.org/gentium/download/";
+    maintainers = with lib.maintainers; [
+      raskin
+      rycee
+    ];
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/ge/gentium/package.nix b/pkgs/by-name/ge/gentium/package.nix
deleted file mode 100644
index 4bb7d543e222..000000000000
--- a/pkgs/by-name/ge/gentium/package.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchzip,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "gentium";
-  version = "6.200";
-
-  src = fetchzip {
-    url = "http://software.sil.org/downloads/r/gentium/GentiumPlus-${finalAttrs.version}.zip";
-    hash = "sha256-gpVOtmF4Kp3y1Rm00c4o3WQEskO7mY1Z5SVaYHI0hzg=";
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 *.ttf -t $out/share/fonts/truetype
-    install -Dm644 FONTLOG.txt README.txt -t $out/share/doc/${finalAttrs.pname}-${finalAttrs.version}
-    cp -r documentation $out/share/doc/${finalAttrs.pname}-${finalAttrs.version}
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://software.sil.org/gentium/";
-    description = "High-quality typeface family for Latin, Cyrillic, and Greek";
-    longDescription = ''
-      Gentium is a typeface family designed to enable the diverse ethnic groups
-      around the world who use the Latin, Cyrillic and Greek scripts to produce
-      readable, high-quality publications. It supports a wide range of Latin and
-      Cyrillic-based alphabets.
-
-      The design is intended to be highly readable, reasonably compact, and
-      visually attractive. The additional ‘extended’ Latin letters are designed
-      to naturally harmonize with the traditional 26 ones. Diacritics are
-      treated with careful thought and attention to their use. Gentium Plus also
-      supports both polytonic and monotonic Greek.
-
-      This package contains the regular and italic styles for the Gentium Plus
-      font family, along with documentation.
-    '';
-    downloadPage = "https://software.sil.org/gentium/download/";
-    maintainers = with lib.maintainers; [
-      raskin
-      rycee
-    ];
-    license = lib.licenses.ofl;
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/by-name/ho/hottext/package.nix b/pkgs/by-name/ho/hottext/package.nix
index 91e38a608a31..7bdcaa578201 100644
--- a/pkgs/by-name/ho/hottext/package.nix
+++ b/pkgs/by-name/ho/hottext/package.nix
@@ -2,7 +2,7 @@
   lib,
   buildNimPackage,
   fetchFromSourcehut,
-  gentium,
+  gentium-plus,
   makeDesktopItem,
 }:
 
@@ -19,7 +19,7 @@ buildNimPackage (finalAttrs: {
 
   lockFile = ./lock.json;
 
-  HOTTEXT_FONT_PATH = "${gentium}/share/fonts/truetype/GentiumPlus-Regular.ttf";
+  HOTTEXT_FONT_PATH = "${gentium-plus}/share/fonts/truetype/GentiumPlus-Regular.ttf";
 
   desktopItem = makeDesktopItem {
     categories = [ "Utility" ];
diff --git a/pkgs/by-name/si/sile/package.nix b/pkgs/by-name/si/sile/package.nix
index 5c1e5d620656..6ea63089511b 100644
--- a/pkgs/by-name/si/sile/package.nix
+++ b/pkgs/by-name/si/sile/package.nix
@@ -20,7 +20,7 @@
   libiconv,
   # FONTCONFIG_FILE
   makeFontsConf,
-  gentium,
+  gentium-plus,
 
   # passthru.tests
   runCommand,
@@ -100,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   FONTCONFIG_FILE = makeFontsConf {
     fontDirectories = [
-      gentium
+      gentium-plus
     ];
   };
   strictDeps = true;
