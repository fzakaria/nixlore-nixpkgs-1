From: "Michael Reilly" <OmnipotentEntity@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] katago: 1.14.1 -> 1.15.3
Date: Thu, 08 Aug 2024 22:02:59 +0000
Message-ID: <333318.patch.bf2cebf539a6@nixpkgs.nixlore.dev>
In-Reply-To: <333318@nixpkgs.nixlore.dev>
References: <333318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333318/commits/bf2cebf539a601f0c191efca007b493d5b0b6de2
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/katago/default.nix | 75 +++++++++++------------------------
 1 file changed, 23 insertions(+), 52 deletions(-)

diff --git a/pkgs/games/katago/default.nix b/pkgs/games/katago/default.nix
index 6bbe30ce4d30..b6b7336845da 100644
--- a/pkgs/games/katago/default.nix
+++ b/pkgs/games/katago/default.nix
@@ -1,69 +1,40 @@
-{ stdenv
-, boost
-, cmake
-, config
-, cudaPackages
-, eigen
-, fetchFromGitHub
-, gperftools
-, lib
-, libzip
-, makeWrapper
-, mesa
-, ocl-icd
-, opencl-headers
-, openssl
-, writeShellScriptBin
-, enableAVX2 ? stdenv.hostPlatform.avx2Support
+{ stdenv, boost, cmake, config, cudaPackages, eigen, fetchFromGitHub, gperftools
+, lib, libzip, makeWrapper, ocl-icd, opencl-headers, openssl
+, writeShellScriptBin, enableAVX2 ? stdenv.hostPlatform.avx2Support
 , backend ? if config.cudaSupport then "cuda" else "opencl"
-, enableBigBoards ? false
-, enableContrib ? false
-, enableTcmalloc ? true
-, enableTrtPlanCache ? false
-}:
+, enableBigBoards ? false, enableContrib ? false, enableTcmalloc ? true
+, enableTrtPlanCache ? false }:
 
 assert lib.assertOneOf "backend" backend [ "opencl" "cuda" "tensorrt" "eigen" ];
 
 # N.b. older versions of cuda toolkit (e.g. 10) do not support newer versions
 # of gcc.  If you need to use cuda10, please override stdenv with gcc8Stdenv
-stdenv.mkDerivation rec {
+let
+  githash = "cd0ed6c0712088ddb901be68189ba7fa1439a9e7";
+  fakegit = writeShellScriptBin "git" "echo ${githash}";
+in stdenv.mkDerivation rec {
   pname = "katago";
-  version = "1.14.1";
-  githash = "f2dc582f98a79fefeb11b2c37de7db0905318f4f";
+  version = "1.15.3";
 
   src = fetchFromGitHub {
     owner = "lightvector";
     repo = "katago";
     rev = "v${version}";
-    hash = "sha256-ZdvHvrtSLwQ5vFMzLdJSJEiGcSent9iskPgpbL1TfhI=";
+    sha256 = "sha256-hZc8LlOxnVqJqyqOSIWKv3550QOaGr79xgqsAQ8B8SM=";
   };
 
-  fakegit = writeShellScriptBin "git" "echo ${githash}";
-
-  nativeBuildInputs = [
-    cmake
-    makeWrapper
-  ];
+  nativeBuildInputs = [ cmake makeWrapper ];
 
-  buildInputs = [
-    libzip
-    boost
-  ] ++ lib.optionals (backend == "eigen") [
-    eigen
-  ] ++ lib.optionals (backend == "cuda") [
-    cudaPackages.cudnn
-    cudaPackages.cudatoolkit
-  ] ++ lib.optionals (backend == "tensorrt") [
+  buildInputs = [ libzip boost ] ++ lib.optionals (backend == "eigen") [ eigen ]
+    ++ lib.optionals (backend == "cuda") [
+      cudaPackages.cudnn
+      cudaPackages.cudatoolkit
+    ] ++ lib.optionals (backend == "tensorrt") [
       cudaPackages.cudatoolkit
       cudaPackages.tensorrt
-  ] ++ lib.optionals (backend == "opencl") [
-    opencl-headers
-    ocl-icd
-  ] ++ lib.optionals enableContrib [
-    openssl
-  ] ++ lib.optionals enableTcmalloc [
-    gperftools
-  ];
+    ] ++ lib.optionals (backend == "opencl") [ opencl-headers ocl-icd ]
+    ++ lib.optionals enableContrib [ openssl ]
+    ++ lib.optionals enableTcmalloc [ gperftools ];
 
   cmakeFlags = [
     (lib.cmakeFeature "USE_BACKEND" (lib.toUpper backend))
@@ -97,9 +68,9 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Go engine modeled after AlphaGo Zero";
     mainProgram = "katago";
-    homepage    = "https://github.com/lightvector/katago";
-    license     = licenses.mit;
+    homepage = "https://github.com/lightvector/katago";
+    license = licenses.mit;
     maintainers = [ maintainers.omnipotententity ];
-    platforms   = [ "x86_64-linux" ];
+    platforms = [ "x86_64-linux" ];
   };
 }
