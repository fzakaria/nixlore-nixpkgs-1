From: "Thea Heinen" <theinen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cvc5: rename input pythonBindings to withPythonBindings so as to be more clear it is an argument
Date: Sun, 12 May 2024 20:56:01 +0000
Message-ID: <311171.patch.a01d6e9c4bdf@nixpkgs.nixlore.dev>
In-Reply-To: <311171@nixpkgs.nixlore.dev>
References: <311171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311171/commits/a01d6e9c4bdfbe5146d6365896bfb6648886fcb2
X-GitHub-Login: tsheinen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/cvc5/default.nix | 10 +++++-----
 pkgs/top-level/python-packages.nix               |  2 +-
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/science/logic/cvc5/default.nix b/pkgs/applications/science/logic/cvc5/default.nix
index 871e53289b8f..d2f7e2ec9ff9 100644
--- a/pkgs/applications/science/logic/cvc5/default.nix
+++ b/pkgs/applications/science/logic/cvc5/default.nix
@@ -14,7 +14,7 @@
   antlr3_4,
   boost,
   jdk,
-  pythonBindings ? false,
+  withPythonBindings ? false,
 }:
 
 stdenv.mkDerivation rec {
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
         pyparsing
         tomli
       ]
-      ++ lib.optionals pythonBindings [
+      ++ lib.optionals withPythonBindings [
         scikit-build
         cython
       ]
@@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
     patchShebangs ./src/
   '';
 
-  postInstall = lib.optionalString pythonBindings ''
+  postInstall = lib.optionalString withPythonBindings ''
     mkdir -p $python/lib
     mv $out/lib/python3.11/ $python/lib/.
   '';
@@ -76,7 +76,7 @@ stdenv.mkDerivation rec {
     "out"
     "lib"
     "dev"
-  ] ++ lib.optional pythonBindings "python";
+  ] ++ lib.optional withPythonBindings "python";
   cmakeBuildType = "Production";
 
   cmakeFlags =
@@ -85,7 +85,7 @@ stdenv.mkDerivation rec {
       "-DCMAKE_SKIP_BUILD_RPATH=ON"
       "-DANTLR3_JAR=${antlr3_4}/lib/antlr/antlr-3.4-complete.jar"
     ]
-    ++ lib.optionals pythonBindings [
+    ++ lib.optionals withPythonBindings [
       "-DBUILD_BINDINGS_PYTHON=1"
       "-DPYTHONIC_PATH=${pythonic}"
     ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c85427d13b97..3402924e275c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2772,7 +2772,7 @@ self: super: with self; {
 
   curvefitgui = callPackage ../development/python-modules/curvefitgui { };
 
-  cvc5 = (toPythonModule (pkgs.cvc5.override { pythonBindings = true; })).python;
+  cvc5 = (toPythonModule (pkgs.cvc5.override { withPythonBindings = true; })).python;
 
   cvelib = callPackage ../development/python-modules/cvelib { };
 
