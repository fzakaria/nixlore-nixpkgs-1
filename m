From: "Thea Heinen" <theinen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cvc5: reformat cvc5/default.nix using nixfmt-rfc-style
Date: Sun, 12 May 2024 20:56:00 +0000
Message-ID: <311171.patch.0d9a4a2b01b7@nixpkgs.nixlore.dev>
In-Reply-To: <311171@nixpkgs.nixlore.dev>
References: <311171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311171/commits/0d9a4a2b01b70b8970614e5420dbe5555fcd3a37
X-GitHub-Login: tsheinen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/cvc5/default.nix            | 82 +++++++++++++++----
 1 file changed, 65 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/science/logic/cvc5/default.nix b/pkgs/applications/science/logic/cvc5/default.nix
index 27f84c21326c..871e53289b8f 100644
--- a/pkgs/applications/science/logic/cvc5/default.nix
+++ b/pkgs/applications/science/logic/cvc5/default.nix
@@ -1,4 +1,21 @@
-{ lib, stdenv, fetchFromGitHub, pkg-config, cmake, flex, cadical, symfpu, gmp, python3, gtest, libantlr3c, antlr3_4, boost, jdk, pythonBindings ? false }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  flex,
+  cadical,
+  symfpu,
+  gmp,
+  python3,
+  gtest,
+  libantlr3c,
+  antlr3_4,
+  boost,
+  jdk,
+  pythonBindings ? false,
+}:
 
 stdenv.mkDerivation rec {
   pname = "cvc5";
@@ -12,16 +29,38 @@ stdenv.mkDerivation rec {
   };
 
   pythonic = fetchFromGitHub {
-    owner  = "cvc5";
-    repo   = "cvc5_pythonic_api";
-    rev    = "0bb7f092113e3b933dcd61b0959f3e9be9638109";
-    hash  = "sha256-FfZa18v1iPN9HvKtzadbJ9N7BIDPvHDSeWevCJIVNWI=";
+    owner = "cvc5";
+    repo = "cvc5_pythonic_api";
+    rev = "0bb7f092113e3b933dcd61b0959f3e9be9638109";
+    hash = "sha256-FfZa18v1iPN9HvKtzadbJ9N7BIDPvHDSeWevCJIVNWI=";
   };
 
-  nativeBuildInputs = [ pkg-config cmake flex ];
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    flex
+  ];
   buildInputs = [
-    cadical.dev symfpu gmp gtest libantlr3c antlr3_4 boost jdk
-    (python3.withPackages (ps: with ps; [ pyparsing tomli ] ++ lib.optionals pythonBindings [ scikit-build cython ]))
+    cadical.dev
+    symfpu
+    gmp
+    gtest
+    libantlr3c
+    antlr3_4
+    boost
+    jdk
+    (python3.withPackages (
+      ps:
+      with ps;
+      [
+        pyparsing
+        tomli
+      ]
+      ++ lib.optionals pythonBindings [
+        scikit-build
+        cython
+      ]
+    ))
   ];
 
   preConfigure = ''
@@ -33,23 +72,32 @@ stdenv.mkDerivation rec {
     mv $out/lib/python3.11/ $python/lib/.
   '';
 
-  outputs = [ "out" "lib" "dev" ]  ++ lib.optional pythonBindings "python";
+  outputs = [
+    "out"
+    "lib"
+    "dev"
+  ] ++ lib.optional pythonBindings "python";
   cmakeBuildType = "Production";
 
-  cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=1"
-    "-DCMAKE_SKIP_BUILD_RPATH=ON"
-    "-DANTLR3_JAR=${antlr3_4}/lib/antlr/antlr-3.4-complete.jar"
-  ] ++ lib.optionals pythonBindings [ "-DBUILD_BINDINGS_PYTHON=1" "-DPYTHONIC_PATH=${pythonic}" ];
+  cmakeFlags =
+    [
+      "-DBUILD_SHARED_LIBS=1"
+      "-DCMAKE_SKIP_BUILD_RPATH=ON"
+      "-DANTLR3_JAR=${antlr3_4}/lib/antlr/antlr-3.4-complete.jar"
+    ]
+    ++ lib.optionals pythonBindings [
+      "-DBUILD_BINDINGS_PYTHON=1"
+      "-DPYTHONIC_PATH=${pythonic}"
+    ];
 
   doCheck = true;
 
   meta = with lib; {
     description = "High-performance theorem prover and SMT solver";
     mainProgram = "cvc5";
-    homepage    = "https://cvc5.github.io";
-    license     = licenses.gpl3Only;
-    platforms   = platforms.unix;
+    homepage = "https://cvc5.github.io";
+    license = licenses.gpl3Only;
+    platforms = platforms.unix;
     maintainers = with maintainers; [ shadaj ];
   };
 }
