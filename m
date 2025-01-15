From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] notepad-next: migrate to by-name
Date: Wed, 15 Jan 2025 13:49:57 +0000
Message-ID: <374066.patch.e3b93c1fb2f0@nixpkgs.nixlore.dev>
In-Reply-To: <374066@nixpkgs.nixlore.dev>
References: <374066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374066/commits/e3b93c1fb2f0cb53c074ee56715bff40de94dfeb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/notepad-next/default.nix          | 49 -------------------
 pkgs/by-name/no/notepad-next/package.nix      | 49 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 49 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/applications/editors/notepad-next/default.nix
 create mode 100644 pkgs/by-name/no/notepad-next/package.nix

diff --git a/pkgs/applications/editors/notepad-next/default.nix b/pkgs/applications/editors/notepad-next/default.nix
deleted file mode 100644
index 09a761e24f14..000000000000
--- a/pkgs/applications/editors/notepad-next/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  qt5,
-  stdenv,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "notepad-next";
-  version = "0.10";
-
-  src = fetchFromGitHub {
-    owner = "dail8859";
-    repo = "NotepadNext";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-DpqFu7Nt7l1rmQoJ7aQnFEGPxo8NDrowHxmyLdKIX4A=";
-    # External dependencies - https://github.com/dail8859/NotepadNext/issues/135
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    qt5.qmake
-    qt5.qttools
-    qt5.wrapQtAppsHook
-  ];
-  buildInputs = [ qt5.qtx11extras ];
-
-  qmakeFlags = [
-    "PREFIX=${placeholder "out"}"
-    "src/NotepadNext.pro"
-  ];
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mv $out/bin $out/Applications
-    rm -fr $out/share
-    mkdir -p $out/bin
-    ln -s $out/Applications/NotepadNext.app/Contents/MacOS/NotepadNext $out/bin/NotepadNext
-  '';
-
-  meta = {
-    homepage = "https://github.com/dail8859/NotepadNext";
-    description = "Cross-platform, reimplementation of Notepad++";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ sebtm ];
-    broken = stdenv.hostPlatform.isAarch64;
-    mainProgram = "NotepadNext";
-  };
-})
diff --git a/pkgs/by-name/no/notepad-next/package.nix b/pkgs/by-name/no/notepad-next/package.nix
new file mode 100644
index 000000000000..09a761e24f14
--- /dev/null
+++ b/pkgs/by-name/no/notepad-next/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  fetchFromGitHub,
+  qt5,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "notepad-next";
+  version = "0.10";
+
+  src = fetchFromGitHub {
+    owner = "dail8859";
+    repo = "NotepadNext";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DpqFu7Nt7l1rmQoJ7aQnFEGPxo8NDrowHxmyLdKIX4A=";
+    # External dependencies - https://github.com/dail8859/NotepadNext/issues/135
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    qt5.qmake
+    qt5.qttools
+    qt5.wrapQtAppsHook
+  ];
+  buildInputs = [ qt5.qtx11extras ];
+
+  qmakeFlags = [
+    "PREFIX=${placeholder "out"}"
+    "src/NotepadNext.pro"
+  ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mv $out/bin $out/Applications
+    rm -fr $out/share
+    mkdir -p $out/bin
+    ln -s $out/Applications/NotepadNext.app/Contents/MacOS/NotepadNext $out/bin/NotepadNext
+  '';
+
+  meta = {
+    homepage = "https://github.com/dail8859/NotepadNext";
+    description = "Cross-platform, reimplementation of Notepad++";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ sebtm ];
+    broken = stdenv.hostPlatform.isAarch64;
+    mainProgram = "NotepadNext";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7fb716cb1302..0da164a18681 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14670,8 +14670,6 @@ with pkgs;
 
   ncdu_1 = callPackage ../tools/misc/ncdu/1.nix { };
 
-  notepad-next = callPackage ../applications/editors/notepad-next { };
-
   notepadqq = libsForQt5.callPackage ../applications/editors/notepadqq { };
 
   notmuch = callPackage ../applications/networking/mailreaders/notmuch {
