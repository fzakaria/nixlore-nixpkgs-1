From: "HackerNCoder" <hackerncoder@encryptionin.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] megasync: 5.5.0.0 -> 5.6.1.0
Date: Tue, 29 Oct 2024 18:57:52 +0000
Message-ID: <352162.patch.6982710bb21a@nixpkgs.nixlore.dev>
In-Reply-To: <352162@nixpkgs.nixlore.dev>
References: <352162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352162/commits/6982710bb21a84d9b37ea5760050245950a64d95
X-GitHub-Login: hackerncoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As stated, the DesignTokensImporter submodule cannot be fetched, so I only check
out the megasdk submodule.

The get_clang_format fails, so copy it from local
---
 pkgs/applications/misc/megasync/default.nix   | 27 ++++++++++++++-----
 .../megasync/dont-fetch-clang-format.patch    | 10 +++++++
 2 files changed, 31 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/applications/misc/megasync/dont-fetch-clang-format.patch

diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
index a66581fb334c..b0e80a4b5a41 100644
--- a/pkgs/applications/misc/megasync/default.nix
+++ b/pkgs/applications/misc/megasync/default.nix
@@ -1,12 +1,12 @@
 {
   lib,
   stdenv,
-  fetchpatch,
   c-ares,
   cmake,
   cryptopp,
   curl,
   fetchFromGitHub,
+  fetchpatch,
   ffmpeg,
   hicolor-icon-theme,
   icu,
@@ -36,14 +36,28 @@
 }:
 mkDerivation rec {
   pname = "megasync";
-  version = "5.5.0.0";
+  version = "5.6.1.0";
 
-  src = fetchFromGitHub {
+  src = fetchFromGitHub rec {
     owner = "meganz";
     repo = "MEGAsync";
     rev = "v${version}_Linux";
-    hash = "sha256-f+FZdMMdGZvYvJZ0xTUuO9zk0/VHFAISvM2cW0zwfaE=";
-    fetchSubmodules = true;
+    hash = "sha256-EjXmx+beYH3J60RidkEbZHFS5ZAOpJKmNC+WCIM84RA=";
+    fetchSubmodules = false; # DesignTokensImporter cannot be fetched, see #1010 in github:meganz/megasync
+    leaveDotGit = true;
+    postFetch = ''
+      cd $out
+
+      git remote add origin $url
+      git fetch origin
+      git clean -fdx
+      git checkout ${rev}
+      git submodule update --init src/MEGASync/mega
+
+      cp src/MEGASync/mega/.clang-format .clang-format
+
+      rm -rf .git
+    ''; # Why so complicated, I just want a single submodule
   };
 
   nativeBuildInputs = [
@@ -91,6 +105,7 @@ mkDerivation rec {
       hash = "sha256-11XWctv1veUEguc9Xvz2hMYw26CaCwu6M4hyA+5r81U=";
     })
     ./megasync-fix-cmake-install-bindir.patch
+    ./dont-fetch-clang-format.patch
   ];
 
   postPatch = ''
@@ -103,9 +118,9 @@ mkDerivation rec {
   enableParallelBuilding = true;
 
   cmakeFlags = [
-    "-DCMAKE_MODULE_PATH:PATH=${src}/src/MEGASync/mega/contrib/cmake/modules/packages"
     (lib.cmakeBool "USE_PDFIUM" false) # PDFIUM is not in nixpkgs
     (lib.cmakeBool "USE_FREEIMAGE" false) # freeimage is insecure
+    (lib.cmakeBool "ENABLE_DESIGN_TOKENS_IMPORTER" false) # cannot be fetched
   ];
 
   meta = with lib; {
diff --git a/pkgs/applications/misc/megasync/dont-fetch-clang-format.patch b/pkgs/applications/misc/megasync/dont-fetch-clang-format.patch
new file mode 100644
index 000000000000..ae76fbdcf5e2
--- /dev/null
+++ b/pkgs/applications/misc/megasync/dont-fetch-clang-format.patch
@@ -0,0 +1,10 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index b04f57067..0f6e7b163 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -63,5 +63,3 @@ include(desktopapp_configuration)
+ # Load the MEGA targets
+ add_subdirectory(src)
+ 
+-include(get_clang_format)
+-get_clang_format()
