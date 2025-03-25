From: "niggowai" <noreply@niggo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tabby: Add support for vulkan. Vulkan can be enabled with build flag `acceleration = "vulkan"`
Date: Tue, 25 Mar 2025 21:08:17 +0000
Message-ID: <393202.patch.85d11c266022@nixpkgs.nixlore.dev>
In-Reply-To: <393202@nixpkgs.nixlore.dev>
References: <393202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393202/commits/85d11c266022f164d5e265837d42b6bd40399ab7
X-GitHub-Login: niggowai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tabby/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tabby/package.nix b/pkgs/by-name/ta/tabby/package.nix
index 439c9e866bf2..0be0b6bc8261 100644
--- a/pkgs/by-name/ta/tabby/package.nix
+++ b/pkgs/by-name/ta/tabby/package.nix
@@ -21,7 +21,8 @@
   cudaSupport ? config.cudaSupport,
   rocmSupport ? config.rocmSupport,
   metalSupport ? stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64,
-  # one of [ null "cpu" "rocm" "cuda" "metal" ];
+  vulkanSupport ? false,
+  # one of [ null "cpu" "rocm" "cuda" "metal" "vulkan"];
   acceleration ? null,
 }:
 
@@ -38,6 +39,7 @@ let
     (optional cudaSupport "cuda")
     (optional rocmSupport "rocm")
     (optional metalSupport "metal")
+    (optional vulkanSupport "vulkan")
   ];
 
   warnIfMultipleAccelerationMethods =
@@ -82,6 +84,7 @@ let
     "rocm"
     "cuda"
     "metal"
+    "vulkan"
   ];
 
   # TODO(ghthor): there is a bug here where featureDevice could be cuda, but enableCuda is false
@@ -89,6 +92,7 @@ let
   enableRocm = validAccel && (featureDevice == "rocm") && (warnIfNotLinux "rocm");
   enableCuda = validAccel && (featureDevice == "cuda") && (warnIfNotLinux "cuda");
   enableMetal = validAccel && (featureDevice == "metal") && (warnIfNotDarwinAarch64 "metal");
+  enableVulkan = validAccel && (featureDevice == "vulkan");
 
   # We have to use override here because tabby doesn't actually tell llama-cpp
   # to use a specific device type as it is relying on llama-cpp only being
@@ -100,6 +104,7 @@ let
     rocmSupport = enableRocm;
     cudaSupport = enableCuda;
     metalSupport = enableMetal;
+    vulkanSupport = enableVulkan;
   };
 
   # TODO(ghthor): some of this can be removed
