From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/34] cuda-modules/setup-hooks: introduce helper function and add comments about callPackage
Date: Wed, 10 Jan 2024 02:36:44 +0000
Message-ID: <279952.patch.c86cead24784@nixpkgs.nixlore.dev>
In-Reply-To: <279952@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952/commits/c86cead2478428d1d73535bf801120576b87df3f
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/setup-hooks/extension.nix    | 136 +++++++++---------
 1 file changed, 69 insertions(+), 67 deletions(-)

diff --git a/pkgs/development/cuda-modules/setup-hooks/extension.nix b/pkgs/development/cuda-modules/setup-hooks/extension.nix
index b9afd4f1998c..32483c9e200e 100644
--- a/pkgs/development/cuda-modules/setup-hooks/extension.nix
+++ b/pkgs/development/cuda-modules/setup-hooks/extension.nix
@@ -1,67 +1,67 @@
-final: _: {
+let
+  createSetupHooks =
+    setupHooksAttrs: final: prev:
+    let
+      # It is imperative that we use `final.callPackage` to create these setup hooks, as it allows us access to the spliced
+      # package sets.
+      inherit (final) callPackage;
+
+      # NOTE(@connorbaker): We MUST use `lib` from `prev` because the attribute names CAN NOT depend on `final`.
+      inherit (prev.lib.attrsets) mapAttrs;
+
+      aliases = {
+        # Deprecated: an alias kept for compatibility. Consider removing after 24.11
+        autoAddOpenGLRunpathHook = final.autoAddDriverRunpath;
+      };
+    in
+    mapAttrs (_: value: callPackage value { }) setupHooksAttrs // aliases;
+in
+createSetupHooks {
   # Helper hook used in both autoAddCudaCompatRunpath and
   # autoAddDriverRunpath that applies a generic patching action to all elf
   # files with a dynamic linking section.
   autoFixElfFiles =
-    final.callPackage
-      (
-        {makeSetupHook}:
-         makeSetupHook
-          {
-            name = "auto-fix-elf-files";
-          }
-          ./auto-fix-elf-files.sh
-      )
-      {};
+    { makeSetupHook }: makeSetupHook { name = "auto-fix-elf-files"; } ./auto-fix-elf-files.sh;
 
   # Internal hook, used by cudatoolkit and cuda redist packages
   # to accommodate automatic CUDAToolkit_ROOT construction
   markForCudatoolkitRootHook =
-    final.callPackage
-      (
-        {makeSetupHook}:
-        makeSetupHook {name = "mark-for-cudatoolkit-root-hook";} ./mark-for-cudatoolkit-root-hook.sh
-      )
-      {};
+    { makeSetupHook }:
+    makeSetupHook { name = "mark-for-cudatoolkit-root-hook"; } ./mark-for-cudatoolkit-root-hook.sh;
 
   # Currently propagated by cuda_nvcc or cudatoolkit, rather than used directly
   setupCudaHook =
-    (final.callPackage
-      (
-        {makeSetupHook, backendStdenv}:
-        makeSetupHook
-          {
-            name = "setup-cuda-hook";
-
-            substitutions.setupCudaHook = placeholder "out";
+    { backendStdenv, makeSetupHook }:
+    makeSetupHook
+      {
+        name = "setup-cuda-hook";
 
-            # Point NVCC at a compatible compiler
-            substitutions.ccRoot = "${backendStdenv.cc}";
-
-            # Required in addition to ccRoot as otherwise bin/gcc is looked up
-            # when building CMakeCUDACompilerId.cu
-            substitutions.ccFullPath = "${backendStdenv.cc}/bin/${backendStdenv.cc.targetPrefix}c++";
-          }
-          ./setup-cuda-hook.sh
-      )
-      {}
-    );
+        substitutions = {
+          # Required in addition to ccRoot as otherwise bin/gcc is looked up
+          # when building CMakeCUDACompilerId.cu
+          ccFullPath = "${backendStdenv.cc}/bin/${backendStdenv.cc.targetPrefix}c++";
+          # Point NVCC at a compatible compiler
+          ccRoot = "${backendStdenv.cc}";
+          setupCudaHook = placeholder "out";
+        };
+      }
+      ./setup-cuda-hook.sh;
 
   autoAddDriverRunpath =
-    final.callPackage
-      (
-        {addDriverRunpath, autoFixElfFiles, makeSetupHook}:
-        makeSetupHook
-          {
-            name = "auto-add-opengl-runpath-hook";
-            propagatedBuildInputs = [addDriverRunpath autoFixElfFiles];
-          }
-          ./auto-add-driver-runpath-hook.sh
-      )
-      {};
-
-  # Deprecated: an alias kept for compatibility. Consider removing after 24.11
-  autoAddOpenGLRunpathHook = final.autoAddDriverRunpath;
+    {
+      addDriverRunpath,
+      autoFixElfFiles,
+      makeSetupHook,
+    }:
+    makeSetupHook
+      {
+        name = "auto-add-opengl-runpath-hook";
+        propagatedBuildInputs = [
+          addDriverRunpath
+          autoFixElfFiles
+        ];
+      }
+      ./auto-add-driver-runpath-hook.sh;
 
   # autoAddCudaCompatRunpath hook must be added AFTER `setupCudaHook`. Both
   # hooks prepend a path with `libcuda.so` to the `DT_RUNPATH` section of
@@ -69,23 +69,25 @@ final: _: {
   # it doesn't have any effect) and thus appear first. Meaning this hook must be
   # executed last.
   autoAddCudaCompatRunpath =
-    final.callPackage
-      (
-        {makeSetupHook, autoFixElfFiles, lib, flags, cuda_compat ? null }:
-        makeSetupHook
-          {
-            name = "auto-add-cuda-compat-runpath-hook";
-            propagatedBuildInputs = [autoFixElfFiles];
+    {
+      autoFixElfFiles,
+      cuda_compat ? null,
+      flags,
+      lib,
+      makeSetupHook,
+    }:
+    makeSetupHook
+      {
+        name = "auto-add-cuda-compat-runpath-hook";
+        propagatedBuildInputs = [ autoFixElfFiles ];
 
-            substitutions.libcudaPath = lib.optionalString flags.isJetsonBuild "${cuda_compat}/compat";
+        substitutions.libcudaPath = lib.optionalString flags.isJetsonBuild "${cuda_compat}/compat";
 
-            meta = {
-              broken = !flags.isJetsonBuild;
-              badPlatforms = lib.optionals (cuda_compat == null) lib.platforms.all;
-              platforms = cuda_compat.meta.platforms or [ ];
-            };
-          }
-          ./auto-add-cuda-compat-runpath.sh
-      )
-      {};
+        meta = {
+          broken = !flags.isJetsonBuild;
+          badPlatforms = lib.optionals (cuda_compat == null) lib.platforms.all;
+          platforms = cuda_compat.meta.platforms or [ ];
+        };
+      }
+      ./auto-add-cuda-compat-runpath.sh;
 }
