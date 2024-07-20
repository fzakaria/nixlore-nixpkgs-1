From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] cudaPackages.writeGpuTestPython: accept makeWrapperArgs
Date: Sat, 20 Jul 2024 13:20:11 +0000
Message-ID: <328661.patch.e863b5843a32@nixpkgs.nixlore.dev>
In-Reply-To: <328661@nixpkgs.nixlore.dev>
References: <328661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328661/commits/e863b5843a3223998adf3f634aa1e6e7af0db6d4
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/write-gpu-test-python.nix    | 33 +++++++++++++------
 1 file changed, 23 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/cuda-modules/write-gpu-test-python.nix b/pkgs/development/cuda-modules/write-gpu-test-python.nix
index 10b10fa3f923..23282e916929 100644
--- a/pkgs/development/cuda-modules/write-gpu-test-python.nix
+++ b/pkgs/development/cuda-modules/write-gpu-test-python.nix
@@ -1,14 +1,15 @@
 {
   lib,
-  writers,
   runCommand,
   python3Packages,
+  makeWrapper,
 }:
 {
   feature ? "cuda",
-  name ? feature,
+  name ? if feature == null then "cpu" else feature,
   libraries ? [ ], # [PythonPackage] | (PackageSet -> [PythonPackage])
-}:
+  ...
+}@args:
 
 let
   inherit (builtins) isFunction all;
@@ -25,23 +26,35 @@ let
   interpreter = python3Packages.python.withPackages librariesFun;
   tester =
     runCommand "tester-${name}"
-      {
-        inherit content;
-        passAsFile = [ "content" ];
-      }
+      (
+        lib.removeAttrs args [
+          "libraries"
+          "name"
+        ]
+        // {
+          inherit content;
+          nativeBuildInputs = args.nativeBuildInputs or [ ] ++ [ makeWrapper ];
+          passAsFile = args.passAsFile or [ ] ++ [ "content" ];
+        }
+      )
       ''
         mkdir -p "$out"/bin
-        cat << EOF >"$out"/bin/"tester-${name}"
+        cat << EOF >"$out/bin/$name"
         #!${lib.getExe interpreter}
         EOF
-        cat "$contentPath" >>"$out"/bin/"tester-${name}"
+        cat "$contentPath" >>"$out/bin/$name"
+        chmod +x "$out/bin/$name"
+
+        if [[ -n "''${makeWrapperArgs+''${makeWrapperArgs[@]}}" ]] ; then
+          wrapProgram "$out/bin/$name" ''${makeWrapperArgs[@]}
+        fi
       '';
   tester' = tester.overrideAttrs (oldAttrs: {
     passthru.gpuCheck =
       runCommand "test-${name}"
         {
           nativeBuildInputs = [ tester' ];
-          requiredSystemFeatures = [ feature ];
+          requiredSystemFeatures = lib.optionals (feature != null) [ feature ];
         }
         ''
           set -e
