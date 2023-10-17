From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] pocl: wrap clang to fix missing libgcc.a and libgcc_s.so
Date: Tue, 17 Oct 2023 22:39:43 +0000
Message-ID: <261736.patch.2c84bd8fbfd6@nixpkgs.nixlore.dev>
In-Reply-To: <261736@nixpkgs.nixlore.dev>
References: <261736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261736/commits/2c84bd8fbfd6ccc32c648545c6a3b37f0b352fdb
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pocl/default.nix | 30 +++++++++++++++++----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/pocl/default.nix b/pkgs/development/libraries/pocl/default.nix
index 6f4dc022485a..bb3fdb5f0f07 100644
--- a/pkgs/development/libraries/pocl/default.nix
+++ b/pkgs/development/libraries/pocl/default.nix
@@ -9,11 +9,27 @@
 , lttng-ust
 , ocl-icd
 , python3
+, runCommand
+, makeWrapper
 }:
 
 let
   llvmPackages = llvmPackages_16;
   clang = llvmPackages.clangUseLLVM;
+  # Workaround to make sure libclang finds libgcc.a and libgcc_s.so when
+  # invoked from within libpocl
+  clangWrapped = runCommand "clang-pocl" { nativeBuildInputs = [ makeWrapper ]; } ''
+    mkdir -p $out/bin
+    cp -r ${clang}/bin/* $out/bin/
+    LIBGCC_DIR=$(dirname $(find ${stdenv.cc.cc}/lib/ -name libgcc.a))
+    for F in ${clang}/bin/ld*; do
+      BASENAME=$(basename "$F")
+      rm -f $out/bin/$BASENAME
+      makeWrapper ${clang}/bin/$BASENAME $out/bin/$BASENAME \
+        --add-flags "-L$LIBGCC_DIR" \
+        --add-flags "-L${stdenv.cc.cc.lib}/lib"
+    done
+  '';
 in stdenv.mkDerivation (finalAttrs: {
   pname = "pocl";
   version = "4.0";
@@ -32,13 +48,14 @@ in stdenv.mkDerivation (finalAttrs: {
     "-DENABLE_POCL_BUILDING=OFF"
     "-DPOCL_ICD_ABSOLUTE_PATH=ON"
     "-DENABLE_ICD=ON"
-    "-DCLANG=${clang}/bin/clang"
-    "-DCLANGXX=${clang}/bin/clang++"
+    "-DCLANG=${clangWrapped}/bin/clang"
+    "-DCLANGXX=${clangWrapped}/bin/clang++"
   ];
 
   nativeBuildInputs = [
-    cmake pkg-config
-    clang
+    cmake
+    pkg-config
+    clangWrapped
     python3
   ];
 
@@ -56,7 +73,10 @@ in stdenv.mkDerivation (finalAttrs: {
     description = "A portable open source (MIT-licensed) implementation of the OpenCL standard";
     homepage = "http://portablecl.org";
     license = licenses.mit;
-    maintainers = with maintainers; [ jansol ];
+    maintainers = with maintainers; [
+      jansol
+      xddxdd
+    ];
     platforms = platforms.linux ++ platforms.darwin;
   };
 })
