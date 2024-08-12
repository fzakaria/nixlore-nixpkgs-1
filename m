From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] libwacom-surface: nixfmt
Date: Mon, 12 Aug 2024 20:02:00 +0000
Message-ID: <334218.patch.1bab863789da@nixpkgs.nixlore.dev>
In-Reply-To: <334218@nixpkgs.nixlore.dev>
References: <334218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334218/commits/1bab863789dafb7bc5fb149d1f4fbb70319f3ddb
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libwacom/surface.nix            | 48 ++++++++++---------
 1 file changed, 26 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/libraries/libwacom/surface.nix b/pkgs/development/libraries/libwacom/surface.nix
index 0d6ec49a6a5b..73f1e5549ea9 100644
--- a/pkgs/development/libraries/libwacom/surface.nix
+++ b/pkgs/development/libraries/libwacom/surface.nix
@@ -1,6 +1,7 @@
-{ lib
-, fetchFromGitHub
-, libwacom
+{
+  lib,
+  fetchFromGitHub,
+  libwacom,
 }:
 
 let
@@ -10,29 +11,32 @@ let
     rev = "v2.12.0-1";
     hash = "sha256-z/qNXbe89/0GIDj0BDQY6xdjHKA9chAPpviHPtBLjFM=";
   };
-in libwacom.overrideAttrs (old: {
+in
+libwacom.overrideAttrs (old: {
   pname = "libwacom-surface";
 
   # These patches will not be included upstream:
   # https://github.com/linux-surface/libwacom/issues/2
-  patches = old.patches or [ ] ++ map (p: "${libwacom-surface}/patches/v2/${p}") [
-    "0001-Add-support-for-BUS_VIRTUAL.patch"
-    "0002-Add-support-for-Intel-Management-Engine-bus.patch"
-    "0003-data-Add-Microsoft-Surface-Pro-3.patch"
-    "0004-data-Add-Microsoft-Surface-Pro-4.patch"
-    "0005-data-Add-Microsoft-Surface-Pro-5.patch"
-    "0006-data-Add-Microsoft-Surface-Pro-6.patch"
-    "0007-data-Add-Microsoft-Surface-Pro-7.patch"
-    "0008-data-Add-Microsoft-Surface-Pro-7.patch"
-    "0009-data-Add-Microsoft-Surface-Pro-8.patch"
-    "0010-data-Add-Microsoft-Surface-Pro-9.patch"
-    "0011-data-Add-Microsoft-Surface-Book.patch"
-    "0012-data-Add-Microsoft-Surface-Book-2-13.5.patch"
-    "0013-data-Add-Microsoft-Surface-Book-2-15.patch"
-    "0014-data-Add-Microsoft-Surface-Book-3-13.5.patch"
-    "0015-data-Add-Microsoft-Surface-Book-3-15.patch"
-    "0016-data-Add-Microsoft-Surface-Laptop-Studio.patch"
-  ];
+  patches =
+    old.patches or [ ]
+    ++ map (p: "${libwacom-surface}/patches/v2/${p}") [
+      "0001-Add-support-for-BUS_VIRTUAL.patch"
+      "0002-Add-support-for-Intel-Management-Engine-bus.patch"
+      "0003-data-Add-Microsoft-Surface-Pro-3.patch"
+      "0004-data-Add-Microsoft-Surface-Pro-4.patch"
+      "0005-data-Add-Microsoft-Surface-Pro-5.patch"
+      "0006-data-Add-Microsoft-Surface-Pro-6.patch"
+      "0007-data-Add-Microsoft-Surface-Pro-7.patch"
+      "0008-data-Add-Microsoft-Surface-Pro-7.patch"
+      "0009-data-Add-Microsoft-Surface-Pro-8.patch"
+      "0010-data-Add-Microsoft-Surface-Pro-9.patch"
+      "0011-data-Add-Microsoft-Surface-Book.patch"
+      "0012-data-Add-Microsoft-Surface-Book-2-13.5.patch"
+      "0013-data-Add-Microsoft-Surface-Book-2-15.patch"
+      "0014-data-Add-Microsoft-Surface-Book-3-13.5.patch"
+      "0015-data-Add-Microsoft-Surface-Book-3-15.patch"
+      "0016-data-Add-Microsoft-Surface-Laptop-Studio.patch"
+    ];
 
   meta = old.meta // {
     homepage = "https://github.com/linux-surface/libwacom-surface";
