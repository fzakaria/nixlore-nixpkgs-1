From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cudaPackages.hasCudaObjects: init
Date: Sun, 27 Oct 2024 15:02:33 +0000
Message-ID: <351679.patch.4b26f47faa8e@nixpkgs.nixlore.dev>
In-Reply-To: <351679@nixpkgs.nixlore.dev>
References: <351679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351679/commits/4b26f47faa8e6d7495c713ff726213705f1706d1
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/build-helpers/testers.chapter.md          |  27 +++++
 pkgs/build-support/testers/default.nix        |   6 +
 .../cuda-modules/has-cuda-objects.nix         | 105 ++++++++++++++++++
 pkgs/top-level/cuda-packages.nix              |  24 ++++
 4 files changed, 162 insertions(+)
 create mode 100644 pkgs/development/cuda-modules/has-cuda-objects.nix

diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
index 5c1b704655cf..953be22abb05 100644
--- a/doc/build-helpers/testers.chapter.md
+++ b/doc/build-helpers/testers.chapter.md
@@ -339,6 +339,33 @@ once to get a derivation hash, and again to produce the final fixed output deriv
 
 :::
 
+## `hasCudaObjects` {#tester-hasCudaObjects}
+
+Check that `package` contains at least one executable file or static
+library with compiled cuda objects. This is achieved using `cuobjdump`.
+Alternative name is `cudaPackages.hasCudaObjects`.
+
+:::{.example #ex-hasCudaObjects}
+
+# Check for cuda artifacts if `cudaSupport=true`
+
+```nix
+stdenv.mkDerivation (finalAttrs: {
+  # ...
+  passthru.tests = lib.optionalAttrs cudaSupport {
+    hasCudaObjects = cudaPackages.hasCudaObjects {
+      package = finalAttrs.finalPackage;
+      # optional arguments:
+      hasPTX = true; # has a PTX that can be compiled at runtime
+      requiredCapabilities = cudaPackages.flags.cudaCapabilities;
+    };
+  };
+  # ...
+})
+```
+
+:::
+
 ## `runCommand` {#tester-runCommand}
 
 `runCommand :: { name, script, stdenv ? stdenvNoCC, hash ? "...", ... } -> Derivation`
diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
index ba605adeb9a0..01fb90de3180 100644
--- a/pkgs/build-support/testers/default.nix
+++ b/pkgs/build-support/testers/default.nix
@@ -4,6 +4,7 @@
   callPackage,
   pkgs,
   pkgsLinux,
+  cudaPackages,
 
   diffoscopeMinimal,
   runCommand,
@@ -181,4 +182,9 @@
   testMetaPkgConfig = callPackage ./testMetaPkgConfig/tester.nix { };
 
   shellcheck = callPackage ./shellcheck/tester.nix { };
+
+  # See https://nixos.org/manual/nixpkgs/unstable/#tester-invalidateFetcherByDrvHash
+  # or doc/build-helpers/testers.chapter.md
+  # or pkgs/top-level/cuda-packages.nix
+  inherit (cudaPackages) hasCudaObjects;
 }
diff --git a/pkgs/development/cuda-modules/has-cuda-objects.nix b/pkgs/development/cuda-modules/has-cuda-objects.nix
new file mode 100644
index 000000000000..276fcb3b5568
--- /dev/null
+++ b/pkgs/development/cuda-modules/has-cuda-objects.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  config,
+  runCommand,
+  cudaPackages,
+  fd,
+}:
+{
+  package,
+  hasPTX ? false,
+  requiredCapabilities ? [ ],
+  preferLocalBuild ? true,
+  ...
+}@args:
+
+assert lib.assertMsg (lib.isDerivation package) "provided package is not a derivation";
+
+# `find` will search the whole store if this list is empty
+assert lib.assertMsg (package.outputs != [ ]) "provided package has no outputs";
+
+assert lib.assertMsg (args.__structuredAttrs or true
+) "This test requires __structuredAttrs to be true";
+
+let
+
+  args' = lib.removeAttrs args [ "package" ];
+
+  inherit (cudaPackages.flags) dropDot;
+
+in
+
+runCommand "test-any-cuobjdump-${package.name}"
+  (
+    args'
+    // {
+      inherit preferLocalBuild;
+      nativeBuildInputs = args'.nativeBuildInputs or [ ] ++ [
+        cudaPackages.cuda_cuobjdump
+      ];
+
+      __structuredAttrs = true;
+      package_outputs = lib.forEach package.outputs (output: package.${output});
+    }
+  )
+  ''
+    #set -x
+    any_cuobj_found=false
+    while IFS= read -r -d "" fname; do
+      echo "Checking $fname"
+
+      failed=false
+      cuobjdump_output=$(cuobjdump "$fname" 2>&1 || failed=true)
+
+      if ! $failed && ! grep <<<"$cuobjdump_output" -q "does not contain device code"; then
+        echo "Found cuda objects in $fname"
+        any_cuobj_found=true
+
+        # we could `continue`, but this is way better when debugging
+        all_requirements_found=true
+
+        # TODO: does this work?
+        ${lib.optionalString hasPTX ''
+          # we run cuobjdump again since --list-ptx interferes with requiredCapabilities
+          if cuobjdump --list-ptx "$fname" 1>/dev/null 2>/dev/null; then
+            echo "  Has PTX"
+          else
+            echo "  Does NOT have PTX"
+            all_requirements_found=false
+          fi
+        ''}
+
+        ${
+          lib.concatLines (
+            lib.forEach requiredCapabilities (cap: ''
+              if grep <<<"$cuobjdump_output" -q "^arch = sm_${dropDot cap}$"; then
+                echo "  Has architecture sm_${dropDot cap}"
+              else
+                echo "  Does NOT have architecture sm_${dropDot cap}!"
+                all_requirements_found=false
+              fi
+            '')
+          )
+        }
+
+        if ! "$all_requirements_found"; then
+          continue
+        fi
+
+        touch $out
+        break
+      fi
+
+    done < <(
+      find "''${package_outputs[@]}" -type f -and \( -name '*.a' -or -executable \) -print0
+    )
+
+    if [[ ! -f $out ]]; then
+      if ! "$any_cuobj_found"; then
+        >&2 echo "ERROR: No cuda objects was found in "${lib.escapeShellArg package.name}"!"
+      else
+        >&2 echo "ERROR: No binary satisfying all requirement was found in "${lib.escapeShellArg package.name}"!"
+      fi
+      exit 1
+    fi
+  ''
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index a8146d374c82..f46d49e9a152 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -83,6 +83,30 @@ let
     nccl = final.callPackage ../development/cuda-modules/nccl { };
     nccl-tests = final.callPackage ../development/cuda-modules/nccl-tests { };
 
+    /**
+      `hasCudaObjects` checks whether the provided `package` contains at
+      least one executable file or static library with compiled cuda objects,
+      using `cuobjdump`.
+
+      # Example
+
+      ```nix
+      stdenv.mkDerivation (finalAttrs: {
+        # ...
+        passthru.tests = lib.optionalAttrs cudaSupport {
+          hasCudaObjects = cudaPackages.hasCudaObjects {
+            package = finalAttrs.finalPackage;
+            # optional arguments:
+            hasPTX = true; # has a PTX that can be compiled at runtime
+            requiredCapabilities = cudaPackages.flags.cudaCapabilities;
+          };
+        };
+        # ...
+      })
+      ```
+    */
+    hasCudaObjects = final.callPackage ../development/cuda-modules/has-cuda-objects.nix { };
+
     tests =
       let
         bools = [
