From: "zxexz" <eric@genhealth.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixfmt
Date: Mon, 24 Jun 2024 01:26:54 +0000
Message-ID: <322075.patch.d3b1bdd4bc30@nixpkgs.nixlore.dev>
In-Reply-To: <322075@nixpkgs.nixlore.dev>
References: <322075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322075/commits/d3b1bdd4bc3006eac586a029db7491d571907050
X-GitHub-Login: zxexz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/cuda/overrides.nix           | 133 +++++++++---------
 .../cuda-modules/cutensor/extension.nix       |  26 ++--
 .../cuda-modules/nvcc-compatibilities.nix     |   1 -
 3 files changed, 78 insertions(+), 82 deletions(-)

diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
index 4fd17c63c374..cb425474d85a 100644
--- a/pkgs/development/cuda-modules/cuda/overrides.nix
+++ b/pkgs/development/cuda-modules/cuda/overrides.nix
@@ -28,19 +28,19 @@ let
     ];
 in
 # Each attribute name is the name of an existing package in the previous version
-  # of the package set.
-  # The value is a function (to be provided to callPackage), which yields a value
-  # to be provided to overrideAttrs. This allows us to override the attributes of
-  # a package without losing access to the fixed point of the package set --
-  # especially useful given that some packages may depend on each other!
+# of the package set.
+# The value is a function (to be provided to callPackage), which yields a value
+# to be provided to overrideAttrs. This allows us to override the attributes of
+# a package without losing access to the fixed point of the package set --
+# especially useful given that some packages may depend on each other!
 filterAndCreateOverrides {
   libcufile =
-    { cudaOlder
-    , lib
-    , libcublas
-    , numactl
-    , rdma-core
-    ,
+    {
+      cudaOlder,
+      lib,
+      libcublas,
+      numactl,
+      rdma-core,
     }:
     prevAttrs: {
       buildInputs = prevAttrs.buildInputs ++ [
@@ -55,12 +55,12 @@ filterAndCreateOverrides {
     };
 
   libcusolver =
-    { cudaAtLeast
-    , lib
-    , libcublas
-    , libcusparse ? null
-    , libnvjitlink ? null
-    ,
+    {
+      cudaAtLeast,
+      lib,
+      libcublas,
+      libcusparse ? null,
+      libnvjitlink ? null,
     }:
     prevAttrs: {
       buildInputs =
@@ -81,10 +81,10 @@ filterAndCreateOverrides {
     };
 
   libcusparse =
-    { cudaAtLeast
-    , lib
-    , libnvjitlink ? null
-    ,
+    {
+      cudaAtLeast,
+      lib,
+      libnvjitlink ? null,
     }:
     prevAttrs: {
       buildInputs =
@@ -153,13 +153,13 @@ filterAndCreateOverrides {
     };
 
   cuda_gdb =
-    { cudaAtLeast
-    , gmp
-    , lib
-    , ncurses6
-    , python311
-    , libxcrypt
-    ,
+    {
+      cudaAtLeast,
+      gmp,
+      lib,
+      ncurses6,
+      python311,
+      libxcrypt,
     }:
     prevAttrs: {
       buildInputs =
@@ -169,19 +169,22 @@ filterAndCreateOverrides {
 
       nativeBuildInputs =
         prevAttrs.buildInputs
-        ++ lib.optionals (cudaAtLeast "12.5") (map lib.getLib [
-          ncurses6
-          python311
-          libxcrypt
-        ]);
+        ++ lib.optionals (cudaAtLeast "12.5") (
+          map lib.getLib [
+            ncurses6
+            python311
+            libxcrypt
+          ]
+        );
     };
 
   cuda_nvcc =
-    { backendStdenv
-    , cuda_cudart
-    , lib
-    , setupCudaHook
-    , cudaAtLeast
+    {
+      backendStdenv,
+      cuda_cudart,
+      lib,
+      setupCudaHook,
+      cudaAtLeast,
     }:
     prevAttrs: {
       # Patch the nvcc.profile.
@@ -245,8 +248,6 @@ filterAndCreateOverrides {
         in
         (if cudaAtLeast "12.5" then cuda_12_5_andAfter else cudaBefore_12_5);
 
-
-
       # NOTE(@connorbaker):
       # Though it might seem odd or counter-intuitive to add the setup hook to `propagatedBuildInputs` instead of
       # `propagatedNativeBuildInputs`, it is necessary! If you move the setup hook from `propagatedBuildInputs` to
@@ -273,13 +274,13 @@ filterAndCreateOverrides {
     { cuda_cupti }: prevAttrs: { buildInputs = prevAttrs.buildInputs ++ [ cuda_cupti.lib ]; };
 
   cuda_demo_suite =
-    { freeglut
-    , libcufft
-    , libcurand
-    , libGLU
-    , libglvnd
-    , mesa
-    ,
+    {
+      freeglut,
+      libcufft,
+      libcurand,
+      libGLU,
+      libglvnd,
+      mesa,
     }:
     prevAttrs: {
       buildInputs = prevAttrs.buildInputs ++ [
@@ -293,10 +294,10 @@ filterAndCreateOverrides {
     };
 
   nsight_compute =
-    { lib
-    , qt5 ? null
-    , qt6 ? null
-    ,
+    {
+      lib,
+      qt5 ? null,
+      qt6 ? null,
     }:
     prevAttrs:
     let
@@ -315,20 +316,20 @@ filterAndCreateOverrides {
     };
 
   nsight_systems =
-    { cuda_cudart
-    , cudaOlder
-    , gst_all_1
-    , lib
-    , nss
-    , numactl
-    , pulseaudio
-    , qt5 ? null
-    , qt6 ? null
-    , rdma-core
-    , ucx
-    , wayland
-    , xorg
-    ,
+    {
+      cuda_cudart,
+      cudaOlder,
+      gst_all_1,
+      lib,
+      nss,
+      numactl,
+      pulseaudio,
+      qt5 ? null,
+      qt6 ? null,
+      rdma-core,
+      ucx,
+      wayland,
+      xorg,
     }:
     prevAttrs:
     let
@@ -393,7 +394,7 @@ filterAndCreateOverrides {
     };
 
   nvidia_driver =
-    {}:
+    { }:
     prevAttrs: {
       brokenConditions = prevAttrs.brokenConditions // {
         "Package is not supported; use drivers from linuxPackages" = true;
diff --git a/pkgs/development/cuda-modules/cutensor/extension.nix b/pkgs/development/cuda-modules/cutensor/extension.nix
index 579ba6b38a8c..6f650fc2bfb6 100644
--- a/pkgs/development/cuda-modules/cutensor/extension.nix
+++ b/pkgs/development/cuda-modules/cutensor/extension.nix
@@ -12,12 +12,12 @@
 #
 # - Instead of providing different releases for each version of CUDA, CuTensor has multiple subdirectories in `lib`
 #   -- one for each version of CUDA.
-{ cudaVersion
-, flags
-, lib
-, mkVersionedPackageName
-, stdenv
-,
+{
+  cudaVersion,
+  flags,
+  lib,
+  mkVersionedPackageName,
+  stdenv,
 }:
 let
   inherit (lib)
@@ -68,12 +68,10 @@ let
       # Un-nest the manifests attribute set.
       releaseGrabber = evaluatedModules: evaluatedModules.config.cutensor.manifests;
     in
-    lists.map
-      (trivial.flip trivial.pipe [
-        configEvaluator
-        releaseGrabber
-      ])
-      cutensorVersions;
+    lists.map (trivial.flip trivial.pipe [
+      configEvaluator
+      releaseGrabber
+    ]) cutensorVersions;
 
   # Our cudaVersion tells us which version of CUDA we're building against.
   # The subdirectories in lib/ tell us which versions of CUDA are supported.
@@ -103,9 +101,7 @@ let
     (attrsets.attrByPath [
       pname
       redistArch
-    ]
-      null
-      feature) != null;
+    ] null feature) != null;
 
   # TODO(@connorbaker): With an auxilliary file keeping track of the CUDA versions each release supports,
   # we could filter out releases that don't support our CUDA version.
diff --git a/pkgs/development/cuda-modules/nvcc-compatibilities.nix b/pkgs/development/cuda-modules/nvcc-compatibilities.nix
index 0309305455ef..4bab147d4df7 100644
--- a/pkgs/development/cuda-modules/nvcc-compatibilities.nix
+++ b/pkgs/development/cuda-modules/nvcc-compatibilities.nix
@@ -117,7 +117,6 @@ let
       clangMaxMajorVersion = "16";
     };
 
-
     # No changes from 12.2 to 12.3
     "12.3" = attrs."12.2";
 
