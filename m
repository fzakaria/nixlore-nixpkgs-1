From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pageedit: move to pkgs/by-name
Date: Mon, 26 May 2025 01:50:33 +0000
Message-ID: <410971.patch.3b3c59b98435@nixpkgs.nixlore.dev>
In-Reply-To: <410971@nixpkgs.nixlore.dev>
References: <410971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410971/commits/3b3c59b9843585f13ea4a3ca47fae8c9436ef1d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/PageEdit/default.nix | 58 -------------------
 pkgs/by-name/pa/pageedit/package.nix          | 55 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 55 insertions(+), 60 deletions(-)
 delete mode 100644 pkgs/applications/office/PageEdit/default.nix
 create mode 100644 pkgs/by-name/pa/pageedit/package.nix

diff --git a/pkgs/applications/office/PageEdit/default.nix b/pkgs/applications/office/PageEdit/default.nix
deleted file mode 100644
index 23d176be189b..000000000000
--- a/pkgs/applications/office/PageEdit/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  qtsvg,
-  qtwebengine,
-  wrapQtAppsHook,
-  qttools,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "pageedit";
-  version = "2.5.0";
-
-  src = fetchFromGitHub {
-    owner = "Sigil-Ebook";
-    repo = "pageedit";
-    tag = finalAttrs.version;
-    hash = "sha256-Tkc8iOH+HG3ULrdUvVdeOzAl0i1R3QFaZ1U/vjCKGjo=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-    qttools
-  ];
-
-  propagatedBuildInputs = [
-    qtsvg
-    qtwebengine
-  ];
-
-  cmakeFlags = [ "-DINSTALL_BUNDLED_DICTS=0" ];
-
-  installPhase =
-    if stdenv.hostPlatform.isDarwin then
-      ''
-        runHook preInstall
-
-        mkdir -p $out/Applications
-        cp -r bin/PageEdit.app $out/Applications
-        makeWrapper $out/Applications/PageEdit.app/Contents/MacOS/PageEdit $out/bin/pageedit
-
-        runHook postInstall
-      ''
-    else
-      null;
-
-  meta = {
-    description = "ePub XHTML Visual Editor";
-    mainProgram = "pageedit";
-    homepage = "https://sigil-ebook.com/pageedit/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.pasqui23 ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/by-name/pa/pageedit/package.nix b/pkgs/by-name/pa/pageedit/package.nix
new file mode 100644
index 000000000000..7ebc9c53ba6f
--- /dev/null
+++ b/pkgs/by-name/pa/pageedit/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt6Packages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pageedit";
+  version = "2.5.0";
+
+  src = fetchFromGitHub {
+    owner = "Sigil-Ebook";
+    repo = "pageedit";
+    tag = finalAttrs.version;
+    hash = "sha256-Tkc8iOH+HG3ULrdUvVdeOzAl0i1R3QFaZ1U/vjCKGjo=";
+  };
+
+  nativeBuildInputs = with qt6Packages; [
+    cmake
+    wrapQtAppsHook
+    qttools
+  ];
+
+  propagatedBuildInputs = with qt6Packages; [
+    qtsvg
+    qtwebengine
+  ];
+
+  cmakeFlags = [ "-DINSTALL_BUNDLED_DICTS=0" ];
+
+  installPhase =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        runHook preInstall
+
+        mkdir -p $out/Applications
+        cp -r bin/PageEdit.app $out/Applications
+        makeWrapper $out/Applications/PageEdit.app/Contents/MacOS/PageEdit $out/bin/pageedit
+
+        runHook postInstall
+      ''
+    else
+      null;
+
+  meta = {
+    description = "ePub XHTML Visual Editor";
+    mainProgram = "pageedit";
+    homepage = "https://sigil-ebook.com/pageedit/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.pasqui23 ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 21affad468e6..7f068aabf77a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4085,8 +4085,6 @@ with pkgs;
 
   padthv1 = libsForQt5.callPackage ../applications/audio/padthv1 { };
 
-  pageedit = qt6Packages.callPackage ../applications/office/PageEdit { };
-
   pagefind = libsForQt5.callPackage ../applications/misc/pagefind { };
 
   pakcs = callPackage ../development/compilers/pakcs { };
