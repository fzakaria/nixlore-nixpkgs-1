From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scheherazade: move to pkgs/by-name
Date: Sun, 05 Jan 2025 15:48:37 +0000
Message-ID: <371162.patch.8c65d9640df5@nixpkgs.nixlore.dev>
In-Reply-To: <371162@nixpkgs.nixlore.dev>
References: <371162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371162/commits/8c65d9640df54698b32cde84d016100f86d94be8
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scheherazade/package.nix | 62 ++++++++++++++++++++++++
 pkgs/data/fonts/scheherazade/default.nix | 62 ------------------------
 pkgs/top-level/all-packages.nix          |  6 +--
 3 files changed, 65 insertions(+), 65 deletions(-)
 create mode 100644 pkgs/by-name/sc/scheherazade/package.nix
 delete mode 100644 pkgs/data/fonts/scheherazade/default.nix

diff --git a/pkgs/by-name/sc/scheherazade/package.nix b/pkgs/by-name/sc/scheherazade/package.nix
new file mode 100644
index 000000000000..9c40b1a2d3e5
--- /dev/null
+++ b/pkgs/by-name/sc/scheherazade/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  version ? "2.100",
+}:
+
+let
+  new = lib.versionAtLeast version "3.000";
+  hash =
+    {
+      "2.100" = "sha256-d2UyOOOnmE1afCwyIrM1bL3lQC7XRwh03hzetk/4V30=";
+      "3.300" = "sha256-LaaA6DWAE2dcwVVX4go9cJaiuwI6efYbPk82ym3W3IY=";
+      "4.000" = "sha256-FhgHlHCfojIl3Y11EDYhNTmLYwQ60OrwnA9nbZbZGJE=";
+      "4.300" = "sha256-djUZyBJaX6cFG4SYn+HIldNhRQ4Hg+Jt3uDfYzo9H5o=";
+    }
+    ."${version}";
+  pname = "scheherazade${lib.optionalString new "-new"}";
+in
+stdenvNoCC.mkDerivation rec {
+  inherit pname version;
+
+  src = fetchzip {
+    url = "http://software.sil.org/downloads/r/scheherazade/Scheherazade${lib.optionalString new "New"}-${version}.zip";
+    inherit hash;
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 *.ttf -t $out/share/fonts/truetype
+    install -Dm644 FONTLOG.txt README.txt -t $out/share/doc
+    cp -r documentation $out/share/doc/
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://software.sil.org/scheherazade/";
+    description = "Font designed in a similar style to traditional Naskh typefaces";
+    longDescription = ''
+
+      Scheherazade${lib.optionalString new " New"}, named after the heroine of
+      the classic Arabian Nights tale, is designed in a similar style to
+      traditional typefaces such as Monotype Naskh, extended to cover the
+      Unicode Arabic repertoire through Unicode ${if new then "14.0" else "8.0"}.
+
+      Scheherazade provides a “simplified” rendering of Arabic script, using
+      basic connecting glyphs but not including a wide variety of additional
+      ligatures or contextual alternates (only the required lam-alef
+      ligatures). This simplified style is often preferred for clarity,
+      especially in non-Arabic languages, but may not be considered appropriate
+      in situations where a more elaborate style of calligraphy is preferred.
+
+      This package contains the regular and bold styles for the Scheherazade
+      font family, along with documentation.
+    '';
+    downloadPage = "https://software.sil.org/scheherazade/download/";
+    license = licenses.ofl;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/data/fonts/scheherazade/default.nix b/pkgs/data/fonts/scheherazade/default.nix
deleted file mode 100644
index 20381b9ad63d..000000000000
--- a/pkgs/data/fonts/scheherazade/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchzip,
-  version ? "4.300",
-}:
-
-let
-  new = lib.versionAtLeast version "3.000";
-  hash =
-    {
-      "2.100" = "sha256-d2UyOOOnmE1afCwyIrM1bL3lQC7XRwh03hzetk/4V30=";
-      "3.300" = "sha256-LaaA6DWAE2dcwVVX4go9cJaiuwI6efYbPk82ym3W3IY=";
-      "4.000" = "sha256-FhgHlHCfojIl3Y11EDYhNTmLYwQ60OrwnA9nbZbZGJE=";
-      "4.300" = "sha256-djUZyBJaX6cFG4SYn+HIldNhRQ4Hg+Jt3uDfYzo9H5o=";
-    }
-    ."${version}";
-  pname = "scheherazade${lib.optionalString new "-new"}";
-in
-stdenvNoCC.mkDerivation rec {
-  inherit pname version;
-
-  src = fetchzip {
-    url = "http://software.sil.org/downloads/r/scheherazade/Scheherazade${lib.optionalString new "New"}-${version}.zip";
-    inherit hash;
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 *.ttf -t $out/share/fonts/truetype
-    install -Dm644 FONTLOG.txt README.txt -t $out/share/doc
-    cp -r documentation $out/share/doc/
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "https://software.sil.org/scheherazade/";
-    description = "Font designed in a similar style to traditional Naskh typefaces";
-    longDescription = ''
-
-      Scheherazade${lib.optionalString new " New"}, named after the heroine of
-      the classic Arabian Nights tale, is designed in a similar style to
-      traditional typefaces such as Monotype Naskh, extended to cover the
-      Unicode Arabic repertoire through Unicode ${if new then "14.0" else "8.0"}.
-
-      Scheherazade provides a “simplified” rendering of Arabic script, using
-      basic connecting glyphs but not including a wide variety of additional
-      ligatures or contextual alternates (only the required lam-alef
-      ligatures). This simplified style is often preferred for clarity,
-      especially in non-Arabic languages, but may not be considered appropriate
-      in situations where a more elaborate style of calligraphy is preferred.
-
-      This package contains the regular and bold styles for the Scheherazade
-      font family, along with documentation.
-    '';
-    downloadPage = "https://software.sil.org/scheherazade/download/";
-    license = licenses.ofl;
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c1246415e951..9b707e70afc3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12879,9 +12879,9 @@ with pkgs;
 
   sierra-breeze-enhanced = libsForQt5.callPackage ../data/themes/kwin-decorations/sierra-breeze-enhanced { useQt5 = true; };
 
-  scheherazade = callPackage ../data/fonts/scheherazade { version = "2.100"; };
-
-  scheherazade-new = callPackage ../data/fonts/scheherazade { };
+  scheherazade-new = scheherazade.override {
+    version = "4.300";
+  };
 
   starship = callPackage ../tools/misc/starship {
     inherit (darwin.apple_sdk.frameworks) Security Foundation Cocoa;
