From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/34] cuda-modules/setup-hooks: wip
Date: Wed, 10 Jan 2024 02:37:08 +0000
Message-ID: <279952.patch.1ac762130a12@nixpkgs.nixlore.dev>
In-Reply-To: <279952@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952/commits/1ac762130a12a366b7638e594d79ba9bf832a2fd
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mark-for-cudatoolkit-root-hook.sh           | 14 ++++++++++----
 .../setup-cuda-hook/setup-cuda-hook.sh          | 17 ++++++++++-------
 2 files changed, 20 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root-hook/mark-for-cudatoolkit-root-hook.sh b/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root-hook/mark-for-cudatoolkit-root-hook.sh
index 92785ccf01ac..475e19fb1db8 100644
--- a/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root-hook/mark-for-cudatoolkit-root-hook.sh
+++ b/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root-hook/mark-for-cudatoolkit-root-hook.sh
@@ -3,18 +3,24 @@
 guard=Sourcing
 reason=
 
-export NIX_DEBUG=1
+# export NIX_DEBUG=1
 
 # Only run the hook from nativeBuildInputs.
 # See the table under https://nixos.org/manual/nixpkgs/unstable/#dependency-propagation for information
 # about the different target combinations and their offsets.
-if (( "${hostOffset:?}" != -1 && "${targetOffset:?}" != 0 )); then
+
+# Skip setup hook if we're neither a build-time dep, nor, temporarily, doing a
+# native compile.
+if [[ -v ${strictDeps-} ]]; then
+    guard=Skipping
+    reason=" because strictDeps is set"
+elif (( "${hostOffset:?}" < 0 )); then
     guard=Skipping
-    reason=" because the hook is not in nativeBuildInputs"
+    reason=" because the hook is not in buildInputs"
 fi
 
 if (( "${NIX_DEBUG:-0}" >= 1 )); then
-    echo "$guard hostOffset=$hostOffset targetOffset=$targetOffset mark-for-cudatoolkit-root-hook$reason" >&2
+    echo "$guard hostOffset=$hostOffset targetOffset=${targetOffset:?} mark-for-cudatoolkit-root-hook$reason" >&2
 else
     echo "$guard mark-for-cudatoolkit-root-hook$reason" >&2
 fi
diff --git a/pkgs/development/cuda-modules/setup-hooks/setup-cuda-hook/setup-cuda-hook.sh b/pkgs/development/cuda-modules/setup-hooks/setup-cuda-hook/setup-cuda-hook.sh
index 99e6e100cf33..4c42a6dc26b4 100644
--- a/pkgs/development/cuda-modules/setup-hooks/setup-cuda-hook/setup-cuda-hook.sh
+++ b/pkgs/development/cuda-modules/setup-hooks/setup-cuda-hook/setup-cuda-hook.sh
@@ -3,24 +3,27 @@
 guard=Sourcing
 reason=
 
-export NIX_DEBUG=1
+# export NIX_DEBUG=1
 
 # Only run the hook from buildInputs: outside executables like cuda_nvcc, most
 # CUDA dependencies are needed at runtime, not build-time.
 # See the table under https://nixos.org/manual/nixpkgs/unstable/#dependency-propagation for information
 # about the different target combinations and their offsets.
-if (( "${hostOffset:?}" != -1 && "${targetOffset:?}" != 0 )); then
+# Skip setup hook if we're neither a build-time dep, nor, temporarily, doing a
+# native compile.
+if [[ -v ${strictDeps-} ]]; then
     guard=Skipping
-    reason=" because the hook is not in nativeBuildInputs"
-fi
-
-if [[ -n ${cudaSetupHookOnce-} ]]; then
+    reason=" because strictDeps is set"
+elif (( "${hostOffset:?}" < 0 )); then
+    guard=Skipping
+    reason=" because the hook is not in buildInputs"
+elif [[ -n ${cudaSetupHookOnce-} ]]; then
     guard=Skipping
     reason=" because the hook has been propagated more than once"
 fi
 
 if (( "${NIX_DEBUG:-0}" >= 1 )); then
-    echo "$guard hostOffset=$hostOffset targetOffset=$targetOffset setup-cuda-hook$reason" >&2
+    echo "$guard hostOffset=$hostOffset targetOffset=${targetOffset:?} setup-cuda-hook$reason" >&2
 else
     echo "$guard setup-cuda-hook$reason" >&2
 fi
