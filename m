From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnuplot: Add info output
Date: Fri, 01 Dec 2023 11:05:12 +0000
Message-ID: <271418.patch.32387b6779ff@nixpkgs.nixlore.dev>
In-Reply-To: <271418@nixpkgs.nixlore.dev>
References: <271418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271418/commits/32387b6779ff5b3e88eb4e6a22d2565a1fb1f230
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/gnuplot/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/tools/graphics/gnuplot/default.nix b/pkgs/tools/graphics/gnuplot/default.nix
index 6eb02d6947d8..1e04ac4cb173 100644
--- a/pkgs/tools/graphics/gnuplot/default.nix
+++ b/pkgs/tools/graphics/gnuplot/default.nix
@@ -32,6 +32,7 @@
   wrapQtAppsHook,
   qtbase,
   qtsvg,
+  emacs,
 }:
 
 let
@@ -46,10 +47,16 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-RY2UdpYl5z1fYjJQD0nLrcsrGDOA1D0iZqD5cBrrnFs=";
   };
 
+  outputs = [
+    "out"
+    "info"
+  ];
+
   nativeBuildInputs = [
     makeWrapper
     pkg-config
     texinfo
+    emacs
   ]
   ++ lib.optionals withQt [
     qttools
@@ -121,6 +128,11 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  installTargets = [
+    "install"
+    "install-info"
+  ];
+
   meta = {
     homepage = "http://www.gnuplot.info/";
     description = "Portable command-line driven graphing utility for many platforms";
