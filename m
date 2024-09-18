From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/36] example-robot-data: build documentation
Date: Wed, 18 Sep 2024 08:12:11 +0000
Message-ID: <342751.patch.e84ff8070a8e@nixpkgs.nixlore.dev>
In-Reply-To: <342751@nixpkgs.nixlore.dev>
References: <342751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342751/commits/e84ff8070a8e9860c7d2d1ac4a6679d6cba975fc
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ex/example-robot-data/package.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ex/example-robot-data/package.nix b/pkgs/by-name/ex/example-robot-data/package.nix
index a63fafed7fd4..63331bbf5a84 100644
--- a/pkgs/by-name/ex/example-robot-data/package.nix
+++ b/pkgs/by-name/ex/example-robot-data/package.nix
@@ -1,11 +1,13 @@
 {
-  lib,
-  stdenv,
+  cmake,
+  doxygen,
   fetchFromGitHub,
   fetchpatch,
-  cmake,
+  lib,
+  pkg-config,
   pythonSupport ? false,
   python3Packages,
+  stdenv,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -20,6 +22,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Heq+c8SSYNO8ksTv5FphRBRStlTakm9T66jlPXon5tI=";
   };
 
+  outputs = [
+    "out"
+    "doc"
+  ];
+
   strictDeps = true;
 
   patches = [
@@ -33,7 +40,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs =
-    [ cmake ]
+    [
+      cmake
+      doxygen
+      pkg-config
+    ]
     ++ lib.optionals pythonSupport [
       python3Packages.python
       python3Packages.pythonImportsCheckHook
