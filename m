From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dart.metadata_god: init
Date: Sat, 30 Nov 2024 05:14:05 +0000
Message-ID: <360306.patch.dd0f9811e0f5@nixpkgs.nixlore.dev>
In-Reply-To: <360306@nixpkgs.nixlore.dev>
References: <360306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360306/commits/dd0f9811e0f5a797afb8b6701ad404c87bc63445
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dart/package-source-builders/default.nix  |  1 +
 .../metadata_god/default.nix                  | 44 +++++++++++++++++++
 .../metadata_god/metadata_god.patch           | 33 ++++++++++++++
 3 files changed, 78 insertions(+)
 create mode 100644 pkgs/development/compilers/dart/package-source-builders/metadata_god/default.nix
 create mode 100644 pkgs/development/compilers/dart/package-source-builders/metadata_god/metadata_god.patch

diff --git a/pkgs/development/compilers/dart/package-source-builders/default.nix b/pkgs/development/compilers/dart/package-source-builders/default.nix
index f07195160d43..bdd140b66535 100644
--- a/pkgs/development/compilers/dart/package-source-builders/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/default.nix
@@ -8,6 +8,7 @@
   handy_window = callPackage ./handy-window { };
   matrix = callPackage ./matrix { };
   media_kit_libs_linux = callPackage ./media_kit_libs_linux { };
+  metadata_god = callPackage ./metadata_god { };
   olm = callPackage ./olm { };
   pdfrx = callPackage ./pdfrx { };
   printing = callPackage ./printing { };
diff --git a/pkgs/development/compilers/dart/package-source-builders/metadata_god/default.nix b/pkgs/development/compilers/dart/package-source-builders/metadata_god/default.nix
new file mode 100644
index 000000000000..0fed9828b5f8
--- /dev/null
+++ b/pkgs/development/compilers/dart/package-source-builders/metadata_god/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  replaceVars,
+}:
+
+{ version, src, ... }:
+
+let
+  inherit (stdenv.hostPlatform) system;
+  selectSystem =
+    attrs: attrs.${system} or (throw "metadata_god: ${stdenv.hostPlatform.system} is not supported");
+  suffix = selectSystem {
+    x86_64-linux = "linux-x64";
+    aarch64-linux = "linux-arm64";
+  };
+  metadata_god = fetchzip {
+    url = "https://github.com/KRTirtho/frb_plugins/releases/download/metadata_god-v0.5.3/linux.tar.gz";
+    hash = "sha256-ZR/q1dF8w4Yab6dRRiS5ZCChVnoecFUrtGiHXGlll9A=";
+    stripRoot = false;
+  };
+in
+stdenv.mkDerivation {
+  pname = "metadata_god";
+  inherit version src;
+  inherit (src) passthru;
+
+  patches = [
+    (replaceVars ./metadata_god.patch {
+      output_lib = "${metadata_god}/${suffix}/libmetadata_god.so";
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r . $out
+
+    runHook postInstall
+  '';
+
+  meta.sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+}
diff --git a/pkgs/development/compilers/dart/package-source-builders/metadata_god/metadata_god.patch b/pkgs/development/compilers/dart/package-source-builders/metadata_god/metadata_god.patch
new file mode 100644
index 000000000000..230be8693e5b
--- /dev/null
+++ b/pkgs/development/compilers/dart/package-source-builders/metadata_god/metadata_god.patch
@@ -0,0 +1,33 @@
+--- old/linux/CMakeLists.txt	2024-11-30 12:48:42.346266052 +0000
++++ new/linux/CMakeLists.txt	2024-11-30 12:50:45.495928529 +0000
+@@ -9,29 +9,10 @@
+ set(PROJECT_NAME "metadata_god")
+ project(${PROJECT_NAME} LANGUAGES CXX)
+ 
+-# Download the binaries if they are not already present.
+-set(LibRoot "${CMAKE_CURRENT_SOURCE_DIR}/${LibraryVersion}")
+-set(ArchivePath "${LibRoot}.tar.gz")
+-if(NOT EXISTS ${ArchivePath})
+-  file(DOWNLOAD
+-    "https://github.com/KRTirtho/metadata_god/releases/download/${LibraryVersion}/other.tar.gz"
+-    ${ArchivePath}
+-    TLS_VERIFY ON
+-  )
+-endif()
+-
+-# Extract the binaries, overriding any already present.
+-file(REMOVE_RECURSE ${LibRoot})
+-file(MAKE_DIRECTORY ${LibRoot})
+-execute_process(
+-  COMMAND ${CMAKE_COMMAND} -E tar xzf ${ArchivePath}
+-  WORKING_DIRECTORY ${LibRoot}
+-)
+-
+ # List of absolute paths to libraries that should be bundled with the plugin.
+ # This list could contain prebuilt libraries, or libraries created by an
+ # external build triggered from this build file.
+ set(metadata_god_bundled_libraries
+-  "${LibRoot}/${FLUTTER_TARGET_PLATFORM}/libmetadata_god.so"
++  @output_lib@
+   PARENT_SCOPE
+ )
