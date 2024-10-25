From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] flent,http-getter: nixfmt
Date: Fri, 25 Oct 2024 13:29:49 +0000
Message-ID: <351169.patch.8a432a45a3da@nixpkgs.nixlore.dev>
In-Reply-To: <351169@nixpkgs.nixlore.dev>
References: <351169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351169/commits/8a432a45a3da8bc507ee589fb25d9ebddc88ef61
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flent/package.nix       |  6 +++---
 pkgs/by-name/ht/http-getter/package.nix | 14 ++++++++++++--
 2 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fl/flent/package.nix b/pkgs/by-name/fl/flent/package.nix
index f2d796b21384..a94971aa91d0 100644
--- a/pkgs/by-name/fl/flent/package.nix
+++ b/pkgs/by-name/fl/flent/package.nix
@@ -15,8 +15,8 @@ buildPythonApplication rec {
     hash = "sha256-21gd6sPYCZll3Q2O7kucTRhXvc5byXeQr50+1bZVT3M=";
   };
 
-  buildInputs = [python.pkgs.sphinx];
-  nativeBuildInputs = [qt5.wrapQtAppsHook];
+  buildInputs = [ python.pkgs.sphinx ];
+  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
   propagatedBuildInputs = [
     procps
     python.pkgs.matplotlib
@@ -50,6 +50,6 @@ buildPythonApplication rec {
     homepage = "https://flent.org";
     license = licenses.gpl3;
 
-    maintainers = [maintainers.mmlb];
+    maintainers = [ maintainers.mmlb ];
   };
 }
diff --git a/pkgs/by-name/ht/http-getter/package.nix b/pkgs/by-name/ht/http-getter/package.nix
index 5ea07cfe4f9d..72fb7f5f52c1 100644
--- a/pkgs/by-name/ht/http-getter/package.nix
+++ b/pkgs/by-name/ht/http-getter/package.nix
@@ -1,4 +1,11 @@
-{ lib, stdenv, fetchFromGitHub, cmake, curl, pkg-config }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  curl,
+  pkg-config,
+}:
 
 stdenv.mkDerivation {
   pname = "http-getter";
@@ -11,7 +18,10 @@ stdenv.mkDerivation {
     sha256 = "0plyqqwfm9bysichda0w3akbdxf6279wd4mx8mda0c4mxd4xy9nl";
   };
 
-  nativeBuildInputs = [ cmake pkg-config ];
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
   buildInputs = [ curl ];
 
   meta = with lib; {
