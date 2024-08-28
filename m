From: "Coosis" <1159727122@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] codelldb: init at 1.10.0
Date: Wed, 28 Aug 2024 03:13:52 +0000
Message-ID: <337849.patch.ce1dabd9b7e5@nixpkgs.nixlore.dev>
In-Reply-To: <337849@nixpkgs.nixlore.dev>
References: <337849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337849/commits/ce1dabd9b7e512d10d0aaf3ce0fd55ecd5e6e98a
X-GitHub-Login: Coosis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codelldb/package.nix | 55 ++++++++++++++++++----------
 1 file changed, 35 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/co/codelldb/package.nix b/pkgs/by-name/co/codelldb/package.nix
index 57632911e402..0f6d32e8f17d 100644
--- a/pkgs/by-name/co/codelldb/package.nix
+++ b/pkgs/by-name/co/codelldb/package.nix
@@ -1,27 +1,42 @@
 {
-  stdenv, lib, fetchurl, unzip
+  stdenv,
+  lib,
+  fetchurl,
+  unzip,
 }:
 
 let
-  binary = if stdenv.system == "x86_64-linux" then {
-    url = "https://github.com/vadimcn/codelldb/releases/download/v1.10.0/codelldb-x86_64-linux.vsix";
-    sha256 = "1jhjs2na8cjhd4yqib1vij33094sgf6lsxg9i13f2x0rh4czyayi";
-  } else if stdenv.system == "aarch64-linux" then {
-    url = "https://github.com/vadimcn/codelldb/releases/download/v1.10.0/codelldb-aarch64-linux.vsix";
-    sha256 = "01kxnbj9kq6sczcqp31g6xmx4l5dm4pawyqba8vlax9lg1hzd08a";
-  } else if stdenv.system == "arm-linux" then {
-    url = "https://github.com/vadimcn/codelldb/releases/download/v1.10.0/codelldb-arm-linux.vsix";
-    sha256 = "1jb8mx5l06zg418qnw9v53yn4ni4yhkcg3yglfdrqdflagkmxz2b";
-  } else if stdenv.system == "x86_64-darwin" then {
-    url = "https://github.com/vadimcn/codelldb/releases/download/v1.10.0/codelldb-x86_64-darwin.vsix";
-    sha256 = "1kzm0hrg6ji2wjxhnsj45g49dq5kll8vb760131k8154f1b0vcci";
-  } else if stdenv.system == "aarch64-darwin" then {
-    url = "https://github.com/vadimcn/codelldb/releases/download/v1.10.0/codelldb-aarch64-darwin.vsix";
-    sha256 = "0hbs2rr4r8zlii3srbc9xbmn5wm3p88cdsx85xp2vibbf9d7kc2a";
-  } else {
-    url = "";
-    sha256 = "";
-  };
+  binary =
+    if stdenv.system == "x86_64-linux" then
+      {
+        url = "https://github.com/vadimcn/codelldb/releases/download/v1.10.0/codelldb-x86_64-linux.vsix";
+        sha256 = "1jhjs2na8cjhd4yqib1vij33094sgf6lsxg9i13f2x0rh4czyayi";
+      }
+    else if stdenv.system == "aarch64-linux" then
+      {
+        url = "https://github.com/vadimcn/codelldb/releases/download/v1.10.0/codelldb-aarch64-linux.vsix";
+        sha256 = "01kxnbj9kq6sczcqp31g6xmx4l5dm4pawyqba8vlax9lg1hzd08a";
+      }
+    else if stdenv.system == "arm-linux" then
+      {
+        url = "https://github.com/vadimcn/codelldb/releases/download/v1.10.0/codelldb-arm-linux.vsix";
+        sha256 = "1jb8mx5l06zg418qnw9v53yn4ni4yhkcg3yglfdrqdflagkmxz2b";
+      }
+    else if stdenv.system == "x86_64-darwin" then
+      {
+        url = "https://github.com/vadimcn/codelldb/releases/download/v1.10.0/codelldb-x86_64-darwin.vsix";
+        sha256 = "1kzm0hrg6ji2wjxhnsj45g49dq5kll8vb760131k8154f1b0vcci";
+      }
+    else if stdenv.system == "aarch64-darwin" then
+      {
+        url = "https://github.com/vadimcn/codelldb/releases/download/v1.10.0/codelldb-aarch64-darwin.vsix";
+        sha256 = "0hbs2rr4r8zlii3srbc9xbmn5wm3p88cdsx85xp2vibbf9d7kc2a";
+      }
+    else
+      {
+        url = "";
+        sha256 = "";
+      };
 in
 stdenv.mkDerivation {
   pname = "codelldb";
