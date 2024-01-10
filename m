From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/34] cuda-modules/setup-hooks/mark-for-cudatoolkit-root-hook: rewrite
Date: Wed, 10 Jan 2024 02:37:12 +0000
Message-ID: <279952.patch.1f077ac1323b@nixpkgs.nixlore.dev>
In-Reply-To: <279952@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952/commits/1f077ac1323bad24214aca56ecf1ec72a27aaad6
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mark-for-cudatoolkit-root-hook.sh         | 72 +++++++++++--------
 1 file changed, 44 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root-hook/mark-for-cudatoolkit-root-hook.sh b/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root-hook/mark-for-cudatoolkit-root-hook.sh
index 475e19fb1db8..67c4f5ecf51b 100644
--- a/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root-hook/mark-for-cudatoolkit-root-hook.sh
+++ b/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root-hook/mark-for-cudatoolkit-root-hook.sh
@@ -1,48 +1,64 @@
 # shellcheck shell=bash
 
-guard=Sourcing
-reason=
+# Guard helper function
+# Returns 0 (success) if the hook should be run, 1 (failure) otherwise.
+# This allows us to use short-circuit evaluation to avoid running the hook when it shouldn't be.
+markForCUDAToolkit_ROOTGuard() {
+    local -i hostOffset=${hostOffset:?}
+    local -i targetOffset=${targetOffset:?}
+    local fnName="mark-for-cudatoolkit-root-hook::markForCUDAToolkit_ROOTGuard hostOffset=$hostOffset targetOffset=$targetOffset"
+    local guard=Skipping
+    local reason
 
-# export NIX_DEBUG=1
+    # This hook is meant only to add a stub file to the nix-support directory of the package including it in its
+    # nativeBuildInputs, so that the setup hook propagated by cuda_nvcc, setup-cuda-hook, can detect it and add the
+    # package to the CUDA toolkit root. Therefore, since it only modifies the package being built and will not be
+    # propagated, it should only ever be included in nativeBuildInputs.
+    if (( hostOffset == -1 && targetOffset == 0)); then
+        guard=Sourcing
+        reason="because the hook is in nativeBuildInputs relative to the package being built"
+    fi
+
+    echo "$fnName: $guard $reason" >&2
 
-# Only run the hook from nativeBuildInputs.
-# See the table under https://nixos.org/manual/nixpkgs/unstable/#dependency-propagation for information
-# about the different target combinations and their offsets.
+    # Recall that test commands return 0 for success and 1 for failure.
+    [[ "$guard" == Sourcing ]]
+    return $?
+}
 
-# Skip setup hook if we're neither a build-time dep, nor, temporarily, doing a
-# native compile.
-if [[ -v ${strictDeps-} ]]; then
-    guard=Skipping
-    reason=" because strictDeps is set"
-elif (( "${hostOffset:?}" < 0 )); then
-    guard=Skipping
-    reason=" because the hook is not in buildInputs"
-fi
+# Guard against calling the hook at the wrong time.
+markForCUDAToolkit_ROOTGuard || return 0
 
-if (( "${NIX_DEBUG:-0}" >= 1 )); then
-    echo "$guard hostOffset=$hostOffset targetOffset=${targetOffset:?} mark-for-cudatoolkit-root-hook$reason" >&2
-else
-    echo "$guard mark-for-cudatoolkit-root-hook$reason" >&2
-fi
+# Make a copy of the current offsets, so that we can use them in information messages; this is necessary because the
+# offsets are not consistently available in the environment during various phases of the build.
+declare -g snapshotHostOffset="${hostOffset:?}"
+declare -g snapshotTargetOffset="${targetOffset:?}"
 
-[[ "$guard" = Sourcing ]] || return 0
+markForCUDAToolkit_ROOTGetFnName() {
+    local fnName="mark-for-cudatoolkit-root-hook::${1:?}"
+    local hostOffset="${hostOffset:-$snapshotHostOffset}"
+    local targetOffset="${targetOffset:-$snapshotTargetOffset}"
+    echo "$fnName hostOffset=$hostOffset targetOffset=$targetOffset"
+}
 
 markForCUDAToolkit_ROOT() {
-    local fnName=mark-for-cudatoolkit-root-hook::markForCUDAToolkit_ROOT
-    echo "$fnName: Running" >&2
+    # Name function never needs to have return value checked.
+    # shellcheck disable=SC2155
+    local fnName="$(markForCUDAToolkit_ROOTGetFnName markForCUDAToolkit_ROOT)"
+    echo "$fnName: Running on ${prefix:?}" >&2
 
-    mkdir -p "${prefix:?}/nix-support"
     local markerPath="$prefix/nix-support/include-in-cudatoolkit-root"
+    mkdir -p "$(dirname "$markerPath")"
     if [[ -f "$markerPath" ]]; then
-        (( "${NIX_DEBUG:-0}" >= 1 )) && echo "$fnName: $markerPath exists, skipping" >&2
-        return
+        (( ${NIX_DEBUG:-0} >= 1 )) && echo "$fnName: $markerPath exists, skipping" >&2
+        return 0
     fi
 
     # Always create the file, even if it's empty, since setup-cuda-hook relies on its existence.
     # However, only populate it if strictDeps is not set.
     touch "$markerPath"
-    if [[ -z ${strictDeps-} ]]; then
-        (( "${NIX_DEBUG:-0}" >= 1 )) || echo "$fnName: populating $markerPath" >&2
+    if [[ -z "${strictDeps-}" ]]; then
+        (( ${NIX_DEBUG:-0} >= 1 )) || echo "$fnName: populating $markerPath" >&2
         echo "${pname:?}-${output:?}" > "$markerPath"
     fi
 }
