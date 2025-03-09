From: "Brian McGillion" <bmg.avoin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stacer: 1.1.0 -> 1.3.2
Date: Sun, 09 Mar 2025 05:40:39 +0000
Message-ID: <388371.patch.6b4dbc5f05af@nixpkgs.nixlore.dev>
In-Reply-To: <388371@nixpkgs.nixlore.dev>
References: <388371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388371/commits/6b4dbc5f05af9ed060723ac37886339232776d39
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #388060

Changed to the new upstream.

Signed-off-by: Brian McGillion <bmg.avoin@gmail.com>
---
 pkgs/tools/system/stacer/default.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/system/stacer/default.nix b/pkgs/tools/system/stacer/default.nix
index 05303b472ac9..1337a16a1ea3 100644
--- a/pkgs/tools/system/stacer/default.nix
+++ b/pkgs/tools/system/stacer/default.nix
@@ -5,18 +5,20 @@
   cmake,
   qtcharts,
   qttools,
+  qtsvg,
+  qtwayland,
   wrapQtAppsHook,
 }:
 
 stdenv.mkDerivation rec {
   pname = "stacer";
-  version = "1.1.0";
+  version = "1.3.2";
 
   src = fetchFromGitHub {
-    owner = "oguzhaninan";
+    owner = "QuentiumYT";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "0qndzzkbq6abapvwq202kva8j619jdn9977sbqmmfs9zkjz4mbsd";
+    tag = "v${version}";
+    hash = "sha256-sBgq51BqD3/8FC/dkIL/HCitoLC4LRnvkR9UNRRHWmo=";
   };
 
   postPatch = ''
@@ -28,6 +30,8 @@ stdenv.mkDerivation rec {
   buildInputs = [
     qtcharts
     qttools
+    qtsvg
+    qtwayland
   ];
 
   nativeBuildInputs = [
@@ -35,6 +39,10 @@ stdenv.mkDerivation rec {
     wrapQtAppsHook
   ];
 
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-DCMAKE_BUILD_TYPE=Debug -DCMAKE_CXX_COMPILER=g++")
+  ];
+
   preConfigure = ''
     lrelease stacer/stacer.pro
   '';
