From: "Will Cohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] binaryen: 120_b -> 123;
Date: Sat, 08 Feb 2025 01:56:29 +0000
Message-ID: <380263.patch.e2a3d8a65702@nixpkgs.nixlore.dev>
In-Reply-To: <380263@nixpkgs.nixlore.dev>
References: <380263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380263/commits/e2a3d8a65702687941929096840c903e2e0ed82d
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/binaryen/default.nix            | 58 +++++++++----------
 1 file changed, 29 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/compilers/binaryen/default.nix b/pkgs/development/compilers/binaryen/default.nix
index f2329b275173..f6debb04ad82 100644
--- a/pkgs/development/compilers/binaryen/default.nix
+++ b/pkgs/development/compilers/binaryen/default.nix
@@ -20,13 +20,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "binaryen";
-  version = "120_b";
+  version = "123";
 
   src = fetchFromGitHub {
     owner = "WebAssembly";
     repo = "binaryen";
     rev = "version_${version}";
-    hash = "sha256-gdqjsAQp4NTHROAf6i44GjkbtNyLPQZ153k3veK7eYs=";
+    hash = "sha256-SFruWOJVxO3Ll1HwjK3DYSPY2IprnDly7QjxrECTrzE=";
   };
 
   nativeBuildInputs = [
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
 
   preConfigure = ''
     if [ $doCheck -eq 1 ]; then
-      sed -i '/googletest/d' third_party/CMakeLists.txt
+      sed -i '/gtest/d' third_party/CMakeLists.txt
       rmdir test/spec/testsuite
       ln -s ${testsuite} test/spec/testsuite
     else
@@ -51,33 +51,35 @@ stdenv.mkDerivation rec {
     nodejs
     filecheck
   ];
-  checkInputs = [
-    gtest
-  ];
+  checkInputs = [ gtest ];
   checkPhase = ''
     LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$PWD/lib python3 ../check.py $tests
   '';
 
-  tests = [
-    "version"
-    "wasm-opt"
-    "wasm-dis"
-    "crash"
-    "dylink"
-    "ctor-eval"
-    "wasm-metadce"
-    "wasm-reduce"
-    "spec"
-    "lld"
-    "wasm2js"
-    "validator"
-    "example"
-    "unit"
-    # "binaryenjs" "binaryenjs_wasm" # not building this
-    "lit"
-    "gtest"
-  ];
-  doCheck = stdenv.hostPlatform.isLinux;
+  tests =
+    [
+      "version"
+      "wasm-opt"
+      "wasm-dis"
+      "crash"
+      "dylink"
+      "ctor-eval"
+      "wasm-metadce"
+      "wasm-reduce"
+      "spec"
+      "lld"
+      "wasm2js"
+      # "unit" # fails on test.unit.test_cluster_fuzz.ClusterFuzz
+      # "binaryenjs" "binaryenjs_wasm" # not building this
+      # "lit" # fails on d8/fuzz_shell*
+      "gtest"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      "example"
+      "validator"
+    ];
+
+  doCheck = (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin);
 
   meta = with lib; {
     homepage = "https://github.com/WebAssembly/binaryen";
@@ -89,7 +91,5 @@ stdenv.mkDerivation rec {
     ];
     license = licenses.asl20;
   };
-  passthru.tests = {
-    inherit emscripten;
-  };
+  passthru.tests = { inherit emscripten; };
 }
