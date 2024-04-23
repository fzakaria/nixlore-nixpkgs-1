From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/71] cudaPackages: NOTE ON OUTPUTS
Date: Tue, 23 Apr 2024 03:54:18 +0000
Message-ID: <306172.patch.b1491ee01912@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/b1491ee019127748f9b104254d5f76d10572b310
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to the work of SomeoneSerge, the lib.get* family of output selectors now work!

In order to keep closure sizes small, the `dev` output propagates only `bin`, `include`, and
`lib` outputs. The `include` output is new -- it is the `include` directory, and was separated
out from the `dev` output to allow for more granular dependencies between derivations. As an example,
cuda_cudart.include depends on cuda_nvcc.include and cuda_cccl.include, but adding a dependency on
the dev output of either would greatly increase the size of the closure relative to the tiny header files.

Since `dev` is the default output selected by `make-derivation.nix`, in general the `lib.get*` family of
functions should only be necessary for retrieving an output which contains a specific directory. This happens
frequently when trying to slim down a closure (retrieving only the `include` output) or because you need the
full path to a directory (e.g., `(lib.getLib cuda_cudart) + "/lib"`).
---
 .../cuda-modules/manifest-builder/default.nix | 127 ++++++++++--------
 .../overrides/cublasmp/libcublasmp.nix        |  14 +-
 .../overrides/cuda/cuda_cudart.nix            |  11 +-
 .../overrides/cuda/cuda_demo_suite.nix        |  24 ++--
 .../cuda-modules/overrides/cuda/cuda_nvcc.nix |  88 +++++-------
 .../overrides/cuda/cuda_nvprof.nix            |   5 +-
 .../cuda-modules/overrides/cuda/libcufile.nix |  15 +--
 .../overrides/cuda/libcusolver.nix            |   8 +-
 .../overrides/cuda/libcusparse.nix            |   4 +-
 .../overrides/cuda/nsight_systems.nix         |   4 +-
 .../cuda-modules/overrides/cudnn/cudnn.nix    |   3 +-
 .../overrides/cudnn/cudnn_samples.nix         |   8 +-
 .../overrides/cuquantum/cuquantum.nix         |   8 +-
 .../overrides/cusolvermp/libcusolvermp.nix    |  18 +--
 .../overrides/cusparselt/libcusparse_lt.nix   |   3 +-
 .../overrides/cutensor/libcutensor.nix        |   5 +-
 .../overrides/tensorrt/tensorrt/package.nix   |   8 +-
 .../packages/cuda-library-samples.nix         |   4 +-
 .../cuda-modules/packages/nccl-tests.nix      |  28 ++--
 .../cuda-modules/packages/nccl.nix            |  36 +++--
 .../cuda-modules/packages/saxpy/package.nix   |   6 +-
 .../redist-index/types/feature/outputs.nix    |   8 +-
 22 files changed, 198 insertions(+), 237 deletions(-)

diff --git a/pkgs/development/cuda-modules/manifest-builder/default.nix b/pkgs/development/cuda-modules/manifest-builder/default.nix
index 8ff1556882b0..85aad0f17f55 100644
--- a/pkgs/development/cuda-modules/manifest-builder/default.nix
+++ b/pkgs/development/cuda-modules/manifest-builder/default.nix
@@ -25,18 +25,29 @@
 }:
 let
   inherit (lib)
-    attrsets
     licenses
-    lists
     platforms
     sourceTypes
-    strings
     teams
-    trivial
     ;
+
+  inherit (lib.attrsets) attrValues genAttrs optionalAttrs;
+  inherit (lib.lists)
+    any
+    elem
+    findFirstIndex
+    intersectLists
+    optionals
+    subtractLists
+    unique
+    ;
+  inherit (lib.strings) concatMapStringsSep optionalString;
+  inherit (lib.trivial) id warn;
+
   # Order is important here so we use a list.
   possibleOutputs = [
     "bin"
+    "include"
     "lib"
     "static"
     "dev"
@@ -47,13 +58,14 @@ let
   ];
   # lists.intersectLists iterates over the second list, checking if the elements are in the first list.
   # As such, the order of the output is dictated by the order of the second list.
-  componentOutputs = lists.intersectLists packageInfo.feature.outputs possibleOutputs;
+  componentOutputs = intersectLists packageInfo.feature.outputs possibleOutputs;
 in
 backendStdenv.mkDerivation (
   finalAttrs:
   let
-    isBadPlatform = lists.any trivial.id (attrsets.attrValues finalAttrs.badPlatformsConditions);
-    isBroken = lists.any trivial.id (attrsets.attrValues finalAttrs.brokenConditions);
+    isBadPlatform = any id (attrValues finalAttrs.badPlatformsConditions);
+    isBroken = any id (attrValues finalAttrs.brokenConditions);
+    hasStubs = elem "stubs" finalAttrs.outputs;
   in
   {
     # NOTE: Even though there's no actual buildPhase going on here, the derivations of the
@@ -74,6 +86,22 @@ backendStdenv.mkDerivation (
 
     outputs = [ "out" ] ++ componentOutputs;
 
+    # NOTE: Because the `dev` output is special in Nixpkgs -- make-derivation.nix uses it as the default if
+    # it is present -- we must ensure that it brings in the expected dependencies. For us, this means that `dev`
+    # should include `bin`, `include`, and `lib` -- `static` is notably absent because it is quite large.
+    # Additionally, we include `stubs`, as it simplifies the use of packages.
+    propagatedBuildOutputs = intersectLists (
+      [
+        "bin"
+        "include"
+        "lib"
+      ]
+      ++ optionals hasStubs [ "stubs" ]
+    ) finalAttrs.outputs;
+
+    # We have a separate output for include files; don't use the dev output.
+    outputInclude = "include";
+
     # Traversed in the order of the outputs speficied in outputs;
     # entries are skipped if they don't exist in outputs.
     outputToPatterns = {
@@ -83,6 +111,7 @@ backendStdenv.mkDerivation (
         "**/*.pc"
         "**/*.cmake"
       ];
+      include = [ "include" ];
       lib = [
         "lib"
         "lib64"
@@ -107,13 +136,13 @@ backendStdenv.mkDerivation (
     # because attempts to access attributes on the package will cause evaluation errors.
     brokenConditions = {
       # Unclear how this is handled by Nix internals.
-      "Duplicate entries in outputs" = finalAttrs.outputs != lists.unique finalAttrs.outputs;
+      "Duplicate entries in outputs" = finalAttrs.outputs != unique finalAttrs.outputs;
       # Typically this results in the static output being empty, as all libraries are moved
       # back to the lib output.
       "lib output follows static output" =
         let
-          libIndex = lists.findFirstIndex (x: x == "lib") null finalAttrs.outputs;
-          staticIndex = lists.findFirstIndex (x: x == "static") null finalAttrs.outputs;
+          libIndex = findFirstIndex (x: x == "lib") null finalAttrs.outputs;
+          staticIndex = findFirstIndex (x: x == "static") null finalAttrs.outputs;
         in
         libIndex != null && staticIndex != null && libIndex > staticIndex;
     };
@@ -176,7 +205,7 @@ backendStdenv.mkDerivation (
       # autoAddCudaCompatRunpath depends on cuda_compat and would cause
       # infinite recursion if applied to `cuda_compat` itself (beside the fact
       # that it doesn't make sense in the first place)
-      ++ lists.optionals (finalAttrs.pname != "cuda_compat" && flags.isJetsonBuild) [
+      ++ optionals (finalAttrs.pname != "cuda_compat" && flags.isJetsonBuild) [
         # autoAddCudaCompatRunpath must appear AFTER autoAddDriverRunpath.
         # See its documentation in ./setup-hooks/extension.nix.
         autoAddCudaCompatRunpath
@@ -206,14 +235,14 @@ backendStdenv.mkDerivation (
             template = pattern: ''moveToOutput "${pattern}" "${"$" + output}"'';
             patterns = finalAttrs.outputToPatterns.${output} or [ ];
           in
-          strings.concatMapStringsSep "\n" template patterns;
+          concatMapStringsSep "\n" template patterns;
       in
       # Pre-install hook
       ''
         runHook preInstall
       ''
       # Handle the existence of libPath, which requires us to re-arrange the lib directory.
-      + strings.optionalString (libPath != null) ''
+      + optionalString (libPath != null) ''
         full_lib_path="lib/${libPath}"
         if [[ ! -d "$full_lib_path" ]]; then
           echo "${finalAttrs.pname}: '$full_lib_path' does not exist, only found:" >&2
@@ -233,7 +262,7 @@ backendStdenv.mkDerivation (
       ''
       # Move the outputs into their respective outputs.
       + ''
-        ${strings.concatMapStringsSep "\n" mkMoveToOutputCommand (builtins.tail finalAttrs.outputs)}
+        ${concatMapStringsSep "\n" mkMoveToOutputCommand (builtins.tail finalAttrs.outputs)}
       ''
       # If there's a `stubs` output, add the setupCudaStubsHook to it.
       # NOTE:
@@ -242,7 +271,7 @@ backendStdenv.mkDerivation (
       #   One way to get around that problem is to template the script inside a phase, like we do here, so the package
       #   itself maintains the store path of the `stubs` output, and we don't cross derivation boundaries, causing
       #   infinite recursion.
-      + strings.optionalString (lists.elem "stubs" finalAttrs.outputs) ''
+      + optionalString hasStubs ''
         mkdir -p "$stubs/nix-support"
         cat "${./setup-cuda-stubs-hook.sh}" >> "$stubs/nix-support/setup-hook"
         substituteInPlace "$stubs/nix-support/setup-hook" \
@@ -274,35 +303,30 @@ backendStdenv.mkDerivation (
       "libcuda.so.*"
     ];
 
-    # _multioutPropagateDev() currently expects a space-separated string rather than an array
+    # TODO(@connorbaker): https://github.com/NixOS/nixpkgs/issues/323126.
+    # _multioutPropagateDev() currently expects a space-separated string rather than an array.
+    # Because it is a postFixup hook, we correct it in preFixup.
     preFixup = ''
       export propagatedBuildOutputs="''${propagatedBuildOutputs[@]}"
     '';
 
-    # Propagate all outputs, including `static`
-    propagatedBuildOutputs = builtins.filter (x: x != "dev") finalAttrs.outputs;
-
-    # Kept in case overrides assume postPhases have already been defined
-    # postPhases = [ "postPatchelf" ];
-    # postPatchelf = ''
-    #   true
-    # '';
-
-    # The `out` output should largely be empty save for nix-support/propagated-build-inputs.
-    # In effect, this allows us to make `out` depend on all the other components.
-    # Add all outputs but out and dev to propagated-build-inputs in out.
-    # Dev should contain a reference to out, so we don't need to add it.
-    # NOTE: We must use printWords to ensure the output is a single line.
-    # See addPkg in ./pkgs/build-support/buildenv/builder.pl -- it splits on spaces.
-    # postFixup = ''
-    #   mkdir -p "$out/nix-support"
-    #   for output in $(getAllOutputNames); do
-    #     # Skip out output to avoid a cycle
-    #     [[ "$output" == out ]] && continue
-    #     echo "Adding $output to out's propagated-build-inputs"
-    #     printWords "''${!output}" >> "$out/nix-support/propagated-build-inputs"
-    #   done
-    # '';
+    postFixup =
+      # The `out` output should largely be empty save for nix-support/propagated-build-inputs.
+      # In effect, this allows us to make `out` depend on all the other components.
+      ''
+        mkdir -p "$out/nix-support"
+      ''
+      # NOTE: We must use printWords to ensure the output is a single line.
+      # See addPkg in ./pkgs/build-support/buildenv/builder.pl -- it splits on spaces.
+      + ''
+        for output in $(getAllOutputNames); do
+          # Skip out and dev outputs
+          [[ "$output" == "out" ]] && continue
+          # Propagate the other components to the out output
+          echo "Adding $output to out's propagated-build-inputs"
+          printWords "''${!output}" >> "$out/nix-support/propagated-build-inputs"
+        done
+      '';
 
     passthru =
       # Make the CUDA-patched stdenv available
@@ -313,12 +337,12 @@ backendStdenv.mkDerivation (
       # This way, if a consumer of a redist package attempts to access an output which doesn't exist on their platform
       # or configuration, they get an error message about the package being broken or unsupported *instead of* a missing
       # attribute error.
-      // attrsets.optionalAttrs (isBroken || isBadPlatform) (
+      // optionalAttrs (isBroken || isBadPlatform) (
         let
           # Subtract finalAttrs.outputs *from* possibleOutputs to get the outputs that are not in finalAttrs.outputs.
-          invalidOutputs = lists.subtractLists finalAttrs.outputs possibleOutputs;
+          invalidOutputs = subtractLists finalAttrs.outputs possibleOutputs;
         in
-        attrsets.genAttrs invalidOutputs (
+        genAttrs invalidOutputs (
           output:
           let
             # Create a variant of the package which is both marked as broken and unsupported.
@@ -331,30 +355,17 @@ backendStdenv.mkDerivation (
               };
             });
           in
-          trivial.warn "${finalAttrs.name}.${output} does not exist" packageMarkedAsBrokenAndUnsupported
+          warn "${finalAttrs.name}.${output} does not exist" packageMarkedAsBrokenAndUnsupported
         )
       );
 
-    # Setting propagatedBuildInputs to false will prevent outputs known to the multiple-outputs
-    # from depending on `out` by default.
-    # https://github.com/NixOS/nixpkgs/blob/2920b6fc16a9ed5d51429e94238b28306ceda79e/pkgs/build-support/setup-hooks/multiple-outputs.sh#L196
-    # Indeed, we want to do the opposite -- fat "out" outputs that contain all the other outputs.
-    # propagatedBuildOutputs = false;
-
-    # NOTE: This breaks getOutput and the like, but that isn't a bad thing because it means we don't have to
-    # worry about the `dev` component being used by default by make-derivation.nix.
-    # outputSpecified = true;
-
     meta = {
       description = "${releaseInfo.name}. By downloading and using the packages you accept the terms and conditions of the ${finalAttrs.meta.license.shortName}";
       sourceProvenance = [ sourceTypes.binaryNativeCode ];
       broken = isBroken;
-      badPlatforms = lists.optionals isBadPlatform platforms.all;
+      badPlatforms = optionals isBadPlatform platforms.all;
       license = licenses.unfree;
       maintainers = teams.cuda.members;
-      # NOTE: If we do not set the outputsToInstall attribute, the default output is "bin".
-      # https://github.com/NixOS/nixpkgs/blob/3b6f808dc92d20687c315f4d443098960301b2c0/pkgs/stdenv/generic/check-meta.nix#L446-L482
-      # outputsToInstall = [ "out" ];
     };
   }
 )
diff --git a/pkgs/development/cuda-modules/overrides/cublasmp/libcublasmp.nix b/pkgs/development/cuda-modules/overrides/cublasmp/libcublasmp.nix
index b3351a845bd0..4430a4218edd 100644
--- a/pkgs/development/cuda-modules/overrides/cublasmp/libcublasmp.nix
+++ b/pkgs/development/cuda-modules/overrides/cublasmp/libcublasmp.nix
@@ -4,20 +4,14 @@
   libcublas ? null,
   utils,
 }:
-let
-  inherit (lib.attrsets) getLib;
-  inherit (lib.lists) map;
-in
 prevAttrs: {
   badPlatformsConditions =
     prevAttrs.badPlatformsConditions
     // utils.mkMissingPackagesBadPlatformsConditions { inherit libcal libcublas; };
   # TODO: Looks like the minimum supported capability is 7.0 as of the latest:
   # https://docs.nvidia.com/cuda/cublasmp/getting_started/index.html
-  buildInputs =
-    prevAttrs.buildInputs or [ ]
-    ++ (map getLib [
-      libcal
-      libcublas
-    ]);
+  buildInputs = prevAttrs.buildInputs or [ ] ++ [
+    libcal
+    libcublas
+  ];
 }
diff --git a/pkgs/development/cuda-modules/overrides/cuda/cuda_cudart.nix b/pkgs/development/cuda-modules/overrides/cuda/cuda_cudart.nix
index 384311ea783c..686be7fbadf0 100644
--- a/pkgs/development/cuda-modules/overrides/cuda/cuda_cudart.nix
+++ b/pkgs/development/cuda-modules/overrides/cuda/cuda_cudart.nix
@@ -6,10 +6,13 @@
   utils,
 }:
 let
-  inherit (lib.attrsets) getDev;
+  inherit (lib.attrsets) getOutput;
   inherit (lib.strings) optionalString;
 in
 finalAttrs: prevAttrs: {
+  # Include the static libraries as well since CMake needs them during the configure phase.
+  propagatedBuildOutputs = prevAttrs.propagatedBuildOutputs ++ [ "static" ];
+
   # The libcuda stub's pkg-config doesn't follow the general pattern:
   postPatch =
     prevAttrs.postPatch or ""
@@ -35,15 +38,15 @@ finalAttrs: prevAttrs: {
     # NOTE: Make sure to guard against the assert running when the package isn't available.
     + optionalString finalAttrs.finalPackage.meta.available (
       ''
-        mkdir -p "''${!outputDev}/nix-support"
+        mkdir -p "''${!outputInclude}/nix-support"
       ''
       # cuda_cudart.dev depends on crt/host_config.h, which is from cuda_nvcc.dev.
       + optionalString cuda_nvcc.meta.available (''
-        printWords "${getDev cuda_nvcc}" >> "''${!outputDev}/nix-support/propagated-build-inputs"
+        printWords "${getOutput "include" cuda_nvcc}" >> "''${!outputInclude}/nix-support/propagated-build-inputs"
       '')
       # cuda_cuadrt.dev has include/cuda_fp16.h which requires cuda_cccl.dev's include/nv/target
       + optionalString (cuda_cccl != null && cuda_cccl.meta.available) (''
-        printWords "${getDev cuda_cccl}" >> "''${!outputDev}/nix-support/propagated-build-inputs"
+        printWords "${getOutput "include" cuda_cccl}" >> "''${!outputInclude}/nix-support/propagated-build-inputs"
       '')
     );
 }
diff --git a/pkgs/development/cuda-modules/overrides/cuda/cuda_demo_suite.nix b/pkgs/development/cuda-modules/overrides/cuda/cuda_demo_suite.nix
index b9dd048d97fc..17f991be4bbe 100644
--- a/pkgs/development/cuda-modules/overrides/cuda/cuda_demo_suite.nix
+++ b/pkgs/development/cuda-modules/overrides/cuda/cuda_demo_suite.nix
@@ -7,21 +7,13 @@
   libglvnd,
   mesa,
 }:
-let
-  inherit (lib.attrsets) getLib;
-  inherit (lib.lists) map;
-in
 prevAttrs: {
-  buildInputs =
-    prevAttrs.buildInputs
-    ++ (map getLib [
-      libcufft
-      libcurand
-    ])
-    ++ [
-      libGLU
-      libglut
-      libglvnd
-      mesa
-    ];
+  buildInputs = prevAttrs.buildInputs ++ [
+    libcufft
+    libcurand
+    libGLU
+    libglut
+    libglvnd
+    mesa
+  ];
 }
diff --git a/pkgs/development/cuda-modules/overrides/cuda/cuda_nvcc.nix b/pkgs/development/cuda-modules/overrides/cuda/cuda_nvcc.nix
index eb4bc6ec2ffc..978d92b67bfa 100644
--- a/pkgs/development/cuda-modules/overrides/cuda/cuda_nvcc.nix
+++ b/pkgs/development/cuda-modules/overrides/cuda/cuda_nvcc.nix
@@ -8,19 +8,10 @@
   utils,
 }:
 let
-  inherit (lib.lists) elem filter optionals;
+  inherit (lib.lists) optionals;
   inherit (lib.strings) concatStringsSep optionalString;
 in
 finalAttrs: prevAttrs: {
-  # Merge "bin" and "dev" into "out" to avoid circular references
-  outputs = filter (
-    x:
-    !(elem x [
-      "dev"
-      "bin"
-    ])
-  ) prevAttrs.outputs;
-
   # Patch the nvcc.profile.
   # Syntax:
   # - `=` for assignment,
@@ -78,6 +69,15 @@ finalAttrs: prevAttrs: {
   postInstall =
     (prevAttrs.postInstall or "")
     + optionalString finalAttrs.finalPackage.meta.available (
+      # Always move the nvvm directory to the bin output.
+      ''
+        moveToOutput "nvvm" "''${!outputBin}"
+        mv "''${!outputBin}/nvvm/lib64" "''${!outputBin}/nvvm/lib"
+      ''
+      # Create a directory for our manual propagation.
+      + ''
+        mkdir -p "''${!outputBin}/nix-support"
+      ''
       # Add setupCudaHook to the propagatedBuildInputs of the bin output.
       # NOTE(@connorbaker):
       # Though it might seem odd or counter-intuitive to add the setup hook to `propagatedBuildInputs` instead of
@@ -85,14 +85,32 @@ finalAttrs: prevAttrs: {
       # `propagatedNativeBuildInputs`, it stops being propagated to downstream packages during their build because
       # setup hooks in `propagatedNativeBuildInputs` are not designed to affect the runtime or build environment of
       # dependencies; they are only meant to affect the build environment of the package that directly includes them.
-      ''
-        mkdir -p "''${!outputBin}/nix-support"
+      + ''
         printWords "${setupCudaHook}" >> "''${!outputBin}/nix-support/propagated-build-inputs"
       ''
-      # Always move the nvvm directory to the bin output.
+      # Add the dependency on backendStdenv.cc to the nvcc.profile and native-propagated-build-inputs.
+      # NOTE: No need to add a dependency on `newNvvmDir` since it's already in the bin output.
       + ''
-        moveToOutput "nvvm" "''${!outputBin}"
-        mv "''${!outputBin}/nvvm/lib64" "''${!outputBin}/nvvm/lib"
+        printWords "${backendStdenv.cc}" >> "''${!outputBin}/nix-support/native-propagated-build-inputs"
+      ''
+      # Unconditional patching to remove the use of $(_TARGET_SIZE_) since we don't use lib64 in Nixpkgs
+      + ''
+        substituteInPlace "''${!outputBin}/bin/nvcc.profile" \
+          --replace-fail \
+            '$(_TARGET_SIZE_)' \
+            ""
+      ''
+      # Unconditional patching to switch to the correct include paths.
+      # NOTE: _TARGET_DIR_ appears to be used for the target architecture, which is relevant for cross-compilation.
+      + ''
+        substituteInPlace "''${!outputBin}/bin/nvcc.profile" \
+          --replace-fail \
+            '$(TOP)/$(_TARGET_DIR_)/include' \
+            "''${!outputInclude}/include"
+      ''
+      # Add the dependency on the include output to the nvcc.profile.
+      + ''
+        printWords "''${!outputInclude}" >> "''${!outputBin}/nix-support/native-propagated-build-inputs"
       ''
       # Fixup the nvcc.profile to use the correct paths for the backend compiler and NVVM.
       + (
@@ -105,29 +123,17 @@ finalAttrs: prevAttrs: {
           );
           newNvvmDir = ''''${!outputBin}/nvvm'';
         in
-        # Unconditional patching to remove the use of $(_TARGET_SIZE_) since we don't use lib64 in Nixpkgs
-        ''
-          substituteInPlace "''${!outputBin}/bin/nvcc.profile" \
-            --replace-fail \
-              '$(_TARGET_SIZE_)' \
-              ""
-        ''
         # Unconditional patching to switch to the correct NVVM paths.
         # NOTE: In our replacement substitution, we use double quotes to allow for variable expansion.
         # NOTE: We use a trailing slash only on the NVVM directory replacement to prevent partial matches.
-        + ''
+        ''
           substituteInPlace "''${!outputBin}/bin/nvcc.profile" \
             --replace-fail \
               '${oldNvvmDir}/' \
               "${newNvvmDir}/"
         ''
-        # Add the dependency on backendStdenv.cc to the nvcc.profile and native-propagated-build-inputs.
-        # NOTE: No need to add a dependency on `newNvvmDir` since it's already in the bin output.
-        + ''
-          mkdir -p "''${!outputBin}/nix-support"
-          printWords "${backendStdenv.cc}" >> "''${!outputBin}/nix-support/native-propagated-build-inputs"
-        ''
         # Add the dependency on backendStdenv.cc and the new NVVM directories to the nvcc.profile.
+        # NOTE: Escape the dollar sign in the variable expansion to prevent early expansion.
         + ''
           cat << EOF >> "''${!outputBin}/bin/nvcc.profile"
 
@@ -135,31 +141,11 @@ finalAttrs: prevAttrs: {
           PATH += "${backendStdenv.cc}/bin":
 
           # Expose the split-out nvvm
-          LIBRARIES =+ $(_SPACE_) "-L${newNvvmDir}/lib"
-          INCLUDES =+ $(_SPACE_) "-I${newNvvmDir}/include"
+          LIBRARIES =+ \$(_SPACE_) "-L${newNvvmDir}/lib"
+          INCLUDES =+ \$(_SPACE_) "-I${newNvvmDir}/include"
           EOF
         ''
       )
-      # Fixup the nvcc.profile to use the correct include paths.
-      + (
-        let
-          # NOTE: _TARGET_DIR_ appears to be used for the target architecture, which is relevant for cross-compilation.
-          oldIncludeDir = "$(TOP)/$(_TARGET_DIR_)/include";
-          newIncludeDir = ''''${!outputDev}/include'';
-        in
-        # Unconditional patching to switch to the correct include paths.
-        ''
-          substituteInPlace "''${!outputBin}/bin/nvcc.profile" \
-            --replace-fail \
-              '${oldIncludeDir}' \
-              "${newIncludeDir}"
-        ''
-        # Add the dependency on the dev output to the nvcc.profile.
-        + ''
-          mkdir -p "''${!outputBin}/nix-support"
-          printWords "''${!outputDev}" >> "''${!outputBin}/nix-support/native-propagated-build-inputs"
-        ''
-      )
     );
 
   # The nvcc and cicc binaries contain hard-coded references to /usr
diff --git a/pkgs/development/cuda-modules/overrides/cuda/cuda_nvprof.nix b/pkgs/development/cuda-modules/overrides/cuda/cuda_nvprof.nix
index c1d984f29e59..bfb568e69c81 100644
--- a/pkgs/development/cuda-modules/overrides/cuda/cuda_nvprof.nix
+++ b/pkgs/development/cuda-modules/overrides/cuda/cuda_nvprof.nix
@@ -1,8 +1,5 @@
 { cuda_cupti, lib }:
-let
-  inherit (lib.attrsets) getLib;
-in
 prevAttrs: {
   allowFHSReferences = true;
-  buildInputs = prevAttrs.buildInputs ++ [ (getLib cuda_cupti) ];
+  buildInputs = prevAttrs.buildInputs ++ [ cuda_cupti ];
 }
diff --git a/pkgs/development/cuda-modules/overrides/cuda/libcufile.nix b/pkgs/development/cuda-modules/overrides/cuda/libcufile.nix
index 08d8e8ee638b..f9fef1be2f9b 100644
--- a/pkgs/development/cuda-modules/overrides/cuda/libcufile.nix
+++ b/pkgs/development/cuda-modules/overrides/cuda/libcufile.nix
@@ -5,18 +5,13 @@
   numactl,
   rdma-core,
 }:
-let
-  inherit (lib.attrsets) getLib;
-in
 prevAttrs: {
   allowFHSReferences = true;
-  buildInputs =
-    prevAttrs.buildInputs
-    ++ [ (getLib libcublas) ]
-    ++ [
-      numactl
-      rdma-core
-    ];
+  buildInputs = prevAttrs.buildInputs ++ [
+    libcublas
+    numactl
+    rdma-core
+  ];
   # Before 11.7 libcufile depends on itself for some reason.
   autoPatchelfIgnoreMissingDeps =
     prevAttrs.autoPatchelfIgnoreMissingDeps
diff --git a/pkgs/development/cuda-modules/overrides/cuda/libcusolver.nix b/pkgs/development/cuda-modules/overrides/cuda/libcusolver.nix
index 37a89676c336..ba9cb0e3f67a 100644
--- a/pkgs/development/cuda-modules/overrides/cuda/libcusolver.nix
+++ b/pkgs/development/cuda-modules/overrides/cuda/libcusolver.nix
@@ -7,7 +7,7 @@
   utils,
 }:
 let
-  inherit (lib.attrsets) getLib optionalAttrs;
+  inherit (lib.attrsets) optionalAttrs;
 in
 prevAttrs: {
   badPlatformsConditions =
@@ -20,9 +20,9 @@ prevAttrs: {
   buildInputs =
     prevAttrs.buildInputs
     # Always depends on this
-    ++ [ (getLib libcublas) ]
+    ++ [ libcublas ]
     # Dependency from 12.0 and on
-    ++ lib.lists.optionals (cudaAtLeast "12.0") [ (getLib libnvjitlink) ]
+    ++ lib.lists.optionals (cudaAtLeast "12.0") [ libnvjitlink ]
     # Dependency from 12.1 and on
-    ++ lib.lists.optionals (cudaAtLeast "12.1") [ (getLib libcusparse) ];
+    ++ lib.lists.optionals (cudaAtLeast "12.1") [ libcusparse ];
 }
diff --git a/pkgs/development/cuda-modules/overrides/cuda/libcusparse.nix b/pkgs/development/cuda-modules/overrides/cuda/libcusparse.nix
index 0ad11b5ddf3e..b72ad05c86cf 100644
--- a/pkgs/development/cuda-modules/overrides/cuda/libcusparse.nix
+++ b/pkgs/development/cuda-modules/overrides/cuda/libcusparse.nix
@@ -5,7 +5,7 @@
   utils,
 }:
 let
-  inherit (lib.attrsets) getLib optionalAttrs;
+  inherit (lib.attrsets) optionalAttrs;
 in
 prevAttrs: {
   badPlatformsConditions =
@@ -17,5 +17,5 @@ prevAttrs: {
   buildInputs =
     prevAttrs.buildInputs
     # Dependency from 12.0 and on
-    ++ lib.lists.optionals (cudaAtLeast "12.0") [ (getLib libnvjitlink) ];
+    ++ lib.lists.optionals (cudaAtLeast "12.0") [ libnvjitlink ];
 }
diff --git a/pkgs/development/cuda-modules/overrides/cuda/nsight_systems.nix b/pkgs/development/cuda-modules/overrides/cuda/nsight_systems.nix
index 78cb60e50075..9e1cdbe71f94 100644
--- a/pkgs/development/cuda-modules/overrides/cuda/nsight_systems.nix
+++ b/pkgs/development/cuda-modules/overrides/cuda/nsight_systems.nix
@@ -15,7 +15,7 @@
   xorg,
 }:
 let
-  inherit (lib.attrsets) getOutput optionalAttrs;
+  inherit (lib.attrsets) optionalAttrs;
   inherit (lib.strings) versionOlder versionAtLeast;
 in
 prevAttrs:
@@ -56,7 +56,7 @@ in
   buildInputs = prevAttrs.buildInputs ++ [
     (qt.qtdeclarative or qt.full)
     (qt.qtsvg or qt.full)
-    (getOutput "stubs" cuda_cudart)
+    cuda_cudart
     gst_all_1.gst-plugins-base
     gst_all_1.gstreamer
     nss
diff --git a/pkgs/development/cuda-modules/overrides/cudnn/cudnn.nix b/pkgs/development/cuda-modules/overrides/cudnn/cudnn.nix
index 494b5e04df05..7b3841e823a6 100644
--- a/pkgs/development/cuda-modules/overrides/cudnn/cudnn.nix
+++ b/pkgs/development/cuda-modules/overrides/cudnn/cudnn.nix
@@ -8,7 +8,6 @@
 let
   inherit (cudaPackages) cudatoolkit libcublas;
   inherit (lib) maintainers;
-  inherit (lib.attrsets) getLib;
   inherit (lib.lists) optionals;
   inherit (lib.meta) getExe;
   inherit (lib.strings) optionalString versionAtLeast versionOlder;
@@ -25,7 +24,7 @@ in
     # NOTE: Verions of CUDNN after 9.0 no longer depend on libcublas:
     # https://docs.nvidia.com/deeplearning/cudnn/latest/release-notes.html?highlight=cublas#cudnn-9-0-0
     # However, NVIDIA only provides libcublasLT via the libcublas package.
-    ++ optionals (!useCudatoolkitRunfile) [ (getLib libcublas) ];
+    ++ optionals (!useCudatoolkitRunfile) [ libcublas ];
 
   # Tell autoPatchelf about runtime dependencies. *_infer* libraries only
   # exist in CuDNN 8.
diff --git a/pkgs/development/cuda-modules/overrides/cudnn/cudnn_samples.nix b/pkgs/development/cuda-modules/overrides/cudnn/cudnn_samples.nix
index b59a5f349e2e..9bb1b3839fdf 100644
--- a/pkgs/development/cuda-modules/overrides/cudnn/cudnn_samples.nix
+++ b/pkgs/development/cuda-modules/overrides/cudnn/cudnn_samples.nix
@@ -8,7 +8,6 @@
 }:
 let
   inherit (cudaPackages.utils) mkVersionedPackageName;
-  inherit (lib.attrsets) getDev getLib getOutput;
   inherit (lib.versions) major;
 in
 prevAttrs:
@@ -44,10 +43,7 @@ in
     cuda_nvcc
   ];
   buildInputs = prevAttrs.buildInputs or [ ] ++ [
-    (getDev cuda_cudart)
-    (getLib cuda_cudart)
-    (getOutput "static" cuda_cudart)
-    (getDev desiredCudnn)
-    (getLib desiredCudnn)
+    cuda_cudart
+    desiredCudnn
   ];
 }
diff --git a/pkgs/development/cuda-modules/overrides/cuquantum/cuquantum.nix b/pkgs/development/cuda-modules/overrides/cuquantum/cuquantum.nix
index cd7dd8df5195..e7e0175869ca 100644
--- a/pkgs/development/cuda-modules/overrides/cuquantum/cuquantum.nix
+++ b/pkgs/development/cuda-modules/overrides/cuquantum/cuquantum.nix
@@ -7,7 +7,7 @@
   utils,
 }:
 let
-  inherit (lib.attrsets) getLib optionalAttrs;
+  inherit (lib.attrsets) optionalAttrs;
   inherit (lib.lists) map optionals;
   inherit (lib.strings) versionAtLeast;
   inherit (lib.versions) majorMinor;
@@ -42,10 +42,10 @@ in
     );
   buildInputs =
     prevAttrs.buildInputs or [ ]
-    ++ (map getLib [
+    ++ [
       libcublas
       libcusolver
       libcutensor
-    ])
-    ++ optionals requiresLibCuSparse [ (getLib libcusparse) ];
+    ]
+    ++ optionals requiresLibCuSparse [ libcusparse ];
 }
diff --git a/pkgs/development/cuda-modules/overrides/cusolvermp/libcusolvermp.nix b/pkgs/development/cuda-modules/overrides/cusolvermp/libcusolvermp.nix
index 42390983120a..eb01b39021d3 100644
--- a/pkgs/development/cuda-modules/overrides/cusolvermp/libcusolvermp.nix
+++ b/pkgs/development/cuda-modules/overrides/cusolvermp/libcusolvermp.nix
@@ -6,10 +6,6 @@
   libcusolver ? null,
   utils,
 }:
-let
-  inherit (lib.attrsets) getLib;
-  inherit (lib.lists) map;
-in
 prevAttrs: {
   badPlatformsConditions =
     prevAttrs.badPlatformsConditions
@@ -21,12 +17,10 @@ prevAttrs: {
         libcusolver
         ;
     };
-  buildInputs =
-    prevAttrs.buildInputs or [ ]
-    ++ (map getLib [
-      libcal
-      libcublas
-      libcusolver
-      cuda_cudart
-    ]);
+  buildInputs = prevAttrs.buildInputs or [ ] ++ [
+    libcal
+    libcublas
+    libcusolver
+    cuda_cudart
+  ];
 }
diff --git a/pkgs/development/cuda-modules/overrides/cusparselt/libcusparse_lt.nix b/pkgs/development/cuda-modules/overrides/cusparselt/libcusparse_lt.nix
index 399cb3b49718..3cd47df1022b 100644
--- a/pkgs/development/cuda-modules/overrides/cusparselt/libcusparse_lt.nix
+++ b/pkgs/development/cuda-modules/overrides/cusparselt/libcusparse_lt.nix
@@ -4,7 +4,6 @@
   utils,
 }:
 let
-  inherit (lib.attrsets) getLib;
   inherit (lib.lists) optionals;
   inherit (lib.strings) versionOlder;
 in
@@ -14,5 +13,5 @@ finalAttrs: prevAttrs: {
     // utils.mkMissingPackagesBadPlatformsConditions { inherit cuda_cudart; };
   buildInputs =
     prevAttrs.buildInputs or [ ]
-    ++ optionals (versionOlder finalAttrs.version "0.4") [ (getLib cuda_cudart) ];
+    ++ optionals (versionOlder finalAttrs.version "0.4") [ cuda_cudart ];
 }
diff --git a/pkgs/development/cuda-modules/overrides/cutensor/libcutensor.nix b/pkgs/development/cuda-modules/overrides/cutensor/libcutensor.nix
index cde45d32f31a..21cb8c62e199 100644
--- a/pkgs/development/cuda-modules/overrides/cutensor/libcutensor.nix
+++ b/pkgs/development/cuda-modules/overrides/cutensor/libcutensor.nix
@@ -6,7 +6,6 @@
 }:
 let
   inherit (cudaPackages) cudatoolkit cuda_cudart libcublas;
-  inherit (lib.attrsets) getLib;
   inherit (lib.lists) optionals;
   inherit (lib.strings) hasPrefix;
 in
@@ -16,9 +15,9 @@ finalAttrs: prevAttrs: {
     prevAttrs.buildInputs
     ++ optionals (cudaOlder "11.4") [ cudatoolkit ]
     ++ optionals (cudaAtLeast "11.4") (
-      [ (getLib libcublas) ]
+      [ libcublas ]
       # For some reason, the 1.4.x release of cuTENSOR requires the cudart library.
-      ++ optionals (hasPrefix "1.4" finalAttrs.version) [ (getLib cuda_cudart) ]
+      ++ optionals (hasPrefix "1.4" finalAttrs.version) [ cuda_cudart ]
     );
   meta = prevAttrs.meta // {
     description = "cuTENSOR: A High-Performance CUDA Library For Tensor Primitives";
diff --git a/pkgs/development/cuda-modules/overrides/tensorrt/tensorrt/package.nix b/pkgs/development/cuda-modules/overrides/tensorrt/tensorrt/package.nix
index 44841f0611f5..428d3f95303f 100644
--- a/pkgs/development/cuda-modules/overrides/tensorrt/tensorrt/package.nix
+++ b/pkgs/development/cuda-modules/overrides/tensorrt/tensorrt/package.nix
@@ -8,7 +8,7 @@
   utils,
 }:
 let
-  inherit (lib.attrsets) attrByPath getLib;
+  inherit (lib.attrsets) attrByPath;
   inherit (lib.lists) optionals;
   inherit (lib.meta) getExe';
   inherit (lib.strings) concatStringsSep optionalString;
@@ -54,9 +54,9 @@ prevAttrs: {
 
   buildInputs =
     prevAttrs.buildInputs
-    ++ [ (getLib cudnn) ]
-    ++ optionals finalAttrs.passthru.useCudatoolkitRunfile [ (getLib cudaPackages.cudatoolkit) ]
-    ++ optionals (!finalAttrs.passthru.useCudatoolkitRunfile) [ (getLib cudaPackages.cuda_cudart) ];
+    ++ [ cudnn ]
+    ++ optionals finalAttrs.passthru.useCudatoolkitRunfile [ cudaPackages.cudatoolkit ]
+    ++ optionals (!finalAttrs.passthru.useCudatoolkitRunfile) [ cudaPackages.cuda_cudart ];
 
   preInstall =
     let
diff --git a/pkgs/development/cuda-modules/packages/cuda-library-samples.nix b/pkgs/development/cuda-modules/packages/cuda-library-samples.nix
index 45614bf0154d..11727f4be6ca 100644
--- a/pkgs/development/cuda-modules/packages/cuda-library-samples.nix
+++ b/pkgs/development/cuda-modules/packages/cuda-library-samples.nix
@@ -10,7 +10,7 @@
 }:
 
 let
-  inherit (lib.attrsets) getDev;
+  inherit (lib.attrsets) getOutput;
 
   rev = "5aab680905d853bce0dbad4c488e4f7e9f7b2302";
   src = fetchFromGitHub {
@@ -89,7 +89,7 @@ in
       # CUTENSOR_ROOT is double escaped
       postPatch = ''
         substituteInPlace CMakeLists.txt \
-          --replace-fail "\''${CUTENSOR_ROOT}/include" "${getDev libcutensor}/include"
+          --replace-fail "\''${CUTENSOR_ROOT}/include" "${getOutput "include" libcutensor}/include"
       '';
 
       CUTENSOR_ROOT = libcutensor;
diff --git a/pkgs/development/cuda-modules/packages/nccl-tests.nix b/pkgs/development/cuda-modules/packages/nccl-tests.nix
index e49a5577c165..a17419f14417 100644
--- a/pkgs/development/cuda-modules/packages/nccl-tests.nix
+++ b/pkgs/development/cuda-modules/packages/nccl-tests.nix
@@ -16,6 +16,7 @@
   which,
 }:
 let
+  inherit (lib.lists) optionals;
   inherit (cudaPackages)
     backendStdenv
     cuda_cccl
@@ -23,7 +24,6 @@ let
     cuda_nvcc
     cudatoolkit
     ;
-  inherit (lib.attrsets) getDev;
 in
 backendStdenv.mkDerivation (finalAttrs: {
   name = "cuda${cudaMajorMinorVersion}-${finalAttrs.pname}-${finalAttrs.version}";
@@ -39,29 +39,25 @@ backendStdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  nativeBuildInputs =
-    [ which ]
-    ++ lib.optionals (cudaOlder "11.4") [ cudatoolkit ]
-    ++ lib.optionals (cudaAtLeast "11.4") [ cuda_nvcc ];
+  nativeBuildInputs = [
+    which
+  ] ++ optionals (cudaOlder "11.4") [ cudatoolkit ] ++ optionals (cudaAtLeast "11.4") [ cuda_nvcc ];
 
   buildInputs =
     [ nccl ]
-    ++ lib.optionals (cudaOlder "11.4") [ cudatoolkit ]
-    ++ lib.optionals (cudaAtLeast "11.4") [
-      (getDev cuda_nvcc) # crt/host_config.h
-      cuda_cudart
+    ++ optionals (cudaOlder "11.4") [ cudatoolkit ]
+    ++ optionals (cudaAtLeast "11.4") [ cuda_cudart ]
+    ++ optionals (cudaAtLeast "12.0") [
+      cuda_cccl # <nv/target>
     ]
-    ++ lib.optionals (cudaAtLeast "12.0") [
-      (getDev cuda_cccl) # <nv/target>
-    ]
-    ++ lib.optionals mpiSupport [ mpi ];
+    ++ optionals mpiSupport [ mpi ];
 
   makeFlags =
     [ "NCCL_HOME=${nccl}" ]
-    ++ lib.optionals (cudaOlder "11.4") [ "CUDA_HOME=${cudatoolkit}" ]
+    ++ optionals (cudaOlder "11.4") [ "CUDA_HOME=${cudatoolkit}" ]
     # NOTE: CUDA_HOME is expected to have the bin directory
-    ++ lib.optionals (cudaAtLeast "11.4") [ "CUDA_HOME=${cuda_nvcc}" ]
-    ++ lib.optionals mpiSupport [ "MPI=1" ];
+    ++ optionals (cudaAtLeast "11.4") [ "CUDA_HOME=${cuda_nvcc}" ]
+    ++ optionals mpiSupport [ "MPI=1" ];
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/development/cuda-modules/packages/nccl.nix b/pkgs/development/cuda-modules/packages/nccl.nix
index 5e89e41f3a3c..4829bc02fedc 100644
--- a/pkgs/development/cuda-modules/packages/nccl.nix
+++ b/pkgs/development/cuda-modules/packages/nccl.nix
@@ -23,8 +23,8 @@ let
     cuda_nvcc
     cudatoolkit
     ;
-  inherit (lib.attrsets) attrValues getDev getLib;
-  inherit (lib.lists) any;
+  inherit (lib.attrsets) attrValues getBin getLib getOutput;
+  inherit (lib.lists) any optionals;
   inherit (lib.trivial) id;
 in
 backendStdenv.mkDerivation (finalAttrs: {
@@ -55,27 +55,23 @@ backendStdenv.mkDerivation (finalAttrs: {
     "CUDA versions prior to 11.4 cannot build this version of NCCL" = cudaOlder "11.4";
   };
 
-  nativeBuildInputs =
-    [
-      which
-      autoAddDriverRunpath
-      python3
-    ]
-    ++ lib.optionals (cudaOlder "11.4") [ cudatoolkit ]
-    ++ lib.optionals (cudaAtLeast "11.4") [ cuda_nvcc ];
+  nativeBuildInputs = [
+    which
+    autoAddDriverRunpath
+    python3
+  ] ++ optionals (cudaOlder "11.4") [ cudatoolkit ] ++ optionals (cudaAtLeast "11.4") [ cuda_nvcc ];
 
   buildInputs =
-    lib.optionals (cudaOlder "11.4") [ cudatoolkit ]
-    ++ lib.optionals (cudaAtLeast "11.4") [
+    optionals (cudaOlder "11.4") [ cudatoolkit ]
+    ++ optionals (cudaAtLeast "11.4") [
       cuda_nvcc # crt/host_config.h
-      (getDev cuda_cudart)
-      (getLib cuda_cudart)
+      cuda_cudart
     ]
     # NOTE: CUDA versions in Nixpkgs only use a major and minor version. When we do comparisons
     # against other version, like below, it's important that we use the same format. Otherwise,
     # we'll get incorrect results.
     # For example, lib.versionAtLeast "12.0" "12.0.0" == false.
-    ++ lib.optionals (cudaAtLeast "12.0") [ (getDev cuda_cccl) ];
+    ++ optionals (cudaAtLeast "12.0") [ cuda_cccl ];
 
   env.NIX_CFLAGS_COMPILE = toString [ "-Wno-unused-function" ];
 
@@ -88,15 +84,15 @@ backendStdenv.mkDerivation (finalAttrs: {
       "PREFIX=$(out)"
       "NVCC_GENCODE=${flags.gencodeString}"
     ]
-    ++ lib.optionals (cudaOlder "11.4") [
+    ++ optionals (cudaOlder "11.4") [
       "CUDA_HOME=${cudatoolkit}"
       "CUDA_LIB=${cudatoolkit}/lib"
       "CUDA_INC=${cudatoolkit}/include"
     ]
-    ++ lib.optionals (cudaAtLeast "11.4") [
-      "CUDA_HOME=${cuda_nvcc}"
+    ++ optionals (cudaAtLeast "11.4") [
+      "CUDA_HOME=${getBin cuda_nvcc}"
       "CUDA_LIB=${getLib cuda_cudart}/lib"
-      "CUDA_INC=${getDev cuda_cudart}/include"
+      "CUDA_INC=${getOutput "include" cuda_cudart}/include"
     ];
 
   enableParallelBuilding = true;
@@ -118,7 +114,7 @@ backendStdenv.mkDerivation (finalAttrs: {
     broken = any id (attrValues finalAttrs.brokenConditions);
     # NCCL is not supported on Jetson, because it does not use NVLink or PCI-e for inter-GPU communication.
     # https://forums.developer.nvidia.com/t/can-jetson-orin-support-nccl/232845/9
-    badPlatforms = lib.optionals flags.isJetsonBuild [ "aarch64-linux" ];
+    badPlatforms = optionals flags.isJetsonBuild [ "aarch64-linux" ];
     maintainers =
       with maintainers;
       [
diff --git a/pkgs/development/cuda-modules/packages/saxpy/package.nix b/pkgs/development/cuda-modules/packages/saxpy/package.nix
index e3e0c78cc707..9b84b9f6a35e 100644
--- a/pkgs/development/cuda-modules/packages/saxpy/package.nix
+++ b/pkgs/development/cuda-modules/packages/saxpy/package.nix
@@ -17,7 +17,6 @@ let
     flags
     libcublas
     ;
-  inherit (lib.attrsets) getDev getLib;
   inherit (lib.lists) optionals;
   inherit (lib.strings) cmakeBool cmakeFeature;
   fs = lib.fileset;
@@ -47,10 +46,9 @@ backendStdenv.mkDerivation (finalAttrs: {
     optionals (cudaOlder "11.4") [ cudatoolkit ]
     ++ optionals (cudaAtLeast "11.4") [
       cuda_cudart
-      (getDev libcublas)
-      (getLib libcublas)
+      libcublas
     ]
-    ++ optionals (cudaAtLeast "12.0") [ (getDev cuda_cccl) ];
+    ++ optionals (cudaAtLeast "12.0") [ cuda_cccl ];
 
   cmakeFlags = [
     (cmakeBool "CMAKE_VERBOSE_MAKEFILE" true)
diff --git a/pkgs/development/cuda-modules/redist-index/types/feature/outputs.nix b/pkgs/development/cuda-modules/redist-index/types/feature/outputs.nix
index 990b3f569423..00af51f80461 100644
--- a/pkgs/development/cuda-modules/redist-index/types/feature/outputs.nix
+++ b/pkgs/development/cuda-modules/redist-index/types/feature/outputs.nix
@@ -16,12 +16,15 @@ in
 
         A `dev` output requires that we have at least one of the following non-empty directories:
 
-        - `include`
         - `lib/pkgconfig`
         - `share/pkgconfig`
         - `lib/cmake`
         - `share/aclocal`
 
+        NOTE: Absent from this list is `include`, which is handled by the `include` output. This is because the `dev`
+        output in Nixpkgs is used for development files and is selected as the default output to install if present.
+        Since we want to be able to access only the header files, they are present in a separate output.
+
         A `doc` output requires that we have at least one of the following non-empty directories:
 
         - `share/info`
@@ -30,6 +33,8 @@ in
         - `share/devhelp`
         - `share/man`
 
+        An `include` output requires that we have a non-empty `include` directory.
+
         A `lib` output requires that we have a non-empty lib directory containing at least one shared library.
 
         A `python` output requires that we have a non-empty `python` directory.
@@ -46,6 +51,7 @@ in
         "bin"
         "dev"
         "doc"
+        "include"
         "lib"
         "python"
         "sample"
