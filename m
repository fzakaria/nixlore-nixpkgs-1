From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/34] cuda-modules: always get *Platform from stdenv
Date: Wed, 10 Jan 2024 02:36:50 +0000
Message-ID: <279952.patch.1aa56f017116@nixpkgs.nixlore.dev>
In-Reply-To: <279952@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952/commits/1aa56f017116b209784f770d65102e1f3fb7191a
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/cuda-library-samples/extension.nix    |  6 ++++--
 .../cuda-modules/cuda-samples/extension.nix            |  4 ++--
 pkgs/development/cuda-modules/cuda-samples/generic.nix |  3 ++-
 pkgs/development/cuda-modules/flags.nix                | 10 +++++++---
 .../cuda-modules/generic-builders/manifest.nix         |  6 ++++--
 pkgs/development/cuda-modules/tensorrt/fixup.nix       |  7 +++++--
 6 files changed, 24 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/cuda-modules/cuda-library-samples/extension.nix b/pkgs/development/cuda-modules/cuda-library-samples/extension.nix
index 4cb34af73209..9092a653bd5e 100644
--- a/pkgs/development/cuda-modules/cuda-library-samples/extension.nix
+++ b/pkgs/development/cuda-modules/cuda-library-samples/extension.nix
@@ -1,8 +1,10 @@
-{hostPlatform, lib}:
+{backendStdenv, lib}:
 let
+  inherit (backendStdenv.hostPlatform) isx86_64 isLinux;
+
   # Samples are built around the CUDA Toolkit, which is not available for
   # aarch64. Check for both CUDA version and platform.
-  platformIsSupported = hostPlatform.isx86_64 && hostPlatform.isLinux;
+  platformIsSupported = isx86_64 && isLinux;
 
   # Build our extension
   extension =
diff --git a/pkgs/development/cuda-modules/cuda-samples/extension.nix b/pkgs/development/cuda-modules/cuda-samples/extension.nix
index d41da90cd5d0..90a124f80fa7 100644
--- a/pkgs/development/cuda-modules/cuda-samples/extension.nix
+++ b/pkgs/development/cuda-modules/cuda-samples/extension.nix
@@ -1,6 +1,6 @@
 {
+  backendStdenv,
   cudaVersion,
-  hostPlatform,
   lib,
 }:
 let
@@ -26,7 +26,7 @@ let
   # Samples are built around the CUDA Toolkit, which is not available for
   # aarch64. Check for both CUDA version and platform.
   cudaVersionIsSupported = cudaVersionToHash ? ${cudaVersion};
-  platformIsSupported = hostPlatform.isx86_64;
+  platformIsSupported = backendStdenv.hostPlatform.isx86_64;
   isSupported = cudaVersionIsSupported && platformIsSupported;
 
   # Build our extension
diff --git a/pkgs/development/cuda-modules/cuda-samples/generic.nix b/pkgs/development/cuda-modules/cuda-samples/generic.nix
index 3d1dac015e16..e2a33cd7839c 100644
--- a/pkgs/development/cuda-modules/cuda-samples/generic.nix
+++ b/pkgs/development/cuda-modules/cuda-samples/generic.nix
@@ -14,6 +14,7 @@
 }:
 let
   inherit (lib) lists strings;
+  inherit (backendStdenv.hostPlatform.parsed) cpu kernel;
 in
 backendStdenv.mkDerivation (
   finalAttrs: {
@@ -64,7 +65,7 @@ backendStdenv.mkDerivation (
     installPhase = ''
       runHook preInstall
 
-      install -Dm755 -t $out/bin bin/${backendStdenv.hostPlatform.parsed.cpu.name}/${backendStdenv.hostPlatform.parsed.kernel.name}/release/*
+      install -Dm755 -t $out/bin bin/${cpu.name}/${kernel.name}/release/*
 
       runHook postInstall
     '';
diff --git a/pkgs/development/cuda-modules/flags.nix b/pkgs/development/cuda-modules/flags.nix
index 50a69d6fd1d1..89ddfe53aea9 100644
--- a/pkgs/development/cuda-modules/flags.nix
+++ b/pkgs/development/cuda-modules/flags.nix
@@ -2,14 +2,12 @@
 # Gpu :: AttrSet
 #   - See the documentation in ./gpus.nix.
 {
+  backendStdenv,
   config,
   cudaCapabilities ? (config.cudaCapabilities or []),
   cudaForwardCompat ? (config.cudaForwardCompat or true),
   lib,
   cudaVersion,
-  buildPlatform,
-  hostPlatform,
-  targetPlatform,
   # gpus :: List Gpu
   gpus,
 }:
@@ -22,6 +20,12 @@ let
     trivial
     ;
 
+  inherit (backendStdenv)
+    buildPlatform
+    hostPlatform
+    targetPlatform
+    ;
+
   # Flags are determined based on your CUDA toolkit by default.  You may benefit
   # from improved performance, reduced file size, or greater hardware support by
   # passing a configuration based on your specific GPU environment.
diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
index fc1b899d1146..cb49f98d7759 100644
--- a/pkgs/development/cuda-modules/generic-builders/manifest.nix
+++ b/pkgs/development/cuda-modules/generic-builders/manifest.nix
@@ -38,15 +38,17 @@ let
     sourceTypes
     ;
 
+  inherit (backendStdenv) hostPlatform;
+
   # Get the redist architectures for which package provides distributables.
   # These are used by meta.platforms.
   supportedRedistArchs = builtins.attrNames featureRelease;
   # redistArch :: String
   # The redistArch is the name of the architecture for which the redistributable is built.
   # It is `"unsupported"` if the redistributable is not supported on the hostPlatform.
-  redistArch = flags.getRedistArch backendStdenv.hostPlatform.system;
+  redistArch = flags.getRedistArch hostPlatform.system;
 
-  sourceMatchesHost = flags.getNixSystem redistArch == backendStdenv.hostPlatform.system;
+  sourceMatchesHost = flags.getNixSystem redistArch == hostPlatform.system;
 in
 backendStdenv.mkDerivation (
   finalAttrs: {
diff --git a/pkgs/development/cuda-modules/tensorrt/fixup.nix b/pkgs/development/cuda-modules/tensorrt/fixup.nix
index 27851d3e1e56..f632f1b138d9 100644
--- a/pkgs/development/cuda-modules/tensorrt/fixup.nix
+++ b/pkgs/development/cuda-modules/tensorrt/fixup.nix
@@ -17,8 +17,11 @@ let
     strings
     versions
     ;
+
+  inherit (backendStdenv) hostPlatform;
+
   # targetArch :: String
-  targetArch = attrsets.attrByPath [ backendStdenv.hostPlatform.system ] "unsupported" {
+  targetArch = attrsets.attrByPath [ hostPlatform.system ] "unsupported" {
     x86_64-linux = "x86_64-linux-gnu";
     aarch64-linux = "aarch64-linux-gnu";
   };
@@ -106,7 +109,7 @@ finalAttrs: prevAttrs: {
   meta = prevAttrs.meta // {
     badPlatforms =
       prevAttrs.meta.badPlatforms or [ ]
-      ++ lib.optionals (targetArch == "unsupported") [ backendStdenv.hostPlatform.system ];
+      ++ lib.optionals (targetArch == "unsupported") [ hostPlatform.system ];
     homepage = "https://developer.nvidia.com/tensorrt";
     maintainers = prevAttrs.meta.maintainers ++ [maintainers.aidalgol];
   };
