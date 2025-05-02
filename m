From: "Sebastian Neubauer" <Sebastian.Neubauer@amd.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulkan-cts: 1.4.2.0 -> 1.4.3.1
Date: Fri, 02 May 2025 09:55:52 +0000
Message-ID: <403589.patch.bf888fe11107@nixpkgs.nixlore.dev>
In-Reply-To: <403589@nixpkgs.nixlore.dev>
References: <403589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403589/commits/bf888fe11107abee930050593494bbceeb49ebc1
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/KhronosGroup/VK-GL-CTS/releases/tag/vulkan-cts-1.4.2.1
Changelog: https://github.com/KhronosGroup/VK-GL-CTS/releases/tag/vulkan-cts-1.4.3.1

Fix build by patching FetchContent to find vulkan-headers.
---
 pkgs/by-name/vu/vulkan-cts/package.nix |  7 +++++--
 pkgs/by-name/vu/vulkan-cts/sources.nix | 28 +++++++++++++-------------
 2 files changed, 19 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/vu/vulkan-cts/package.nix b/pkgs/by-name/vu/vulkan-cts/package.nix
index d5e752a47358..25e96e69b812 100644
--- a/pkgs/by-name/vu/vulkan-cts/package.nix
+++ b/pkgs/by-name/vu/vulkan-cts/package.nix
@@ -45,13 +45,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vulkan-cts";
-  version = "1.4.2.0";
+  version = "1.4.3.1";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "VK-GL-CTS";
     rev = "vulkan-cts-${finalAttrs.version}";
-    hash = "sha256-+ydv67uQkoofU3GrSJWosb99DrGDGs80z+hq9MpFIpA=";
+    hash = "sha256-DW9Js4eVC7I5pyjdmcP6TdLZ9RrFKfizAgOYuQmzF5Q=";
   };
 
   prePatch = ''
@@ -64,6 +64,9 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace external/vulkan-validationlayers/CMakeLists.txt \
       --replace-fail 'UPDATE_DEPS ON' 'UPDATE_DEPS OFF'
 
+    substituteInPlace external/vulkan-video-samples/src/cmake/FindVulkanSDK.cmake \
+      --replace-fail 'GIT_TAG main' 'GIT_TAG main FIND_PACKAGE_ARGS NAMES VulkanHeaders'
+
     chmod u+w -R external
   '';
 
diff --git a/pkgs/by-name/vu/vulkan-cts/sources.nix b/pkgs/by-name/vu/vulkan-cts/sources.nix
index 34a9ab4effbe..3f2dff809042 100644
--- a/pkgs/by-name/vu/vulkan-cts/sources.nix
+++ b/pkgs/by-name/vu/vulkan-cts/sources.nix
@@ -4,15 +4,15 @@ rec {
   amber = fetchFromGitHub {
     owner = "google";
     repo = "amber";
-    rev = "6fa5ac1fb3b01c93eef3caa2aeb8841565e38d90";
-    hash = "sha256-JUrOz+hpGk8rgxMLzrCrfbM60HsLyRnf6cG4j2BqMq0=";
+    rev = "57ba1ca211b6f4890c013dcf42cb16069ae916dd";
+    hash = "sha256-mV9Eb+4rWDLAYCwyhAY42uuc8WqWwoOvT/Q8ov/2ISA=";
   };
 
   glslang = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "glslang";
-    rev = "1b65bd602b23d401d1c4c86dfa90a36a52c66294";
-    hash = "sha256-W1a6qeW4W4eNMl2UXEl0HpuLngtUjVsJI/MaiZ5wcWQ=";
+    rev = "963588074b26326ff0426c8953c1235213309bdb";
+    hash = "sha256-HLmTUILBohdM99H8UTyuzo1rTVKONkfCpniVWcvE2W8=";
   };
 
   jsoncpp = fetchFromGitHub {
@@ -32,15 +32,15 @@ rec {
   spirv-headers = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Headers";
-    rev = "767e901c986e9755a17e7939b3046fc2911a4bbd";
-    hash = "sha256-mXj6HDIEEjvGLO3nJEIRxdJN28/xUA2W+r9SRnh71LU=";
+    rev = "6d0784e9f1ab92c17eeea94821b2465c14a52be9";
+    hash = "sha256-zAkAK3Dry7YM2xVs1Uwah2cwe8c8WJERLnsxghaMRiM=";
   };
 
   spirv-tools = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Tools";
-    rev = "3364b982713a0440d1d342dd5eec65b122a61b71";
-    hash = "sha256-zVo1i/AgwPBXVXgKpdubX0TTu7gqoX88BzZfhRZ4Z2o=";
+    rev = "f06e0f3d2e5acfe4b14e714e4103dd1ccdb237e5";
+    hash = "sha256-1t27QeNqGlevMC3BtN70rnPFgUcX/a811+UaUpMWe+o=";
   };
 
   video_generator = fetchFromGitHub {
@@ -53,22 +53,22 @@ rec {
   vulkan-docs = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "Vulkan-Docs";
-    rev = "645c59c70e826d9738b6bb103316c03d887dfed3";
-    hash = "sha256-r3JqAt0+JUwQS9JuWbKDx9L3ceDPQfYaAtnRz3l07ig=";
+    rev = "112aee75d162412a4623e7d22a3de52e0233cbf5";
+    hash = "sha256-6aeaQyNhI30Zr7ZrT7bgSWau24ADSrHnKyyhTjd4ELQ=";
   };
 
   vulkan-validationlayers = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "Vulkan-ValidationLayers";
-    rev = "6cf616f131e9870c499a50441bca2d07ccda9733";
-    hash = "sha256-nKamcLF17IA56tcxQLc8zUbkB9yQCW+Nag+Wn8pUqUg=";
+    rev = "6ae58a2b17b2bcebdc5377995007391b85ffa10f";
+    hash = "sha256-1Swwe7TsHinOXF1eNAdkDRzujTD/BK4HLxOVzd1tDQ8=";
   };
 
   vulkan-video-samples = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "Vulkan-Video-Samples";
-    rev = "0e87744edbb84c9c56c3fc8de9ea5150af5ee4ea";
-    hash = "sha256-CZ1zoX9gI+Ac/jf2IxWk59NXPiW6qcMhj9laoZnQfd8=";
+    rev = "a22e0084e6f38a16dc0dcebb4c19a14651a6665b";
+    hash = "sha256-LXCyFS/hRN4l+z5jNwT9G3MQ05tK+xqgz8uY8qje4jw=";
   };
 
   prePatch = ''
