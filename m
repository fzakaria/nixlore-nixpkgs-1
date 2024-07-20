From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] cudaPackages.writeGpuTestPython: allow a selector for `libraries` to accommodate different python versions
Date: Sat, 20 Jul 2024 13:20:09 +0000
Message-ID: <328661.patch.c774c7bffe0d@nixpkgs.nixlore.dev>
In-Reply-To: <328661@nixpkgs.nixlore.dev>
References: <328661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328661/commits/c774c7bffe0d5fbf3da5c61e9b8bc3a8d8b11cf7
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/write-gpu-python-test.nix    | 28 +++++++++++++++++--
 1 file changed, 26 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/write-gpu-python-test.nix b/pkgs/development/cuda-modules/write-gpu-python-test.nix
index 5f0d5c6b8fe6..10b10fa3f923 100644
--- a/pkgs/development/cuda-modules/write-gpu-python-test.nix
+++ b/pkgs/development/cuda-modules/write-gpu-python-test.nix
@@ -2,16 +2,40 @@
   lib,
   writers,
   runCommand,
+  python3Packages,
 }:
 {
   feature ? "cuda",
   name ? feature,
-  libraries ? [ ],
+  libraries ? [ ], # [PythonPackage] | (PackageSet -> [PythonPackage])
 }:
+
+let
+  inherit (builtins) isFunction all;
+  librariesFun = if isFunction libraries then libraries else (_: libraries);
+in
+
+assert lib.assertMsg (
+  isFunction libraries || all (python3Packages.hasPythonModule) libraries
+) "writeGpuTestPython was passed `libraries` from the wrong python release";
+
 content:
 
 let
-  tester = writers.writePython3Bin "tester-${name}" { inherit libraries; } content;
+  interpreter = python3Packages.python.withPackages librariesFun;
+  tester =
+    runCommand "tester-${name}"
+      {
+        inherit content;
+        passAsFile = [ "content" ];
+      }
+      ''
+        mkdir -p "$out"/bin
+        cat << EOF >"$out"/bin/"tester-${name}"
+        #!${lib.getExe interpreter}
+        EOF
+        cat "$contentPath" >>"$out"/bin/"tester-${name}"
+      '';
   tester' = tester.overrideAttrs (oldAttrs: {
     passthru.gpuCheck =
       runCommand "test-${name}"
