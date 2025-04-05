From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] sigil: move to by-name
Date: Sat, 05 Apr 2025 14:22:49 +0000
Message-ID: <396355.patch.f9ed82aea5b3@nixpkgs.nixlore.dev>
In-Reply-To: <396355@nixpkgs.nixlore.dev>
References: <396355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396355/commits/f9ed82aea5b3c507f8ffff4a491ce307eae2bfba
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/sigil/default.nix | 76 ---------------------
 pkgs/by-name/si/sigil/package.nix           | 72 +++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 72 insertions(+), 78 deletions(-)
 delete mode 100644 pkgs/applications/editors/sigil/default.nix
 create mode 100644 pkgs/by-name/si/sigil/package.nix

diff --git a/pkgs/applications/editors/sigil/default.nix b/pkgs/applications/editors/sigil/default.nix
deleted file mode 100644
index 4757585cf576..000000000000
--- a/pkgs/applications/editors/sigil/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  boost,
-  xercesc,
-  qtbase,
-  qttools,
-  qtwebengine,
-  qtsvg,
-  python3Packages,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "sigil";
-  version = "2.4.2";
-
-  src = fetchFromGitHub {
-    repo = "Sigil";
-    owner = "Sigil-Ebook";
-    tag = version;
-    hash = "sha256-/lnSNamLkPLG8tn0w8F0zFyypMUXyMhgxA2WyQFegKw=";
-  };
-
-  pythonPath = with python3Packages; [ lxml ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    boost
-    xercesc
-    qtbase
-    qttools
-    qtwebengine
-    qtsvg
-    python3Packages.lxml
-  ];
-
-  prePatch = ''
-    sed -i '/^QTLIB_DIR=/ d' src/Resource_Files/bash/sigil-sh_install
-  '';
-
-  installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    runHook preInstall
-
-    mkdir -p $out/Applications
-    mv bin/Sigil.app $out/Applications
-    # https://github.com/NixOS/nixpkgs/issues/186653
-    chmod -x $out/Applications/Sigil.app/Contents/lib/*.dylib \
-      $out/Applications/Sigil.app/Contents/polyfills/*.js \
-      $out/Applications/Sigil.app/Contents/python3lib/*.py \
-      $out/Applications/Sigil.app/Contents/hunspell_dictionaries/*.{aff,dic}
-
-    runHook postInstall
-  '';
-
-  preFixup = ''
-    qtWrapperArgs+=(--prefix PYTHONPATH : "$PYTHONPATH")
-  '';
-
-  meta = {
-    description = "Free, open source, multi-platform ebook (ePub) editor";
-    homepage = "https://github.com/Sigil-Ebook/Sigil/";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ prince213 ];
-    platforms = with lib.platforms; linux ++ darwin;
-    mainProgram = "sigil";
-  };
-}
diff --git a/pkgs/by-name/si/sigil/package.nix b/pkgs/by-name/si/sigil/package.nix
new file mode 100644
index 000000000000..0837c0e1aa25
--- /dev/null
+++ b/pkgs/by-name/si/sigil/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  boost,
+  xercesc,
+  python3Packages,
+  qt6,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "sigil";
+  version = "2.4.2";
+
+  src = fetchFromGitHub {
+    repo = "Sigil";
+    owner = "Sigil-Ebook";
+    tag = version;
+    hash = "sha256-/lnSNamLkPLG8tn0w8F0zFyypMUXyMhgxA2WyQFegKw=";
+  };
+
+  pythonPath = with python3Packages; [ lxml ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    boost
+    xercesc
+    qt6.qtbase
+    qt6.qttools
+    qt6.qtwebengine
+    qt6.qtsvg
+    python3Packages.lxml
+  ];
+
+  prePatch = ''
+    sed -i '/^QTLIB_DIR=/ d' src/Resource_Files/bash/sigil-sh_install
+  '';
+
+  installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    mv bin/Sigil.app $out/Applications
+    # https://github.com/NixOS/nixpkgs/issues/186653
+    chmod -x $out/Applications/Sigil.app/Contents/lib/*.dylib \
+      $out/Applications/Sigil.app/Contents/polyfills/*.js \
+      $out/Applications/Sigil.app/Contents/python3lib/*.py \
+      $out/Applications/Sigil.app/Contents/hunspell_dictionaries/*.{aff,dic}
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    qtWrapperArgs+=(--prefix PYTHONPATH : "$PYTHONPATH")
+  '';
+
+  meta = {
+    description = "Free, open source, multi-platform ebook (ePub) editor";
+    homepage = "https://github.com/Sigil-Ebook/Sigil/";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ prince213 ];
+    platforms = with lib.platforms; linux ++ darwin;
+    mainProgram = "sigil";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3ab5698e8162..7fb39428a68e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5174,8 +5174,6 @@ with pkgs;
 
   shiv = with python3Packages; toPythonApplication shiv;
 
-  sigil = qt6.callPackage ../applications/editors/sigil { };
-
   slither-analyzer = with python3Packages; toPythonApplication slither-analyzer;
 
   # aka., pgp-tools
