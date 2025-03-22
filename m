From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.tensorflow: cleanup dependencies
Date: Sat, 22 Mar 2025 00:57:12 +0000
Message-ID: <391992.patch.69ee6f700c6d@nixpkgs.nixlore.dev>
In-Reply-To: <391992@nixpkgs.nixlore.dev>
References: <391992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391992/commits/69ee6f700c6d5a0d90e1af705cb7eaddda92f6bd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tensorflow/bin.nix           | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
index 619c4222fb5d..f6cbe2090694 100644
--- a/pkgs/development/python-modules/tensorflow/bin.nix
+++ b/pkgs/development/python-modules/tensorflow/bin.nix
@@ -9,27 +9,24 @@
 
   # build-system
   distutils,
-  wheel,
 
   # dependencies
-  jax,
   ml-dtypes,
   absl-py,
-  astor,
   astunparse,
   flatbuffers,
   gast,
   google-pasta,
   grpcio,
   h5py,
+  libclang,
   numpy,
   opt-einsum,
   packaging,
   protobuf,
-  scipy,
+  requests,
   six,
   tensorboard,
-  tensorflow-estimator-bin,
   termcolor,
   typing-extensions,
   wrapt,
@@ -57,7 +54,6 @@ let
   inherit (cudaPackages) cudatoolkit cudnn;
 
   isCudaJetson = cudaSupport && cudaPackages.cudaFlags.isJetsonBuild;
-  isCudaX64 = cudaSupport && stdenv.hostPlatform.isx86_64;
 in
 buildPythonPackage rec {
   pname = "tensorflow" + lib.optionalString cudaSupport "-gpu";
@@ -77,7 +73,6 @@ buildPythonPackage rec {
 
   build-system = [
     distutils
-    wheel
   ];
 
   nativeBuildInputs =
@@ -85,24 +80,22 @@ buildPythonPackage rec {
     ++ lib.optionals isCudaJetson [ cudaPackages.autoAddCudaCompatRunpath ];
 
   dependencies = [
-    (if isCudaX64 then jax else ml-dtypes)
     absl-py
-    astor
     astunparse
-    distutils
     flatbuffers
     gast
     google-pasta
     grpcio
     h5py
+    libclang
+    ml-dtypes
     numpy
     opt-einsum
     packaging
     protobuf
-    scipy
+    requests
     six
     tensorboard
-    tensorflow-estimator-bin
     termcolor
     typing-extensions
     wrapt
