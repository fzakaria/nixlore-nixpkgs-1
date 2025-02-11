From: "KSJ2000" <katsho123@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flac: modernize derivation
Date: Tue, 11 Feb 2025 16:41:24 +0000
Message-ID: <381219.patch.233cd3ff59f2@nixpkgs.nixlore.dev>
In-Reply-To: <381219@nixpkgs.nixlore.dev>
References: <381219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381219/commits/233cd3ff59f289c569a8e5335cb2aba8da0765b8
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flac/package.nix   | 58 +++++++++++++++++-------------
 pkgs/by-name/fl/flac/package.patch | 12 +++++++
 2 files changed, 46 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/by-name/fl/flac/package.patch

diff --git a/pkgs/by-name/fl/flac/package.nix b/pkgs/by-name/fl/flac/package.nix
index 652cea854a8b..7c5bd5c6fc44 100644
--- a/pkgs/by-name/fl/flac/package.nix
+++ b/pkgs/by-name/fl/flac/package.nix
@@ -1,41 +1,39 @@
 {
-  lib,
-  stdenv,
-  fetchFromGitHub,
   cmake,
-  pandoc,
-  pkg-config,
   doxygen,
+  fetchFromGitHub,
   graphviz,
+  lib,
   libogg,
+  nix-update-script,
+  pandoc,
+  pkg-config,
+  stdenv,
+  versionCheckHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "flac";
   version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "xiph";
     repo = "flac";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-B6XRai5UOAtY/7JXNbI3YuBgazi1Xd2ZOs6vvLq9LIs=";
   };
 
   nativeBuildInputs = [
     cmake
-    pandoc
-    pkg-config
     doxygen
     graphviz
+    pandoc
+    pkg-config
   ];
 
-  buildInputs = [
-    libogg
-  ];
+  buildInputs = [ libogg ];
 
-  cmakeFlags = lib.optionals (!stdenv.hostPlatform.isStatic) [
-    "-DBUILD_SHARED_LIBS=ON"
-  ];
+  cmakeFlags = lib.optionals (!stdenv.hostPlatform.isStatic) [ "-DBUILD_SHARED_LIBS=ON" ];
 
   CFLAGS = [
     "-O3"
@@ -43,23 +41,35 @@ stdenv.mkDerivation rec {
   ];
   CXXFLAGS = [ "-O3" ];
 
-  # doCheck = true; # takes lots of time
+  patches = [ ./package.patch ];
+  doCheck = true;
 
   outputs = [
     "bin"
     "dev"
-    "out"
-    "man"
     "doc"
+    "man"
+    "out"
   ];
 
-  meta = with lib; {
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     homepage = "https://xiph.org/flac/";
     description = "Library and tools for encoding and decoding the FLAC lossless audio file format";
-    changelog = "https://xiph.org/flac/changelog.html";
+    changelog = "https://github.com/xiph/flac/releases/tag/${finalAttrs.version}";
     mainProgram = "flac";
-    platforms = platforms.all;
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ ruuda ];
+    platforms = lib.platforms.all;
+    license = with lib.licenses; [
+      bsd3
+      fdl13Plus
+      gpl2Plus
+      lgpl21Plus
+    ];
+    maintainers = with lib.maintainers; [ ruuda ];
   };
-}
+})
diff --git a/pkgs/by-name/fl/flac/package.patch b/pkgs/by-name/fl/flac/package.patch
new file mode 100644
index 000000000000..5f146dab682e
--- /dev/null
+++ b/pkgs/by-name/fl/flac/package.patch
@@ -0,0 +1,12 @@
+diff --git a/test/test_replaygain.sh b/test/test_replaygain.sh
+index 11fb77dc..b5dea14c 100755
+--- a/test/test_replaygain.sh
++++ b/test/test_replaygain.sh
+@@ -140,7 +140,4 @@ for ACTION in $REPLAYGAIN_FREQ ; do
+   done
+ done
+
+-
+-rm -f $testdir/out.flac $testdir/out.meta
+-
+ exit 0
