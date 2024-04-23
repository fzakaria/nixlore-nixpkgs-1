From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/71] python3Packages.xformers: fixup
Date: Tue, 23 Apr 2024 03:55:04 +0000
Message-ID: <306172.patch.e2382f71682d@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/e2382f71682d06167cea00303ee11c81ec47bbbe
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xformers/default.nix       | 29 +++++++++++++------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/xformers/default.nix b/pkgs/development/python-modules/xformers/default.nix
index 69c7583c9eac..96f903ee483e 100644
--- a/pkgs/development/python-modules/xformers/default.nix
+++ b/pkgs/development/python-modules/xformers/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   pythonOlder,
   fetchFromGitHub,
+  ninja,
   which,
   # runtime dependencies
   numpy,
@@ -48,14 +49,24 @@ buildPythonPackage {
 
   patches = [ ./0001-fix-allow-building-without-git.patch ];
 
-  preBuild = ''
-    cat << EOF > ./xformers/version.py
-    # noqa: C801
-    __version__ = "${version}"
-    EOF
-
-    export MAX_JOBS=$NIX_BUILD_CORES
-  '';
+  preBuild =
+    ''
+      cat << EOF > ./xformers/version.py
+      # noqa: C801
+      __version__ = "${version}"
+      EOF
+    ''
+    + lib.optionalString cudaSupport ''
+      export CUDA_HOME=${lib.getBin cudaPackages.cuda_nvcc}
+      export TORCH_CUDA_ARCH_LIST="${lib.concatStringsSep ";" cudaCapabilities}"
+    ''
+    # NOTE: While normally the CUDA setup hooks take care of all the NVCC flags which make sure we use an appropriate
+    # version of GCC, we need to manually set them here because it's not CMake building the project -- it's a Python
+    # process which doesn't have access to our environment variables. As such, we need to manually add the contents
+    # of NVCC_PREPEND_FLAGS, which is normally prepended to the NVCC_FLAGS by NVCC itself, to NVCC_FLAGS.
+    + lib.optionalString cudaSupport ''
+      export NVCC_FLAGS="$NVCC_PREPEND_FLAGS $NVCC_FLAGS"
+    '';
 
   env = lib.attrsets.optionalAttrs cudaSupport {
     TORCH_CUDA_ARCH_LIST = "${lib.concatStringsSep ";" torch.cudaCapabilities}";
@@ -79,7 +90,7 @@ buildPythonPackage {
   nativeBuildInputs = [
     ninja
     which
-  ] ++ lib.optionals cudaSupport (with cudaPackages; [ cuda_nvcc ]);
+  ] ++ lib.optionals cudaSupport [ cudaPackages.cuda_nvcc ];
 
   propagatedBuildInputs = [
     numpy
