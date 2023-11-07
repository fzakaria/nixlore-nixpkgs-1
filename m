From: "Sebastian Neubauer" <Sebastian.Neubauer@amd.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulkan-cts: 1.3.7.0 -> 1.3.7.1
Date: Tue, 07 Nov 2023 14:37:38 +0000
Message-ID: <266070.patch.05602c03e059@nixpkgs.nixlore.dev>
In-Reply-To: <266070@nixpkgs.nixlore.dev>
References: <266070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266070/commits/05602c03e059f2d85945187a0a26dc35f09bf7c3
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/KhronosGroup/VK-GL-CTS/releases/tag/vulkan-cts-1.3.7.1

Also add an impureTest that runs a test on the GPU.
---
 pkgs/tools/graphics/vulkan-cts/default.nix |  6 ++++--
 pkgs/tools/graphics/vulkan-cts/test.nix    | 22 ++++++++++++++++++++++
 2 files changed, 26 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/tools/graphics/vulkan-cts/test.nix

diff --git a/pkgs/tools/graphics/vulkan-cts/default.nix b/pkgs/tools/graphics/vulkan-cts/default.nix
index aba088a1128f..35ed0ef4582e 100644
--- a/pkgs/tools/graphics/vulkan-cts/default.nix
+++ b/pkgs/tools/graphics/vulkan-cts/default.nix
@@ -1,4 +1,5 @@
 { lib, stdenv
+, callPackage
 , fetchFromGitHub
 , fetchurl
 , cmake
@@ -37,13 +38,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vulkan-cts";
-  version = "1.3.7.0";
+  version = "1.3.7.1";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "VK-GL-CTS";
     rev = "${finalAttrs.pname}-${finalAttrs.version}";
-    hash = "sha256-f7i7gytk3cKeFQD0FR+nrUR2o0FWaJWKG7OpDz9u42E=";
+    hash = "sha256-V9QwWIIEALEsAhFzjloV6nUDomIpQGy+CImrLwJVZcI=";
   };
 
   prePatch = ''
@@ -104,6 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru.updateScript = ./update.sh;
+  passthru.impureTests = { vulkan-cts = callPackage ./test.nix {}; };
 
   meta = with lib; {
     description = "Khronos Vulkan Conformance Tests";
diff --git a/pkgs/tools/graphics/vulkan-cts/test.nix b/pkgs/tools/graphics/vulkan-cts/test.nix
new file mode 100644
index 000000000000..b9ca54129c02
--- /dev/null
+++ b/pkgs/tools/graphics/vulkan-cts/test.nix
@@ -0,0 +1,22 @@
+{ lib, makeImpureTest, vulkan-cts, mesa }:
+makeImpureTest {
+  name = "vulkan-cts";
+  testedPackage = "vulkan-cts";
+
+  sandboxPaths = [ "/sys" "/dev/dri" ];
+
+  nativeBuildInputs = [ vulkan-cts ];
+
+  # Make mesa drivers available, they should support most common GPUs
+  testScript = ''
+    icds=(${mesa.drivers}/share/vulkan/icd.d/*.json)
+    IFS=: eval 'export VK_ICD_FILENAMES=''${icds[*]}'
+    echo VK_ICD_FILENAMES="$VK_ICD_FILENAMES"
+
+    deqp-vk -n dEQP-VK.api.smoke.triangle
+  '';
+
+  meta = with lib.maintainers; {
+    maintainers = [ Flakebi ];
+  };
+}
