From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] python312Packages.graph-tool: unpin Boost
Date: Tue, 03 Dec 2024 12:15:58 +0000
Message-ID: <361434.patch.1b0599f4882f@nixpkgs.nixlore.dev>
In-Reply-To: <361434@nixpkgs.nixlore.dev>
References: <361434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361434/commits/1b0599f4882ff18730b74bac2e2eb960329e54e9
X-GitHub-Login: ophestra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/graph-tool/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/graph-tool/default.nix b/pkgs/development/python-modules/graph-tool/default.nix
index ff0ab4f62787..eefa3ea7a5e0 100644
--- a/pkgs/development/python-modules/graph-tool/default.nix
+++ b/pkgs/development/python-modules/graph-tool/default.nix
@@ -5,7 +5,7 @@
   stdenv,
 
   autoreconfHook,
-  boost185,
+  boost,
   cairomm,
   cgal,
   expat,
@@ -26,8 +26,7 @@
 }:
 
 let
-  # graph-tool doesn't build against boost181 on Darwin
-  boost = boost185.override {
+  boost' = boost.override {
     enablePython = true;
     inherit python;
   };
@@ -58,7 +57,7 @@ buildPythonPackage rec {
 
   configureFlags = [
     "--with-python-module-path=$(out)/${python.sitePackages}"
-    "--with-boost-libdir=${boost}/lib"
+    "--with-boost-libdir=${boost'}/lib"
     "--with-cgal=${cgal}"
   ];
 
@@ -71,7 +70,7 @@ buildPythonPackage rec {
 
   # https://graph-tool.skewed.de/installation.html#manual-compilation
   dependencies = [
-    boost
+    boost'
     cairomm
     cgal
     expat
