From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <koopac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Fixes for compilation (desktop install still fails)
Date: Sun, 10 Nov 2024 22:57:49 +0000
Message-ID: <355089.patch.68f558bde2d4@nixpkgs.nixlore.dev>
In-Reply-To: <355089@nixpkgs.nixlore.dev>
References: <355089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355089/commits/68f558bde2d4942df838b76fa30d5e98a20f9da2
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/rstudio/default.nix      | 14 +++++++++++---
 .../editors/rstudio/use-system-node.patch          |  2 +-
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
index bd46a9d95d62..6548b2d7799d 100644
--- a/pkgs/applications/editors/rstudio/default.nix
+++ b/pkgs/applications/editors/rstudio/default.nix
@@ -120,11 +120,13 @@ in
       "-DQUARTO_ENABLED=TRUE"
       "-DPANDOC_VERSION=${pandoc.version}"
       "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}/lib/rstudio"
+      "-DOS_RELEASE_PRETTY_NAME=nixpkgs"
     ] ++ lib.optionals (!server) [
       "-DQT_QMAKE_EXECUTABLE=${qmake}/bin/qmake"
     ];
 
-    # Hack RStudio to only use the input R and provided libclang.
+
+  # Hack RStudio to only use the input R and provided libclang.
     patches = [
       ./r-location.patch
       ./clang-location.patch
@@ -151,11 +153,15 @@ in
 
       substituteInPlace src/cpp/session/CMakeLists.txt \
         --replace-fail '@pandoc@' ${pandoc} \
-        --replace-fail '@quarto@' ${quarto}
+        --replace-fail '@quarto@' ${quarto} \
+        --replace-fail \$\{CMAKE_CURRENT_SOURCE_DIR\}/../../gwt/lib/quarto ${quartoSrc}
 
       substituteInPlace src/cpp/session/include/session/SessionConstants.hpp \
         --replace-fail '@pandoc@' ${pandoc}/bin \
         --replace-fail '@quarto@' ${quarto}
+
+      substituteInPlace package/linux/CMakeLists.txt \
+        --replace-fail 'elseif(RSTUDIO_ELECTRON)' 'else()'
     '';
 
     hunspellDictionaries = lib.filter lib.isDerivation (lib.unique (lib.attrValues hunspellDicts));
@@ -180,7 +186,9 @@ in
 
       # As of Cranberry Hibiscus, node 20.15.1 is used for runtime
       # node_20 can be used for build.
-      mkdir -p dependencies/common/node/20.15.1
+      # And now the folder name needs the suffix -patched. More info:
+      # https://github.com/rstudio/rstudio/commit/bde8d20a9426c45ced6fde2557d75fb94ab5724e
+      mkdir -p dependencies/common/node/20.15.1-patched
 
       mkdir -p dependencies/pandoc/${pandoc.version}
       cp ${pandoc}/bin/pandoc dependencies/pandoc/${pandoc.version}/pandoc
diff --git a/pkgs/applications/editors/rstudio/use-system-node.patch b/pkgs/applications/editors/rstudio/use-system-node.patch
index 5b84ba28d286..717cd0f11a74 100644
--- a/pkgs/applications/editors/rstudio/use-system-node.patch
+++ b/pkgs/applications/editors/rstudio/use-system-node.patch
@@ -17,7 +17,7 @@ index 34f3fc3..b7c47eb 100644
 +++ b/src/gwt/build.xml
 @@ -87,29 +87,7 @@
     <!-- ensure version matches RSTUDIO_NODE_VERSION -->
-    <property name="node.version" value="20.14.0"/>
+    <property name="node.version" value="20.15.1"/>
     <property name="node.dir" value="../../dependencies/common/node/${node.version}"/>
 -   <!-- use yarn from system but will prefer yarn from dependencies if available -->
 -   <condition property="yarn.bin" value="yarn">
