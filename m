From: "Bruno Bzeznik" <Bruno.Bzeznik@univ-grenoble-alpes.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] irods: fix #370452 (irods was broken with avrocpp upgrade)
Date: Mon, 13 Jan 2025 14:35:57 +0000
Message-ID: <373470.patch.c8625e1554dd@nixpkgs.nixlore.dev>
In-Reply-To: <373470@nixpkgs.nixlore.dev>
References: <373470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373470/commits/c8625e1554dde03f5a9261b14f236251f301187a
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/irods/common.nix  |  6 +++---
 pkgs/tools/filesystems/irods/default.nix | 18 ++++++++++++++++--
 pkgs/top-level/all-packages.nix          |  2 +-
 3 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/filesystems/irods/common.nix b/pkgs/tools/filesystems/irods/common.nix
index 9f77802b66ce..12c4129af69d 100644
--- a/pkgs/tools/filesystems/irods/common.nix
+++ b/pkgs/tools/filesystems/irods/common.nix
@@ -26,7 +26,7 @@
   fmt,
   nlohmann_json,
   curl,
-  spdlog_rods,
+  spdlog,
   bison,
   flex,
 }:
@@ -63,7 +63,7 @@
     nanodbc
     fmt
     nlohmann_json
-    spdlog_rods
+    spdlog
     curl
   ];
 
@@ -79,7 +79,7 @@
     "-DIRODS_EXTERNALS_FULLPATH_NANODBC=${nanodbc}"
     "-DIRODS_EXTERNALS_FULLPATH_FMT=${fmt}"
     "-DIRODS_EXTERNALS_FULLPATH_JSON=${nlohmann_json}"
-    "-DIRODS_EXTERNALS_FULLPATH_SPDLOG=${spdlog_rods}"
+    "-DIRODS_EXTERNALS_FULLPATH_SPDLOG=${spdlog}"
     "-DIRODS_LINUX_DISTRIBUTION_NAME=nix"
     "-DIRODS_LINUX_DISTRIBUTION_VERSION_MAJOR=1.0"
     "-DCPACK_GENERATOR=TGZ"
diff --git a/pkgs/tools/filesystems/irods/default.nix b/pkgs/tools/filesystems/irods/default.nix
index e5e6f29e7eb4..a1fbb5d0f134 100644
--- a/pkgs/tools/filesystems/irods/default.nix
+++ b/pkgs/tools/filesystems/irods/default.nix
@@ -30,6 +30,7 @@
   curl,
   bison,
   flex,
+  fetchurl,
 }:
 
 let
@@ -45,9 +46,22 @@ let
         --replace-fail '$'{exec_prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@
     '';
   });
+  avro-cpp_rods = avro-cpp_llvm.overrideAttrs (attrs: {
+    inherit stdenv;
+    version = "1.11.3";
+    src = attrs.src.overrideAttrs rec {
+      outputHash = "sha256-+6JCrvd+yBnQdWH8upN1FyGVbejQyujh8vMAtUszG64=";
+    };
+    patches = [ ];
+    preConfigure = ''
+      substituteInPlace test/SchemaTests.cc --replace "BOOST_CHECKPOINT" "BOOST_TEST_CHECKPOINT"
+      substituteInPlace test/buffertest.cc --replace "BOOST_MESSAGE" "BOOST_TEST_MESSAGE"
+    '';
+  });
 in
 let
-  avro-cpp = avro-cpp_llvm;
+  avro-cpp = avro-cpp_rods;
+  spdlog = spdlog_rods;
   nanodbc = nanodbc_llvm;
 
   common = import ./common.nix {
@@ -79,7 +93,7 @@ let
       fmt
       nlohmann_json
       curl
-      spdlog_rods
+      spdlog
       bison
       flex
       ;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 770d6c409fab..6fe2df67f049 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3728,7 +3728,7 @@ with pkgs;
     boost = boost178.override { inherit stdenv; };
     fmt = fmt_9.override { inherit stdenv; };
     nanodbc_llvm = nanodbc.override { inherit stdenv; };
-    avro-cpp_llvm = avro-cpp.override { inherit stdenv boost; };
+    avro-cpp_llvm = avro-cpp.override { inherit stdenv boost fmt; };
     spdlog_llvm = spdlog.override { inherit stdenv fmt; };
   })
     irods
