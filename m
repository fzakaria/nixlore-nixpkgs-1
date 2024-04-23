From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/71] python3Packages.tensorrt: fixup
Date: Tue, 23 Apr 2024 03:54:26 +0000
Message-ID: <306172.patch.950c598f621c@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/950c598f621c3e0890947bb2246f5c2b75954082
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tensorrt/default.nix       | 26 ++++++-------------
 1 file changed, 8 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/tensorrt/default.nix b/pkgs/development/python-modules/tensorrt/default.nix
index b69986fdc7e7..00716917631e 100644
--- a/pkgs/development/python-modules/tensorrt/default.nix
+++ b/pkgs/development/python-modules/tensorrt/default.nix
@@ -4,40 +4,30 @@
   autoAddDriverRunpath,
   buildPythonPackage,
   autoPatchelfHook,
-  unzip,
   cudaPackages,
 }:
 
 let
-  pyVersion = "${lib.versions.major python.version}${lib.versions.minor python.version}";
+  pyVersion = lib.versions.majorMinor python.version;
+  version = cudaPackages.utils.majorMinorPatch cudaPackages.tensorrt.version;
 in
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "tensorrt";
-  version = lib.optionalString (cudaPackages ? tensorrt) cudaPackages.tensorrt.version;
+  inherit version;
 
-  src = cudaPackages.tensorrt.src;
+  src = "${cudaPackages.tensorrt.python}/python/tensorrt-${version}-cp${pyVersion}-none-linux_x86_64.whl";
 
   format = "wheel";
-  # We unpack the wheel ourselves because of the odd packaging.
-  dontUseWheelUnpack = true;
 
   nativeBuildInputs = [
-    unzip
     autoPatchelfHook
     autoAddDriverRunpath
   ];
 
-  preUnpack = ''
-    mkdir -p dist
-    tar --strip-components=2 -xf "$src" --directory=dist \
-      "TensorRT-${version}/python/tensorrt-${version}-cp${pyVersion}-none-linux_x86_64.whl"
-  '';
-
-  sourceRoot = ".";
-
   buildInputs = [
-    cudaPackages.cudnn
     cudaPackages.tensorrt
+    # NOTE: Make sure to use the version of CUDNN which satisfies the requirements of TensorRT.
+    cudaPackages.tensorrt.passthru.cudnn
   ];
 
   pythonImportsCheck = [ "tensorrt" ];
@@ -48,6 +38,6 @@ buildPythonPackage rec {
     license = licenses.unfree;
     platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [ aidalgol ];
-    broken = !(cudaPackages ? tensorrt) || !(cudaPackages ? cudnn);
+    broken = !(cudaPackages ? tensorrt);
   };
 }
