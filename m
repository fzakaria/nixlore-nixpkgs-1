From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] cudaPackages.writeGpuTestPython: sync the attr and the filesystem paths
Date: Sat, 20 Jul 2024 13:20:10 +0000
Message-ID: <328661.patch.2d5e573acf2a@nixpkgs.nixlore.dev>
In-Reply-To: <328661@nixpkgs.nixlore.dev>
References: <328661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328661/commits/2d5e573acf2af54df6a8d6bcc4dc5dce639b2d72
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/write-gpu-python-test.nix    | 53 -------------------
 .../cuda-modules/write-gpu-test-python.nix    | 53 +++++++++++++++++++
 pkgs/top-level/cuda-packages.nix              |  2 +-
 3 files changed, 54 insertions(+), 54 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/write-gpu-python-test.nix
 create mode 100644 pkgs/development/cuda-modules/write-gpu-test-python.nix

diff --git a/pkgs/development/cuda-modules/write-gpu-python-test.nix b/pkgs/development/cuda-modules/write-gpu-python-test.nix
deleted file mode 100644
index 10b10fa3f923..000000000000
--- a/pkgs/development/cuda-modules/write-gpu-python-test.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  writers,
-  runCommand,
-  python3Packages,
-}:
-{
-  feature ? "cuda",
-  name ? feature,
-  libraries ? [ ], # [PythonPackage] | (PackageSet -> [PythonPackage])
-}:
-
-let
-  inherit (builtins) isFunction all;
-  librariesFun = if isFunction libraries then libraries else (_: libraries);
-in
-
-assert lib.assertMsg (
-  isFunction libraries || all (python3Packages.hasPythonModule) libraries
-) "writeGpuTestPython was passed `libraries` from the wrong python release";
-
-content:
-
-let
-  interpreter = python3Packages.python.withPackages librariesFun;
-  tester =
-    runCommand "tester-${name}"
-      {
-        inherit content;
-        passAsFile = [ "content" ];
-      }
-      ''
-        mkdir -p "$out"/bin
-        cat << EOF >"$out"/bin/"tester-${name}"
-        #!${lib.getExe interpreter}
-        EOF
-        cat "$contentPath" >>"$out"/bin/"tester-${name}"
-      '';
-  tester' = tester.overrideAttrs (oldAttrs: {
-    passthru.gpuCheck =
-      runCommand "test-${name}"
-        {
-          nativeBuildInputs = [ tester' ];
-          requiredSystemFeatures = [ feature ];
-        }
-        ''
-          set -e
-          ${tester.meta.mainProgram or (lib.getName tester')}
-          touch $out
-        '';
-  });
-in
-tester'
diff --git a/pkgs/development/cuda-modules/write-gpu-test-python.nix b/pkgs/development/cuda-modules/write-gpu-test-python.nix
new file mode 100644
index 000000000000..10b10fa3f923
--- /dev/null
+++ b/pkgs/development/cuda-modules/write-gpu-test-python.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  writers,
+  runCommand,
+  python3Packages,
+}:
+{
+  feature ? "cuda",
+  name ? feature,
+  libraries ? [ ], # [PythonPackage] | (PackageSet -> [PythonPackage])
+}:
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
+content:
+
+let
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
+  tester' = tester.overrideAttrs (oldAttrs: {
+    passthru.gpuCheck =
+      runCommand "test-${name}"
+        {
+          nativeBuildInputs = [ tester' ];
+          requiredSystemFeatures = [ feature ];
+        }
+        ''
+          set -e
+          ${tester.meta.mainProgram or (lib.getName tester')}
+          touch $out
+        '';
+  });
+in
+tester'
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 5540b89f1b98..639fa70446be 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -81,7 +81,7 @@ let
     nccl = final.callPackage ../development/cuda-modules/nccl { };
     nccl-tests = final.callPackage ../development/cuda-modules/nccl-tests { };
 
-    writeGpuTestPython = final.callPackage ../development/cuda-modules/write-gpu-python-test.nix { };
+    writeGpuTestPython = final.callPackage ../development/cuda-modules/write-gpu-test-python.nix { };
   });
 
   mkVersionedPackageName =
