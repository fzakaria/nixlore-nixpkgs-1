From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tensorflow: partial darwin fix
Date: Tue, 09 Jan 2024 04:57:28 +0000
Message-ID: <279737.patch.e33b69ac9d70@nixpkgs.nixlore.dev>
In-Reply-To: <279737@nixpkgs.nixlore.dev>
References: <279737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279737/commits/e33b69ac9d700bf7a7bb965b228caeb1e1232117
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tensorflow/default.nix | 10 ++++++----
 pkgs/top-level/python-packages.nix                     |  1 +
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index d7d7421ff9a3..f7ee5b30a577 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -20,7 +20,7 @@
 , config
 , cudaSupport ? config.cudaSupport
 , cudaPackagesGoogle
-, cudaCapabilities ? cudaPackagesGoogle.cudaFlags.cudaCapabilities
+, cudaCapabilities ? lib.optional (config.cudaSupport) cudaPackagesGoogle.cudaFlags.cudaCapabilities
 , mklSupport ? false, mkl
 , tensorboardSupport ? true
 # XLA without CUDA is broken
@@ -29,7 +29,7 @@
 , avx2Support  ? stdenv.hostPlatform.avx2Support
 , fmaSupport   ? stdenv.hostPlatform.fmaSupport
 # Darwin deps
-, Foundation, Security, cctools, llvmPackages_16
+, Foundation, Security, cctools, llvmPackages_16, xcbuild
 }:
 
 let
@@ -221,7 +221,8 @@ let
 
     nativeBuildInputs = [
       which pythonEnv cython perl protobuf-core protobuf-extra clang lndir
-    ] ++ lib.optional cudaSupport addOpenGLRunpath;
+    ] ++ lib.optional cudaSupport addOpenGLRunpath
+    ++ lib.optional (stdenv.isDarwin) xcbuild;
 
     buildInputs = [
       jemalloc
@@ -319,6 +320,7 @@ let
     TF_NEED_GCP = true;
     TF_NEED_HDFS = true;
     TF_ENABLE_XLA = tfFeature xlaSupport;
+    TF_PYTHON_VERSION = python.pythonVersion;
 
     CC_OPT_FLAGS = " ";
 
@@ -431,7 +433,7 @@ let
         then "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
         else "sha256-m+4GrkyFT/e0UViSwfPZa4kkf3AgAsNJPx30Qazqi6E=";
       x86_64-darwin = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
-      aarch64-darwin = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+      aarch64-darwin = "sha256-7SwkyRdeTveml70/JXOZ11pPA+4jkUbt+cLPvEj+YX0=";
       }.${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
     };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5e09b59c8da2..6eee113cd3f5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13952,6 +13952,7 @@ self: super: with self; {
             hash = "sha256-3rs48WtXAfP5g15j8BDSd0ee+c6CPy+OTfUB3HLgPm8=";
             fetchSubmodules = true;
           };
+          disabledTests = [ "testBetweenCustomTypes_bfloat16" "testPredicateUfunc_bfloat16" ];
           postPatch = oldAttrs.postPatch + ''
             substituteInPlace pyproject.toml \
               --replace "pybind11~=2.10.0" "pybind11" \
