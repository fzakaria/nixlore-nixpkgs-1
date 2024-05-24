From: "Edgar Lee" <122112154+elpdt852@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Simplify tensorflow-build by aligning its protobuf with rest of nixpkgs
Date: Fri, 24 May 2024 21:01:32 +0000
Message-ID: <314385.patch.af2b93fc018c@nixpkgs.nixlore.dev>
In-Reply-To: <314385@nixpkgs.nixlore.dev>
References: <314385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314385/commits/af2b93fc018c440a8bab5d9b1b02c6cc661591e8
X-GitHub-Login: elpdt852
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tensorflow/com_google_absl_add_log.patch  |  3 +-
 .../python-modules/tensorflow/default.nix     |  6 ++
 pkgs/top-level/python-packages.nix            | 60 +------------------
 3 files changed, 11 insertions(+), 58 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/com_google_absl_add_log.patch b/pkgs/development/python-modules/tensorflow/com_google_absl_add_log.patch
index ebb2fb129c06..06b83bf53f02 100644
--- a/pkgs/development/python-modules/tensorflow/com_google_absl_add_log.patch
+++ b/pkgs/development/python-modules/tensorflow/com_google_absl_add_log.patch
@@ -1,7 +1,7 @@
 diff -Naurd x/third_party/absl/system.absl.base.BUILD y/third_party/absl/system.absl.base.BUILD
 --- x/third_party/absl/system.absl.base.BUILD	2023-09-17 09:12:05.499753364 +0000
 +++ y/third_party/absl/system.absl.base.BUILD	2023-09-17 09:16:01.200082822 +0000
-@@ -22,7 +22,12 @@
+@@ -22,7 +22,13 @@
  
  cc_library(
      name = "raw_logging_internal",
@@ -11,6 +11,7 @@ diff -Naurd x/third_party/absl/system.absl.base.BUILD y/third_party/absl/system.
 +        "-labsl_log_internal_conditions",
 +        "-labsl_log_internal_message",
 +        "-labsl_log_internal_nullguard",
++        "-labsl_log_internal_check_op",
 +    ],
      visibility = [
          "//absl:__subpackages__",
diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index 069b87b76f84..16a91d8a2a7a 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -343,6 +343,12 @@ let
         url = "https://raw.githubusercontent.com/conda-forge/tensorflow-feedstock/0a63c5a962451b4da99a9948323d8b3ed462f461/recipe/patches/0001-Omit-linking-to-layout_proto_cc-if-protobuf-linkage-.patch";
         hash = "sha256-/7buV6DinKnrgfqbe7KKSh9rCebeQdXv2Uj+Xg/083w=";
       })
+      # https://github.com/wangjiezhe/gentoo-local/commit/e0d4c42879a45d4d772ba0f2e735ba3cd77dc7ba#diff-1b47c7fc3c0a9ebd0f5e377aa655533743b78b6125f43e1886cac1109570f9c6
+      (fetchpatch {
+        name = "fix-gcc-13-build-issue.patch";
+        url = "https://raw.githubusercontent.com/wangjiezhe/gentoo-local/e0d4c42879a45d4d772ba0f2e735ba3cd77dc7ba/sci-libs/tensorflow/files/tensorflow-2.13.0-0013-Fixing-build-issue-with-Clang-16-and-GCC-13.patch";
+        hash = "sha256-HQ4NlxoiTjvFHlj9qb7zVaDG5uR8sgzzou4tiqD9ZmI=";
+      })
       ./com_google_absl_add_log.patch
       ./absl_py_argparse_flags.patch
       ./protobuf_python.patch
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 94a27ec09da6..b8b60048a351 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14577,69 +14577,15 @@ self: super: with self; {
     inherit (pkgs.config) cudaSupport;
   };
 
-  tensorflow-build = let
-    compat = rec {
-      protobufTF = pkgs.protobuf_21.override {
-        abseil-cpp = pkgs.abseil-cpp_202301;
-      };
-      grpcTF = (pkgs.grpc.overrideAttrs (
-        oldAttrs: rec {
-          # nvcc fails on recent grpc versions, so we use the latest patch level
-          #  of the grpc version bundled by upstream tensorflow to allow CUDA
-          #  support
-          version = "1.27.3";
-          src = pkgs.fetchFromGitHub {
-            owner = "grpc";
-            repo = "grpc";
-            rev = "v${version}";
-            hash = "sha256-PpiOT4ZJe1uMp5j+ReQulC9jpT0xoR2sAl6vRYKA0AA=";
-            fetchSubmodules = true;
-          };
-          patches = [ ];
-          postPatch = ''
-            sed -i "s/-std=c++11/-std=c++17/" CMakeLists.txt
-            echo "set(CMAKE_CXX_STANDARD 17)" >> CMakeLists.txt
-          '';
-        })
-      ).override {
-        protobuf = protobufTF;
-      };
-      protobuf-pythonTF = self.protobuf.override {
-        protobuf = protobufTF;
-      };
-      grpcioTF = self.grpcio.override {
-        protobuf = protobufTF;
-        grpc = grpcTF;
-      };
-      tensorboard-plugin-profileTF = self.tensorboard-plugin-profile.override {
-        protobuf = protobuf-pythonTF;
-      };
-      tensorboardTF = self.tensorboard.override {
-        grpcio = grpcioTF;
-        protobuf = protobuf-pythonTF;
-        tensorboard-plugin-profile = tensorboard-plugin-profileTF;
-      };
-    };
-  in
-  callPackage ../development/python-modules/tensorflow {
+  tensorflow-build = callPackage ../development/python-modules/tensorflow {
     inherit (pkgs.darwin) cctools;
     inherit (pkgs.config) cudaSupport;
     inherit (pkgs.darwin.apple_sdk.frameworks) Foundation Security;
     flatbuffers-core = pkgs.flatbuffers;
     flatbuffers-python = self.flatbuffers;
-    protobuf-core = compat.protobufTF;
-    protobuf-python = compat.protobuf-pythonTF;
-    grpc = compat.grpcTF;
-    grpcio = compat.grpcioTF;
-    tensorboard = compat.tensorboardTF;
+    protobuf-core = pkgs.protobuf;
+    protobuf-python = self.protobuf;
     abseil-cpp = pkgs.abseil-cpp_202301;
-
-    # Tensorflow 2.13 doesn't support gcc13:
-    # https://github.com/tensorflow/tensorflow/issues/61289
-    #
-    # We use the nixpkgs' default libstdc++ to stay compatible with other
-    # python modules
-    stdenv = pkgs.stdenvAdapters.useLibsFrom stdenv pkgs.gcc12Stdenv;
   };
 
   tensorflow-datasets = callPackage ../development/python-modules/tensorflow-datasets { };
