From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/34] cuda-modules: use hostPlatform when downloading binaries
Date: Wed, 10 Jan 2024 02:36:48 +0000
Message-ID: <279952.patch.2057e243b20e@nixpkgs.nixlore.dev>
In-Reply-To: <279952@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952/commits/2057e243b20e3b34097b2fba0face2cb5e175e36
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/cutensor/extension.nix      | 4 ++--
 .../cuda-modules/generic-builders/manifest.nix            | 8 +++-----
 .../cuda-modules/generic-builders/multiplex.nix           | 4 ++--
 pkgs/development/cuda-modules/tensorrt/fixup.nix          | 6 +++---
 4 files changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/cuda-modules/cutensor/extension.nix b/pkgs/development/cuda-modules/cutensor/extension.nix
index 38b0b03248aa..29959fc013f9 100644
--- a/pkgs/development/cuda-modules/cutensor/extension.nix
+++ b/pkgs/development/cuda-modules/cutensor/extension.nix
@@ -13,9 +13,9 @@
 # - Instead of providing different releases for each version of CUDA, CuTensor has multiple subdirectories in `lib`
 #   -- one for each version of CUDA.
 {
+  backendStdenv,
   cudaVersion,
   flags,
-  targetPlatform,
   lib,
   mkVersionedPackageName,
 }:
@@ -93,7 +93,7 @@ let
   # LibPath are not constant across the same release -- one platform may support fewer
   # CUDA versions than another.
   # redistArch :: String
-  redistArch = flags.getRedistArch targetPlatform.system;
+  redistArch = flags.getRedistArch backendStdenv.hostPlatform.system;
   # platformIsSupported :: Manifests -> Boolean
   platformIsSupported =
     {feature, ...}:
diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
index 0a3c65f28fc3..fc1b899d1146 100644
--- a/pkgs/development/cuda-modules/generic-builders/manifest.nix
+++ b/pkgs/development/cuda-modules/generic-builders/manifest.nix
@@ -10,7 +10,6 @@
   markForCudatoolkitRootHook,
   flags,
   stdenv,
-  targetPlatform,
   # Builder-specific arguments
   # Short package name (e.g., "cuda_cccl")
   # pname : String
@@ -32,7 +31,6 @@ let
   inherit (lib)
     attrsets
     lists
-    meta
     strings
     trivial
     licenses
@@ -45,10 +43,10 @@ let
   supportedRedistArchs = builtins.attrNames featureRelease;
   # redistArch :: String
   # The redistArch is the name of the architecture for which the redistributable is built.
-  # It is `"unsupported"` if the redistributable is not supported on the target platform.
-  redistArch = flags.getRedistArch targetPlatform.system;
+  # It is `"unsupported"` if the redistributable is not supported on the hostPlatform.
+  redistArch = flags.getRedistArch backendStdenv.hostPlatform.system;
 
-  sourceMatchesHost = flags.getNixSystem redistArch == stdenv.hostPlatform.system;
+  sourceMatchesHost = flags.getNixSystem redistArch == backendStdenv.hostPlatform.system;
 in
 backendStdenv.mkDerivation (
   finalAttrs: {
diff --git a/pkgs/development/cuda-modules/generic-builders/multiplex.nix b/pkgs/development/cuda-modules/generic-builders/multiplex.nix
index deeb2da6e004..1cb6d8462b7d 100644
--- a/pkgs/development/cuda-modules/generic-builders/multiplex.nix
+++ b/pkgs/development/cuda-modules/generic-builders/multiplex.nix
@@ -1,9 +1,9 @@
 {
   # callPackage-provided arguments
+  backendStdenv,
   lib,
   cudaVersion,
   flags,
-  targetPlatform,
   # Expected to be passed by the caller
   mkVersionedPackageName,
   # pname :: String
@@ -74,7 +74,7 @@ let
   # Get all of the packages for our given platform.
   # redistArch :: String
   # Value is `"unsupported"` if the platform is not supported.
-  redistArch = flags.getRedistArch targetPlatform.system;
+  redistArch = flags.getRedistArch backendStdenv.hostPlatform.system;
 
   preferable =
     p1: p2: (isSupported p2 -> isSupported p1) && (strings.versionAtLeast p1.version p2.version);
diff --git a/pkgs/development/cuda-modules/tensorrt/fixup.nix b/pkgs/development/cuda-modules/tensorrt/fixup.nix
index c6cbd137a0e4..27851d3e1e56 100644
--- a/pkgs/development/cuda-modules/tensorrt/fixup.nix
+++ b/pkgs/development/cuda-modules/tensorrt/fixup.nix
@@ -1,7 +1,7 @@
 {
+  backendStdenv,
   cudaVersion,
   final,
-  targetPlatform,
   lib,
   mkVersionedPackageName,
   package,
@@ -18,7 +18,7 @@ let
     versions
     ;
   # targetArch :: String
-  targetArch = attrsets.attrByPath [ targetPlatform.system ] "unsupported" {
+  targetArch = attrsets.attrByPath [ backendStdenv.hostPlatform.system ] "unsupported" {
     x86_64-linux = "x86_64-linux-gnu";
     aarch64-linux = "aarch64-linux-gnu";
   };
@@ -106,7 +106,7 @@ finalAttrs: prevAttrs: {
   meta = prevAttrs.meta // {
     badPlatforms =
       prevAttrs.meta.badPlatforms or [ ]
-      ++ lib.optionals (targetArch == "unsupported") [ targetPlatform.system ];
+      ++ lib.optionals (targetArch == "unsupported") [ backendStdenv.hostPlatform.system ];
     homepage = "https://developer.nvidia.com/tensorrt";
     maintainers = prevAttrs.meta.maintainers ++ [maintainers.aidalgol];
   };
