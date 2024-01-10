From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/34] cudaPackages.cuda_nvcc: never has a lib output
Date: Wed, 10 Jan 2024 02:37:07 +0000
Message-ID: <279952.patch.3297d6fed39f@nixpkgs.nixlore.dev>
In-Reply-To: <279952@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952/commits/3297d6fed39fbef2fb63a2861c3900fd28d608b0
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/cuda/overrides.nix           | 28 -------------------
 1 file changed, 28 deletions(-)

diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
index 460874b0e497..d1f65fdd2a80 100644
--- a/pkgs/development/cuda-modules/cuda/overrides.nix
+++ b/pkgs/development/cuda-modules/cuda/overrides.nix
@@ -166,31 +166,6 @@ filterAndCreateOverrides {
       setupCudaHook,
     }:
     prevAttrs: {
-      # Remove once cuda-find-redist-features has a special case for libcuda
-      outputs =
-        # NOTE: The order of build outputs matters as we traverse them when creating
-        # split outputs. The `lib` output cannot come after `static` as it moves all
-        # the static libraries back to the `lib` output.
-        let
-          libOutputIsPresent = builtins.elem "lib" prevAttrs.outputs;
-          staticOutputPos = lib.lists.findFirstIndex (x: x == "static") null prevAttrs.outputs;
-          outputsBeforeStatic = lib.lists.take staticOutputPos prevAttrs.outputs;
-          outputsFromStaticAndLater = lib.lists.drop staticOutputPos prevAttrs.outputs;
-          newOutputs =
-            if libOutputIsPresent then
-              # If the lib output is present, we want to keep it in the same position
-              prevAttrs.outputs
-            else if staticOutputPos == null then
-              # If the static output is not present, location of the lib output
-              # doesn't matter and we can append it
-              prevAttrs.outputs ++ [ "lib" ]
-            else
-              # The lib output is missing and the static output is present.
-              # We need to insert the lib output before the static output.
-              outputsBeforeStatic ++ [ "lib" ] ++ outputsFromStaticAndLater;
-        in
-        newOutputs;
-
       # Patch the nvcc.profile.
       # Syntax:
       # - `=` for assignment,
@@ -219,9 +194,6 @@ filterAndCreateOverrides {
         + ''
           echo "Running the cuda_nvcc postPatch"
           substituteInPlace bin/nvcc.profile \
-            --replace-fail \
-              '$(TOP)/lib' \
-              "''${!outputLib}/lib" \
             --replace-fail \
               '$(TOP)/$(_NVVM_BRANCH_)' \
               "''${!outputBin}/nvvm" \
