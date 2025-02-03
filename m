From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.tensorflow-bin: Allow supplying a custom source wheel
Date: Mon, 03 Feb 2025 23:17:37 +0000
Message-ID: <379202.patch.1f78da8429a6@nixpkgs.nixlore.dev>
In-Reply-To: <379202@nixpkgs.nixlore.dev>
References: <379202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379202/commits/1f78da8429a6e796a82fd219d4f5bf5369a836b3
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tensorflow/bin.nix         | 26 ++++++++++++-------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
index b1767cb0eb22..d52d4cd433a5 100644
--- a/pkgs/development/python-modules/tensorflow/bin.nix
+++ b/pkgs/development/python-modules/tensorflow/bin.nix
@@ -35,6 +35,7 @@
   h5py,
   llvmPackages,
   typing-extensions,
+  customSrc ? null,
 }:
 
 # We keep this binary build for three reasons:
@@ -54,17 +55,24 @@ let
 in
 buildPythonPackage rec {
   pname = "tensorflow" + lib.optionalString cudaSupport "-gpu";
-  version = packages."${"version" + lib.optionalString isCudaJetson "_jetson"}";
+  version =
+    if customSrc == null then
+      packages."${"version" + lib.optionalString isCudaJetson "_jetson"}"
+    else
+      customSrc.version;
   format = "wheel";
 
   src =
-    let
-      pyVerNoDot = lib.strings.stringAsChars (x: lib.optionalString (x != ".") x) python.pythonVersion;
-      platform = stdenv.system;
-      cuda = lib.optionalString cudaSupport (if isCudaJetson then "_jetson" else "_gpu");
-      key = "${platform}_${pyVerNoDot}${cuda}";
-    in
-    fetchurl (packages.${key} or (throw "tensorflow-bin: unsupported configuration: ${key}"));
+    if customSrc == null then
+      let
+        pyVerNoDot = lib.strings.stringAsChars (x: lib.optionalString (x != ".") x) python.pythonVersion;
+        platform = stdenv.system;
+        cuda = lib.optionalString cudaSupport (if isCudaJetson then "_jetson" else "_gpu");
+        key = "${platform}_${pyVerNoDot}${cuda}";
+      in
+      fetchurl (packages.${key} or (throw "tensorflow-bin: unsupported configuration: ${key}"))
+    else
+      customSrc.src;
 
   buildInputs = [ llvmPackages.openmp ];
 
@@ -142,7 +150,7 @@ buildPythonPackage rec {
     # Then, in each package requiring `tensorflow`, our pythonRuntimeDepsCheck will fail with:
     # importlib.metadata.PackageNotFoundError: No package metadata was found for tensorflow
     # Hence, we manually rename the package to `tensorflow`.
-    lib.optionalString ((builtins.match ".*tensorflow_cpu.*" src.url) != null) ''
+    lib.optionalString ((builtins.match ".*tensorflow_cpu.*" src.url or "") != null) ''
       (
         cd $out/${python.sitePackages}
 
