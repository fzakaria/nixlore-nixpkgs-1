From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] texstudio: move to by-name
Date: Fri, 21 Feb 2025 16:16:00 +0000
Message-ID: <383984.patch.a5057d655d2d@nixpkgs.nixlore.dev>
In-Reply-To: <383984@nixpkgs.nixlore.dev>
References: <383984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383984/commits/a5057d655d2dde17b2a2e0029de57879b3a3c0a6
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/texstudio/default.nix             | 73 -------------------
 pkgs/by-name/te/texstudio/package.nix         | 67 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 67 insertions(+), 75 deletions(-)
 delete mode 100644 pkgs/applications/editors/texstudio/default.nix
 create mode 100644 pkgs/by-name/te/texstudio/package.nix

diff --git a/pkgs/applications/editors/texstudio/default.nix b/pkgs/applications/editors/texstudio/default.nix
deleted file mode 100644
index 6cd7a2dbd78c..000000000000
--- a/pkgs/applications/editors/texstudio/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  qtbase,
-  qttools,
-  qtsvg,
-  qt5compat,
-  quazip,
-  qtwayland,
-  hunspell,
-  wrapQtAppsHook,
-  poppler,
-  zlib,
-  pkg-config,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "texstudio";
-  version = "4.8.6";
-
-  src = fetchFromGitHub {
-    owner = "texstudio-org";
-    repo = "texstudio";
-    rev = finalAttrs.version;
-    hash = "sha256-PvxzG4VPhCmwc/Kh5g85fV/Mc7ih08pt/zUNBgldZiI=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-    pkg-config
-  ];
-  buildInputs =
-    [
-      hunspell
-      poppler
-      qt5compat
-      qtbase
-      qtsvg
-      qttools
-      quazip
-      zlib
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      qtwayland
-    ];
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p "$out/Applications"
-    mv "$out/bin/texstudio.app" "$out/Applications"
-    rm -d "$out/bin"
-  '';
-
-  meta = with lib; {
-    description = "TeX and LaTeX editor";
-    longDescription = ''
-      Fork of TeXMaker, this editor is a full fledged IDE for
-      LaTeX editing with completion, structure viewer, preview,
-      spell checking and support of any compilation chain.
-    '';
-    homepage = "https://texstudio.org";
-    changelog = "https://github.com/texstudio-org/texstudio/blob/${finalAttrs.version}/utilities/manual/source/CHANGELOG.md";
-    license = licenses.gpl2Plus;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [
-      ajs124
-      cfouche
-    ];
-    mainProgram = "texstudio";
-  };
-})
diff --git a/pkgs/by-name/te/texstudio/package.nix b/pkgs/by-name/te/texstudio/package.nix
new file mode 100644
index 000000000000..8c87594998a0
--- /dev/null
+++ b/pkgs/by-name/te/texstudio/package.nix
@@ -0,0 +1,67 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+  qt6Packages,
+  hunspell,
+  zlib,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "texstudio";
+  version = "4.8.6";
+
+  src = fetchFromGitHub {
+    owner = "texstudio-org";
+    repo = "texstudio";
+    rev = finalAttrs.version;
+    hash = "sha256-PvxzG4VPhCmwc/Kh5g85fV/Mc7ih08pt/zUNBgldZiI=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+    pkg-config
+  ];
+  buildInputs =
+    [
+      hunspell
+      qt6.qt5compat
+      qt6.qtbase
+      qt6.qtsvg
+      qt6.qttools
+      qt6Packages.poppler
+      qt6Packages.quazip
+      zlib
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      qt6.qtwayland
+    ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p "$out/Applications"
+    mv "$out/bin/texstudio.app" "$out/Applications"
+    rm -d "$out/bin"
+  '';
+
+  meta = with lib; {
+    description = "TeX and LaTeX editor";
+    longDescription = ''
+      Fork of TeXMaker, this editor is a full fledged IDE for
+      LaTeX editing with completion, structure viewer, preview,
+      spell checking and support of any compilation chain.
+    '';
+    homepage = "https://texstudio.org";
+    changelog = "https://github.com/texstudio-org/texstudio/blob/${finalAttrs.version}/utilities/manual/source/CHANGELOG.md";
+    license = licenses.gpl2Plus;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [
+      ajs124
+      cfouche
+    ];
+    mainProgram = "texstudio";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0d62daa57645..78b5fcbfd3a2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5095,8 +5095,6 @@ with pkgs;
 
   texmaker = qt6Packages.callPackage ../applications/editors/texmaker { };
 
-  texstudio = qt6Packages.callPackage ../applications/editors/texstudio { };
-
   textadept = libsForQt5.callPackage ../applications/editors/textadept { };
 
   texworks = qt6Packages.callPackage ../applications/editors/texworks { };
