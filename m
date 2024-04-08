From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] cudaPackages.markForCudatoolkitRoot: rewrite and rename
Date: Mon, 08 Apr 2024 23:45:28 +0000
Message-ID: <302694.patch.0f937f13888c@nixpkgs.nixlore.dev>
In-Reply-To: <302694@nixpkgs.nixlore.dev>
References: <302694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302694/commits/0f937f13888c3c010b0cc2ac7a21327d39866b01
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/aliases.nix     |  3 +
 .../cuda-modules/cudatoolkit/default.nix      |  4 +-
 .../generic-builders/manifest.nix             |  4 +-
 .../cuda-modules/setup-hooks/extension.nix    |  2 +-
 .../default.nix                               |  4 --
 .../mark-for-cudatoolkit-root-hook.sh         | 25 --------
 .../mark-for-cudatoolkit-root/default.nix     |  7 ++
 .../mark-for-cudatoolkit-root.sh              | 64 +++++++++++++++++++
 .../nvidia-optical-flow-sdk/default.nix       |  2 +-
 9 files changed, 80 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root-hook/default.nix
 delete mode 100644 pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root-hook/mark-for-cudatoolkit-root-hook.sh
 create mode 100644 pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root/default.nix
 create mode 100644 pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root/mark-for-cudatoolkit-root.sh

diff --git a/pkgs/development/cuda-modules/aliases.nix b/pkgs/development/cuda-modules/aliases.nix
index 36dd07d773bd..4818b2efd253 100644
--- a/pkgs/development/cuda-modules/aliases.nix
+++ b/pkgs/development/cuda-modules/aliases.nix
@@ -15,4 +15,7 @@ in
   autoAddOpenGLRunpathHook =
     mkRenamed "autoAddOpenGLRunpathHook" "pkgs.autoAddDriverRunpath"
       final.pkgs.autoAddDriverRunpath; # Added 2024-03-30
+  markForCudatoolkitRootHook =
+    mkRenamed "markForCudatoolkitRootHook" "cudaPackages.markForCudatoolkitRoot"
+      final.markForCudatoolkitRoot; # Added 2024-04-19
 }
diff --git a/pkgs/development/cuda-modules/cudatoolkit/default.nix b/pkgs/development/cuda-modules/cudatoolkit/default.nix
index e5606f939512..e9d0eb3b331b 100644
--- a/pkgs/development/cuda-modules/cudatoolkit/default.nix
+++ b/pkgs/development/cuda-modules/cudatoolkit/default.nix
@@ -20,7 +20,7 @@
   libkrb5,
   krb5,
   makeWrapper,
-  markForCudatoolkitRootHook,
+  markForCudatoolkitRoot,
   ncurses5,
   numactl,
   nss,
@@ -77,7 +77,7 @@ backendStdenv.mkDerivation rec {
       addOpenGLRunpath
       autoPatchelfHook
       autoAddDriverRunpath
-      markForCudatoolkitRootHook
+      markForCudatoolkitRoot
     ]
     ++ lib.optionals (lib.versionOlder version "11") [ libsForQt5.wrapQtAppsHook ]
     ++ lib.optionals (lib.versionAtLeast version "11.8") [ qt6Packages.wrapQtAppsHook ];
diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
index 006abb456cdc..0af4be9c7adb 100644
--- a/pkgs/development/cuda-modules/generic-builders/manifest.nix
+++ b/pkgs/development/cuda-modules/generic-builders/manifest.nix
@@ -7,7 +7,7 @@
   fetchurl,
   lib,
   lndir,
-  markForCudatoolkitRootHook,
+  markForCudatoolkitRoot,
   flags,
   stdenv,
   # Builder-specific arguments
@@ -200,7 +200,7 @@ backendStdenv.mkDerivation (finalAttrs: {
       # directory to the rpath of all ELF binaries.
       # Check e.g. with `patchelf --print-rpath path/to/my/binary
       autoAddDriverRunpath
-      markForCudatoolkitRootHook
+      markForCudatoolkitRoot
     ]
     # autoAddCudaCompatRunpath depends on cuda_compat and would cause
     # infinite recursion if applied to `cuda_compat` itself (beside the fact
diff --git a/pkgs/development/cuda-modules/setup-hooks/extension.nix b/pkgs/development/cuda-modules/setup-hooks/extension.nix
index f1e771c1f326..f9c40204a125 100644
--- a/pkgs/development/cuda-modules/setup-hooks/extension.nix
+++ b/pkgs/development/cuda-modules/setup-hooks/extension.nix
@@ -1,5 +1,5 @@
 final: _: {
   autoAddCudaCompatRunpath = final.callPackage ./auto-add-cuda-compat-runpath { };
-  markForCudatoolkitRootHook = final.callPackage ./mark-for-cudatoolkit-root-hook { };
+  markForCudatoolkitRoot = final.callPackage ./mark-for-cudatoolkit-root { };
   setupCudaHook = final.callPackage ./setup-cuda-hook { };
 }
diff --git a/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root-hook/default.nix b/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root-hook/default.nix
deleted file mode 100644
index 86ff28d6c41a..000000000000
--- a/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root-hook/default.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-# Internal hook, used by cudatoolkit and cuda redist packages
-# to accommodate automatic CUDAToolkit_ROOT construction
-{ makeSetupHook }:
-makeSetupHook { name = "mark-for-cudatoolkit-root-hook"; } ./mark-for-cudatoolkit-root-hook.sh
diff --git a/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root-hook/mark-for-cudatoolkit-root-hook.sh b/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root-hook/mark-for-cudatoolkit-root-hook.sh
deleted file mode 100644
index 0abd651005c6..000000000000
--- a/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root-hook/mark-for-cudatoolkit-root-hook.sh
+++ /dev/null
@@ -1,25 +0,0 @@
-# shellcheck shell=bash
-
-(( ${hostOffset:?} == -1 && ${targetOffset:?} == 0)) || return 0
-
-echo "Sourcing mark-for-cudatoolkit-root-hook" >&2
-
-markForCUDAToolkit_ROOT() {
-    mkdir -p "${prefix:?}/nix-support"
-    local markerPath="$prefix/nix-support/include-in-cudatoolkit-root"
-
-    # Return early if the file already exists.
-    [[ -f "$markerPath" ]] && return 0
-
-    # Always create the file, even if it's empty, since setup-cuda-hook relies on its existence.
-    # However, only populate it if strictDeps is not set.
-    touch "$markerPath"
-
-    # Return early if strictDeps is set.
-    [[ -n "${strictDeps-}" ]] && return 0
-
-    # Populate the file with the package name and output.
-    echo "${pname:?}-${output:?}" > "$markerPath"
-}
-
-fixupOutputHooks+=(markForCUDAToolkit_ROOT)
diff --git a/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root/default.nix b/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root/default.nix
new file mode 100644
index 000000000000..6ca396c01300
--- /dev/null
+++ b/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root/default.nix
@@ -0,0 +1,7 @@
+# Internal hook, used by cudatoolkit and cuda redist packages
+# to accommodate automatic CUDAToolkit_ROOT construction
+{ makeSetupHook }:
+makeSetupHook {
+  name = "mark-for-cudatoolkit-root";
+  substitutions.logFromSetupHook = ../utilities/log-from-setup-hook.sh;
+} ./mark-for-cudatoolkit-root.sh
diff --git a/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root/mark-for-cudatoolkit-root.sh b/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root/mark-for-cudatoolkit-root.sh
new file mode 100644
index 000000000000..83af888d72b9
--- /dev/null
+++ b/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root/mark-for-cudatoolkit-root.sh
@@ -0,0 +1,64 @@
+# shellcheck shell=bash
+
+# shellcheck disable=SC1091
+source "@logFromSetupHook@"
+
+# Guard helper function
+# Returns 0 (success) if the hook should be run, 1 (failure) otherwise.
+# This allows us to use short-circuit evaluation to avoid running the hook when it shouldn't be.
+markForCUDAToolkit_ROOTGuard() {
+    log() {
+        logFromSetupHook \
+            "${1:?}" \
+            "mark-for-cudatoolkit-root" \
+            "markForCUDAToolkit_ROOTGuard" \
+            "${2:?}"
+    }
+    local guard="Skipping"
+    local reason=""
+
+    # This hook is meant only to add a stub file to the nix-support directory of the package including it in its
+    # nativeBuildInputs, so that the setup hook propagated by cuda_nvcc, setup-cuda-hook, can detect it and add the
+    # package to the CUDA toolkit root. Therefore, since it only modifies the package being built and will not be
+    # propagated, it should only ever be included in nativeBuildInputs.
+    if (( ${hostOffset:?} == -1 && ${targetOffset:?} == 0)); then
+        guard="Sourcing"
+        reason="because the hook is in nativeBuildInputs relative to the package being built"
+    fi
+
+    log "INFO" "$guard $reason"
+
+    # Recall that test commands return 0 for success and 1 for failure.
+    [[ "$guard" == Sourcing ]]
+    return $?
+}
+
+# Guard against calling the hook at the wrong time.
+markForCUDAToolkit_ROOTGuard || return 0
+
+markForCUDAToolkit_ROOT() {
+    log() {
+        logFromSetupHook \
+            "${1:?}" \
+            "mark-for-cudatoolkit-root" \
+            "markForCUDAToolkit_ROOT" \
+            "${2:?}"
+    }
+    log "INFO" "Running on ${prefix:?}"
+
+    local markerPath="$prefix/nix-support/include-in-cudatoolkit-root"
+    mkdir -p "$(dirname "$markerPath")"
+    if [[ -f "$markerPath" ]]; then
+        log "DEBUG" "$markerPath exists, skipping"
+        return 0
+    fi
+
+    # Always create the file, even if it's empty, since setup-cuda-hook relies on its existence.
+    # However, only populate it if strictDeps is not set.
+    touch "$markerPath"
+    if [[ -z "${strictDeps-}" ]]; then
+        log "DEBUG" "Populating $markerPath"
+        echo "${pname:?}-${output:?}" > "$markerPath"
+    fi
+}
+fixupOutputHooks+=(markForCUDAToolkit_ROOT)
diff --git a/pkgs/development/libraries/nvidia-optical-flow-sdk/default.nix b/pkgs/development/libraries/nvidia-optical-flow-sdk/default.nix
index 813821bfb71c..45cf041f7d45 100644
--- a/pkgs/development/libraries/nvidia-optical-flow-sdk/default.nix
+++ b/pkgs/development/libraries/nvidia-optical-flow-sdk/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation {
   # packages. Currently used by opencv4.cxxdev, hopefully can be removed in the
   # future
   nativeBuildInputs = [
-    cudaPackages.markForCudatoolkitRootHook
+    cudaPackages.markForCudatoolkitRoot
   ];
 
   meta = with lib; {
