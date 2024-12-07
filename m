From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rstudio: wrap quarto with pandoc instead of patching file paths
Date: Sat, 07 Dec 2024 00:46:14 +0000
Message-ID: <362637.patch.eddc8ac193e2@nixpkgs.nixlore.dev>
In-Reply-To: <362637@nixpkgs.nixlore.dev>
References: <362637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362637/commits/eddc8ac193e2028aee2f203ed20dbc3e4430ea98
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/rstudio/default.nix | 15 +++---
 .../dont-assume-pandoc-in-quarto.patch        | 48 -------------------
 2 files changed, 9 insertions(+), 54 deletions(-)
 delete mode 100644 pkgs/applications/editors/rstudio/dont-assume-pandoc-in-quarto.patch

diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
index 858a38cf5ee7..c44bde8d99f3 100644
--- a/pkgs/applications/editors/rstudio/default.nix
+++ b/pkgs/applications/editors/rstudio/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  runCommand,
   fetchzip,
   fetchFromGitHub,
   replaceVars,
@@ -53,6 +54,13 @@ let
     d: !(lib.hasAttr "dictFileName" d && lib.elem d.dictFileName (map (d: d.dictFileName) largeDicts))
   ) hunspellDictionaries;
   dictionaries = largeDicts ++ otherDicts;
+
+  # rstudio assumes quarto bundles pandoc into bin/tools/
+  quartoWrapper = runCommand "quarto-wrapper" { } ''
+    mkdir -p $out/bin/tools
+    ln -s ${lib.getExe quarto} $out/bin/quarto
+    ln -s ${lib.getExe pandoc} $out/bin/tools/pandoc
+  '';
 in
 stdenv.mkDerivation rec {
   pname = "RStudio";
@@ -130,7 +138,6 @@ stdenv.mkDerivation rec {
     ./fix-resources-path.patch
     ./ignore-etc-os-release.patch
     ./dont-yarn-install.patch
-    ./dont-assume-pandoc-in-quarto.patch
     ./boost-1.86.patch
   ];
 
@@ -170,15 +177,11 @@ stdenv.mkDerivation rec {
       done
     done
 
-    ln -s ${quarto} dependencies/quarto
+    ln -s ${quartoWrapper} dependencies/quarto
 
     # version in dependencies/common/install-mathjax
     ln -s ${mathJaxSrc} dependencies/mathjax-27
 
-    # version in CMakeGlobals.txt (PANDOC_VERSION)
-    mkdir -p dependencies/pandoc/2.18
-    ln -s ${lib.getBin pandoc}/bin/* dependencies/pandoc/2.18
-
     # version in CMakeGlobals.txt (RSTUDIO_INSTALLED_NODE_VERSION)
     mkdir -p dependencies/common/node
     ln -s ${nodejs} dependencies/common/node/18.20.3
diff --git a/pkgs/applications/editors/rstudio/dont-assume-pandoc-in-quarto.patch b/pkgs/applications/editors/rstudio/dont-assume-pandoc-in-quarto.patch
deleted file mode 100644
index b86ec4079da2..000000000000
--- a/pkgs/applications/editors/rstudio/dont-assume-pandoc-in-quarto.patch
+++ /dev/null
@@ -1,48 +0,0 @@
-diff --git a/src/cpp/session/CMakeLists.txt b/src/cpp/session/CMakeLists.txt
-index 0202e84..596b9f8 100644
---- a/src/cpp/session/CMakeLists.txt
-+++ b/src/cpp/session/CMakeLists.txt
-@@ -59,11 +59,7 @@ endif()
- 
- 
- # install pandoc
--# - by default, we use quarto + quarto's bundled pandoc
--# - if quarto is not enabled, use pandoc fallback
--if(QUARTO_ENABLED)
--   set(RSTUDIO_DEPENDENCIES_PANDOC_DIR "${RSTUDIO_DEPENDENCIES_QUARTO_DIR}/bin/tools")
--elseif(EXISTS "${RSTUDIO_TOOLS_ROOT}/pandoc/${PANDOC_VERSION}")
-+if(EXISTS "${RSTUDIO_TOOLS_ROOT}/pandoc/${PANDOC_VERSION}")
-    set(RSTUDIO_DEPENDENCIES_PANDOC_DIR "${RSTUDIO_TOOLS_ROOT}/pandoc/${PANDOC_VERSION}")
- else()
-    set(RSTUDIO_DEPENDENCIES_PANDOC_DIR "${RSTUDIO_DEPENDENCIES_DIR}/pandoc/${PANDOC_VERSION}")
-@@ -733,11 +729,10 @@ if(NOT RSTUDIO_SESSION_WIN32 AND NOT RSESSION_ALTERNATE_BUILD)
-                PATTERN ".gitignore"
-                EXCLUDE)
-       endif()
--   else()
--      install(DIRECTORY "${RSTUDIO_DEPENDENCIES_PANDOC_DIR}/"
--              DESTINATION "${RSTUDIO_INSTALL_BIN}/pandoc"
--              USE_SOURCE_PERMISSIONS)
-    endif()
-+   install(DIRECTORY "${RSTUDIO_DEPENDENCIES_PANDOC_DIR}/"
-+           DESTINATION "${RSTUDIO_INSTALL_BIN}/pandoc"
-+           USE_SOURCE_PERMISSIONS)
- 
-    # install embedded packages
-    foreach(PKG ${RSTUDIO_EMBEDDED_PACKAGES})
-diff --git a/src/cpp/session/include/session/SessionConstants.hpp b/src/cpp/session/include/session/SessionConstants.hpp
-index e6aef22..57491ec 100644
---- a/src/cpp/session/include/session/SessionConstants.hpp
-+++ b/src/cpp/session/include/session/SessionConstants.hpp
-@@ -147,11 +147,7 @@
- #define kSessionTmpDirEnvVar       "RS_SESSION_TMP_DIR"
- #define kSessionTmpDir             "rstudio-rsession"
- 
--#ifdef QUARTO_ENABLED
--# define kDefaultPandocPath        "bin/quarto/bin/tools"
--#else
- # define kDefaultPandocPath        "bin/pandoc"
--#endif
- 
- #define kDefaultNodePath           "bin/node"
- #define kDefaultQuartoPath         "bin/quarto"
