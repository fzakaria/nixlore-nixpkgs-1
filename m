From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wivrn: 0.24.1 -> 0.25
Date: Sun, 18 May 2025 21:27:05 +0000
Message-ID: <408506.patch.9e3d6f80c300@nixpkgs.nixlore.dev>
In-Reply-To: <408506@nixpkgs.nixlore.dev>
References: <408506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408506/commits/9e3d6f80c300625671f5a39922968c484d0f93bc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9a8c1bed1cf7a43f9818f790146c2b3a1d431c85)
---
 .../wi/wivrn/force-enable-steamvr_lh.patch    | 13 ----------
 pkgs/by-name/wi/wivrn/package.nix             | 24 +++++++------------
 2 files changed, 9 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/by-name/wi/wivrn/force-enable-steamvr_lh.patch

diff --git a/pkgs/by-name/wi/wivrn/force-enable-steamvr_lh.patch b/pkgs/by-name/wi/wivrn/force-enable-steamvr_lh.patch
deleted file mode 100644
index 7ea67c738506..000000000000
--- a/pkgs/by-name/wi/wivrn/force-enable-steamvr_lh.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 6c7956b4c..633fb6f72 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -205,6 +205,7 @@ option(BUILD_TESTING "Enable building of the test suite?" ON)
- if(EXISTS "$ENV{HOME}/.steam/root")
-        set(XRT_HAVE_STEAM YES)
- endif()
-+set(XRT_HAVE_STEAM YES)
- 
- if(CMAKE_SYSTEM_NAME STREQUAL "Linux")
-        set(XRT_HAVE_INTERNAL_HID ON)
-
diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
index 85a0bc855272..6be3a80dbc25 100644
--- a/pkgs/by-name/wi/wivrn/package.nix
+++ b/pkgs/by-name/wi/wivrn/package.nix
@@ -4,7 +4,6 @@
   stdenv,
   fetchFromGitHub,
   fetchFromGitLab,
-  fetchpatch2,
   applyPatches,
   autoAddDriverRunpath,
   avahi,
@@ -52,13 +51,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "wivrn";
-  version = "0.24.1";
+  version = "0.25";
 
   src = fetchFromGitHub {
     owner = "wivrn";
     repo = "wivrn";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-aWQcGIrBoDAO7XqWb3dQLBKg5RZYxC7JxwZ+OBSwmEs=";
+    hash = "sha256-dDf+BW0AZMWRlWl0ye5s3Muurz+CiM3U5+bYgaFIT7M=";
   };
 
   monado = applyPatches {
@@ -66,18 +65,10 @@ stdenv.mkDerivation (finalAttrs: {
       domain = "gitlab.freedesktop.org";
       owner = "monado";
       repo = "monado";
-      rev = "848a24aa106758fd6c7afcab6d95880c57dbe450";
-      hash = "sha256-+rax9/CG/3y8rLYwGqoWJa4FxH+Z3eREiwhuxDOUzLs=";
+      rev = "2a6932d46dad9aa957205e8a47ec2baa33041076";
+      hash = "sha256-Bus9GTNC4+nOSwN8pUsMaFsiXjlpHYioQfBLxbQEF+0=";
     };
 
-    patches = [
-      ./force-enable-steamvr_lh.patch
-      (fetchpatch2 {
-        url = "https://gitlab.freedesktop.org/monado/monado/-/commit/2a6932d46dad9aa957205e8a47ec2baa33041076.patch";
-        hash = "sha256-CZMbGgx7mEDcjcoRJHDZ5P6BecFW8CB4fpzxQ9bpAvE=";
-      })
-    ];
-
     postPatch = ''
       ${finalAttrs.src}/patches/apply.sh ${finalAttrs.src}/patches/monado/*
     '';
@@ -199,9 +190,12 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "An OpenXR streaming application to a standalone headset";
     homepage = "https://github.com/WiVRn/WiVRn/";
-    changelog = "https://github.com/WiVRn/WiVRn/releases/";
+    changelog = "https://github.com/WiVRn/WiVRn/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
-    maintainers = [ lib.maintainers.passivelemon ];
+    maintainers = with lib.maintainers; [
+      ImSapphire
+      passivelemon
+    ];
     platforms = lib.platforms.linux;
     mainProgram = "wivrn-server";
     sourceProvenance = [ lib.sourceTypes.fromSource ];
