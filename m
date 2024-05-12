From: "Thea Heinen" <theinen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cvc5: add option to build with python bindings, add python module using those bindings
Date: Sun, 12 May 2024 20:55:58 +0000
Message-ID: <311171.patch.1e1a338f81c7@nixpkgs.nixlore.dev>
In-Reply-To: <311171@nixpkgs.nixlore.dev>
References: <311171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311171/commits/1e1a338f81c7a579280420b694483b71e20366ab
X-GitHub-Login: tsheinen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/cvc5/default.nix            | 22 ++++++++++++++++---
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/logic/cvc5/default.nix b/pkgs/applications/science/logic/cvc5/default.nix
index 6fc2b1b7c972..78a133fe7637 100644
--- a/pkgs/applications/science/logic/cvc5/default.nix
+++ b/pkgs/applications/science/logic/cvc5/default.nix
@@ -1,4 +1,6 @@
-{ lib, stdenv, fetchFromGitHub, pkg-config, cmake, flex, cadical, symfpu, gmp, python3, gtest, libantlr3c, antlr3_4, boost, jdk }:
+{ lib, stdenv, fetchFromGitHub, pkg-config, cmake, flex, cadical, symfpu, gmp, python3, gtest, libantlr3c, antlr3_4, boost, jdk, pythonBindings ? false }:
+
+with lib;
 
 stdenv.mkDerivation rec {
   pname = "cvc5";
@@ -11,22 +13,36 @@ stdenv.mkDerivation rec {
     hash  = "sha256-d5F4KwPQ1nwYJbEidQsvqyaGwEugo291SpsJE2rr558=";
   };
 
+  pythonic = fetchFromGitHub {
+    owner  = "cvc5";
+    repo   = "cvc5_pythonic_api";
+    rev    = "0bb7f092113e3b933dcd61b0959f3e9be9638109";
+    hash  = "sha256-FfZa18v1iPN9HvKtzadbJ9N7BIDPvHDSeWevCJIVNWI=";
+  };
+
   nativeBuildInputs = [ pkg-config cmake flex ];
   buildInputs = [
     cadical.dev symfpu gmp gtest libantlr3c antlr3_4 boost jdk
-    (python3.withPackages (ps: with ps; [ pyparsing tomli ]))
+    (python3.withPackages (ps: with ps; [ pyparsing tomli ] ++ optionals pythonBindings [ scikit-build cython ]))
   ];
 
   preConfigure = ''
     patchShebangs ./src/
   '';
 
+  postInstall = optionalString pythonBindings ''
+    mkdir -p $python/lib
+    mv $out/lib/python3.11/ $python/lib/.
+  '';
+
+  outputs = [ "out" "lib" "dev" ]  ++ optional pythonBindings "python";
   cmakeBuildType = "Production";
 
   cmakeFlags = [
     "-DBUILD_SHARED_LIBS=1"
+    "-DCMAKE_SKIP_BUILD_RPATH=ON"
     "-DANTLR3_JAR=${antlr3_4}/lib/antlr/antlr-3.4-complete.jar"
-  ];
+  ] ++ optionals pythonBindings [ "-DBUILD_BINDINGS_PYTHON=1" "-DPYTHONIC_PATH=${pythonic}" ];
 
   doCheck = true;
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 80f3bf74988b..c85427d13b97 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2772,6 +2772,8 @@ self: super: with self; {
 
   curvefitgui = callPackage ../development/python-modules/curvefitgui { };
 
+  cvc5 = (toPythonModule (pkgs.cvc5.override { pythonBindings = true; })).python;
+
   cvelib = callPackage ../development/python-modules/cvelib { };
 
   cvss = callPackage ../development/python-modules/cvss { };
