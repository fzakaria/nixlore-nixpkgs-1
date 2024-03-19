From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cuda/aliases: init
Date: Tue, 19 Mar 2024 06:08:44 +0000
Message-ID: <297106.patch.3a5eac29dc53@nixpkgs.nixlore.dev>
In-Reply-To: <297106@nixpkgs.nixlore.dev>
References: <297106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297106/commits/3a5eac29dc536fafb639d182e59419767d70021e
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/aliases.nix           | 10 ++++++++++
 .../cuda-modules/setup-hooks/extension.nix          | 13 -------------
 pkgs/top-level/cuda-packages.nix                    |  7 +++++--
 3 files changed, 15 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/development/cuda-modules/aliases.nix

diff --git a/pkgs/development/cuda-modules/aliases.nix b/pkgs/development/cuda-modules/aliases.nix
new file mode 100644
index 000000000000..a87356166fef
--- /dev/null
+++ b/pkgs/development/cuda-modules/aliases.nix
@@ -0,0 +1,10 @@
+# Packges which have been deprecated or removed from cudaPackages
+final: prev: {
+  autoAddOpenGLRunpathHook =
+    final.callPackage
+      (
+        { lib, autoAddDriverRunpathHook }:
+        lib.warn "autoAddOpenGLRunpathHook has been renamed to autoAddDriverRunpathHook, and moved to top-level pkgs" autoAddDriverRunpathHook
+      )
+      {};
+}
diff --git a/pkgs/development/cuda-modules/setup-hooks/extension.nix b/pkgs/development/cuda-modules/setup-hooks/extension.nix
index 9e352bd5b3af..c00bfd4a68b5 100644
--- a/pkgs/development/cuda-modules/setup-hooks/extension.nix
+++ b/pkgs/development/cuda-modules/setup-hooks/extension.nix
@@ -32,19 +32,6 @@ final: _: {
       {}
     );
 
-  autoAddOpenGLRunpathHook =
-    final.callPackage
-      (
-        {addOpenGLRunpath, makeSetupHook}:
-        makeSetupHook
-          {
-            name = "auto-add-opengl-runpath-hook";
-            propagatedBuildInputs = [addOpenGLRunpath];
-          }
-          ./auto-add-opengl-runpath-hook.sh
-      )
-      {};
-
   # autoAddCudaCompatRunpathHook hook must be added AFTER `setupCudaHook`. Both
   # hooks prepend a path with `libcuda.so` to the `DT_RUNPATH` section of
   # patched elf files, but `cuda_compat` path must take precedence (otherwise,
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 4b8ad4646485..b49898c431b6 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -26,6 +26,7 @@
   lib,
   newScope,
   pkgs,
+  config,
   __attrsFailEvaluation ? true,
 }:
 let
@@ -85,7 +86,7 @@ let
       (strings.replaceStrings ["."] ["_"] (versions.majorMinor version))
     ];
 
-  composedExtension = fixedPoints.composeManyExtensions [
+  composedExtension = fixedPoints.composeManyExtensions ([
     (import ../development/cuda-modules/setup-hooks/extension.nix)
     (callPackage ../development/cuda-modules/cuda/extension.nix {inherit cudaVersion;})
     (callPackage ../development/cuda-modules/cuda/overrides.nix {inherit cudaVersion;})
@@ -108,7 +109,9 @@ let
     })
     (callPackage ../development/cuda-modules/cuda-samples/extension.nix {inherit cudaVersion;})
     (callPackage ../development/cuda-modules/cuda-library-samples/extension.nix {})
-  ];
+  ] ++ lib.optionals (config.allowAliases or true) [
+    (callPackage ../development/cuda-modules/aliases.nix {})
+  ]);
 
   cudaPackages = customisation.makeScope newScope (
     fixedPoints.extends composedExtension passthruFunction
