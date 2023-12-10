From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cuda_compat: automatically discover libnvrm* on nvidia jetsons
Date: Sun, 10 Dec 2023 17:28:13 +0000
Message-ID: <273389.patch.887357701e4c@nixpkgs.nixlore.dev>
In-Reply-To: <273389@nixpkgs.nixlore.dev>
References: <273389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273389/commits/887357701e4cc9108adff96288be4b7682d059f2
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/cuda/overrides.nix           | 47 +++++++++++++++++--
 1 file changed, 43 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
index fd32978bfb59..d380de96bd71 100644
--- a/pkgs/development/cuda-modules/cuda/overrides.nix
+++ b/pkgs/development/cuda-modules/cuda/overrides.nix
@@ -1,4 +1,8 @@
-{cudaVersion, lib}:
+{
+  cudaVersion,
+  lib,
+  stdenv,
+}:
 let
   inherit (lib) attrsets lists strings;
   # cudaVersionOlder : Version -> Boolean
@@ -43,9 +47,44 @@ attrsets.filterAttrs (attr: _: (builtins.hasAttr attr prev)) {
   );
 
   cuda_compat = prev.cuda_compat.overrideAttrs (
-    prevAttrs: {
-      env.autoPatchelfIgnoreMissingDeps =
-        prevAttrs.env.autoPatchelfIgnoreMissingDeps + " libnvrm_gpu.so libnvrm_mem.so libnvdla_runtime.so";
+    prevAttrs: rec {
+      env.autoPatchelfIgnoreMissingDeps = builtins.concatStringsSep " " (
+        [
+          prevAttrs.env.autoPatchelfIgnoreMissingDeps
+          "libnvrm_gpu.so"
+          "libnvrm_mem.so"
+          "libnvdla_runtime.so"
+        ]
+        ++ libcudaExtraNeeded
+      );
+
+      # Append the jetpack's libnvrm_{gpu,mem}.so impure location with the lowest priority.
+      # This way we trade safety for the out-of-the box experience on jetsons.
+      appendRunpaths = [
+        "${stdenv.cc.cc.lib}/lib"
+      ] ++ prevAttrs.appendRunpaths ++ ["/usr/lib/aarch64-linux-gnu/tegra/"];
+
+      libcudaExtraNeeded = [
+        "libnvos.so"
+        "libnvsocsys.so"
+        "libnvrm_sync.so"
+        "libnvos.so"
+        "libnvsciipc.so"
+        "libnvsocsys.so"
+        "libnvrm_chip.so"
+        "libnvrm_host1x.so"
+        "libstdc++.so"
+      ];
+
+      # Remove once autoPatchelfHook supports __structuredAttrs
+      preFixup = ''
+        appendRunpaths="''${appendRunpaths[@]}"
+
+        for needed in "''${libcudaExtraNeeded[@]}" ; do
+          patchelf "$out/compat/libcuda.so" --add-needed "$needed"
+        done
+      '';
+
       # `cuda_compat` only works on aarch64-linux, and only when building for Jetson devices.
       brokenConditions = prevAttrs.brokenConditions // {
         "Trying to use cuda_compat on aarch64-linux targeting non-Jetson devices" =
