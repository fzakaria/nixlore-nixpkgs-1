From: =?utf-8?q?Michal_Koutensk=C3=BD?= <michal@koutensky.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tensorrt: fix build for versions with missing build number
Date: Wed, 19 Mar 2025 11:53:08 +0000
Message-ID: <391261.patch.227f30491e22@nixpkgs.nixlore.dev>
In-Reply-To: <391261@nixpkgs.nixlore.dev>
References: <391261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391261/commits/227f30491e2251def35800d54b8a582c987d7392
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tensorrt/default.nix          | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tensorrt/default.nix b/pkgs/development/python-modules/tensorrt/default.nix
index b69986fdc7e7..2dcdb54035a3 100644
--- a/pkgs/development/python-modules/tensorrt/default.nix
+++ b/pkgs/development/python-modules/tensorrt/default.nix
@@ -10,10 +10,22 @@
 
 let
   pyVersion = "${lib.versions.major python.version}${lib.versions.minor python.version}";
+  buildVersion = lib.optionalString (cudaPackages ? tensorrt) cudaPackages.tensorrt.version;
+  wheelVersion = lib.optionalString (cudaPackages ? tensorrt) (
+    if
+      (builtins.elem buildVersion [
+        "8.6.1.6"
+        "10.3.0.26"
+      ])
+    then
+      builtins.concatStringsSep "." (lib.take 3 (builtins.splitVersion buildVersion))
+    else
+      buildVersion
+  );
 in
 buildPythonPackage rec {
   pname = "tensorrt";
-  version = lib.optionalString (cudaPackages ? tensorrt) cudaPackages.tensorrt.version;
+  version = wheelVersion;
 
   src = cudaPackages.tensorrt.src;
 
@@ -30,7 +42,7 @@ buildPythonPackage rec {
   preUnpack = ''
     mkdir -p dist
     tar --strip-components=2 -xf "$src" --directory=dist \
-      "TensorRT-${version}/python/tensorrt-${version}-cp${pyVersion}-none-linux_x86_64.whl"
+      "TensorRT-${buildVersion}/python/tensorrt-${wheelVersion}-cp${pyVersion}-none-linux_x86_64.whl"
   '';
 
   sourceRoot = ".";
