From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.tensorflow: re-order inputs
Date: Sat, 22 Mar 2025 00:57:11 +0000
Message-ID: <391992.patch.b314d01ad1c7@nixpkgs.nixlore.dev>
In-Reply-To: <391992@nixpkgs.nixlore.dev>
References: <391992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391992/commits/b314d01ad1c7138f3c499608cacb8b443059dec9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tensorflow/bin.nix         | 92 ++++++++++---------
 1 file changed, 50 insertions(+), 42 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
index 79495d4e9ac2..619c4222fb5d 100644
--- a/pkgs/development/python-modules/tensorflow/bin.nix
+++ b/pkgs/development/python-modules/tensorflow/bin.nix
@@ -1,40 +1,47 @@
 {
-  stdenv,
   lib,
-  fetchurl,
+  stdenv,
   buildPythonPackage,
-  isPy3k,
+  fetchurl,
+
+  # buildInputs
+  llvmPackages,
+
+  # build-system
+  distutils,
+  wheel,
+
+  # dependencies
+  jax,
+  ml-dtypes,
+  absl-py,
   astor,
+  astunparse,
+  flatbuffers,
   gast,
   google-pasta,
-  wrapt,
+  grpcio,
+  h5py,
   numpy,
-  six,
-  termcolor,
+  opt-einsum,
   packaging,
   protobuf,
-  absl-py,
-  grpcio,
-  mock,
   scipy,
-  distutils,
-  wheel,
-  jax,
-  ml-dtypes,
-  opt-einsum,
-  tensorflow-estimator-bin,
+  six,
   tensorboard,
+  tensorflow-estimator-bin,
+  termcolor,
+  typing-extensions,
+  wrapt,
+  isPy3k,
+  mock,
+
   config,
   cudaSupport ? config.cudaSupport,
   cudaPackages,
   zlib,
   python,
   addDriverRunpath,
-  astunparse,
-  flatbuffers,
-  h5py,
-  llvmPackages,
-  typing-extensions,
 }:
 
 # We keep this binary build for three reasons:
@@ -68,38 +75,39 @@ buildPythonPackage rec {
 
   buildInputs = [ llvmPackages.openmp ];
 
+  build-system = [
+    distutils
+    wheel
+  ];
+
+  nativeBuildInputs =
+    lib.optionals cudaSupport [ addDriverRunpath ]
+    ++ lib.optionals isCudaJetson [ cudaPackages.autoAddCudaCompatRunpath ];
+
   dependencies = [
+    (if isCudaX64 then jax else ml-dtypes)
+    absl-py
+    astor
     astunparse
-    flatbuffers
-    typing-extensions
     distutils
+    flatbuffers
+    gast
+    google-pasta
+    grpcio
+    h5py
+    numpy
+    opt-einsum
     packaging
     protobuf
-    numpy
     scipy
-    (if isCudaX64 then jax else ml-dtypes)
-    termcolor
-    grpcio
     six
-    astor
-    absl-py
-    gast
-    opt-einsum
-    google-pasta
-    wrapt
-    tensorflow-estimator-bin
     tensorboard
-    h5py
+    tensorflow-estimator-bin
+    termcolor
+    typing-extensions
+    wrapt
   ] ++ lib.optional (!isPy3k) mock;
 
-  build-system =
-    [
-      distutils
-      wheel
-    ]
-    ++ lib.optionals cudaSupport [ addDriverRunpath ]
-    ++ lib.optionals isCudaJetson [ cudaPackages.autoAddCudaCompatRunpath ];
-
   preConfigure = ''
     unset SOURCE_DATE_EPOCH
 
