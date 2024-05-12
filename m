From: "Thea Heinen" <theinen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cvc5: remove with lib; in favor of explicitly specifying the source
Date: Sun, 12 May 2024 20:55:59 +0000
Message-ID: <311171.patch.1cca8899bfc1@nixpkgs.nixlore.dev>
In-Reply-To: <311171@nixpkgs.nixlore.dev>
References: <311171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311171/commits/1cca8899bfc1f1ea34bb8ffe214463295fcb2379
X-GitHub-Login: tsheinen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/cvc5/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/science/logic/cvc5/default.nix b/pkgs/applications/science/logic/cvc5/default.nix
index 78a133fe7637..27f84c21326c 100644
--- a/pkgs/applications/science/logic/cvc5/default.nix
+++ b/pkgs/applications/science/logic/cvc5/default.nix
@@ -1,7 +1,5 @@
 { lib, stdenv, fetchFromGitHub, pkg-config, cmake, flex, cadical, symfpu, gmp, python3, gtest, libantlr3c, antlr3_4, boost, jdk, pythonBindings ? false }:
 
-with lib;
-
 stdenv.mkDerivation rec {
   pname = "cvc5";
   version = "1.2.0";
@@ -23,26 +21,26 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config cmake flex ];
   buildInputs = [
     cadical.dev symfpu gmp gtest libantlr3c antlr3_4 boost jdk
-    (python3.withPackages (ps: with ps; [ pyparsing tomli ] ++ optionals pythonBindings [ scikit-build cython ]))
+    (python3.withPackages (ps: with ps; [ pyparsing tomli ] ++ lib.optionals pythonBindings [ scikit-build cython ]))
   ];
 
   preConfigure = ''
     patchShebangs ./src/
   '';
 
-  postInstall = optionalString pythonBindings ''
+  postInstall = lib.optionalString pythonBindings ''
     mkdir -p $python/lib
     mv $out/lib/python3.11/ $python/lib/.
   '';
 
-  outputs = [ "out" "lib" "dev" ]  ++ optional pythonBindings "python";
+  outputs = [ "out" "lib" "dev" ]  ++ lib.optional pythonBindings "python";
   cmakeBuildType = "Production";
 
   cmakeFlags = [
     "-DBUILD_SHARED_LIBS=1"
     "-DCMAKE_SKIP_BUILD_RPATH=ON"
     "-DANTLR3_JAR=${antlr3_4}/lib/antlr/antlr-3.4-complete.jar"
-  ] ++ optionals pythonBindings [ "-DBUILD_BINDINGS_PYTHON=1" "-DPYTHONIC_PATH=${pythonic}" ];
+  ] ++ lib.optionals pythonBindings [ "-DBUILD_BINDINGS_PYTHON=1" "-DPYTHONIC_PATH=${pythonic}" ];
 
   doCheck = true;
 
