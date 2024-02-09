From: "Martin Schwaighofer" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-cpp: add support for Vulkan backend
Date: Fri, 09 Feb 2024 19:36:18 +0000
Message-ID: <287554.patch.71fe311b1ff7@nixpkgs.nixlore.dev>
In-Reply-To: <287554@nixpkgs.nixlore.dev>
References: <287554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287554/commits/71fe311b1ff7e3c4637fc87860071df97c9e818e
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llama-cpp/package.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index 8ac649de9478..fbe3b9469812 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -15,10 +15,14 @@
 , openclSupport ? false
 , clblast
 
-, blasSupport ? !rocmSupport && !cudaSupport
+, vulkan-headers
+, vulkan-loader
+, vulkanSupport ? false
+
+, blasSupport ? !rocmSupport && !cudaSupport && !vulkanSupport
 , openblas
 , pkg-config
-, metalSupport ? stdenv.isDarwin && stdenv.isAarch64 && !openclSupport
+, metalSupport ? stdenv.isDarwin && stdenv.isAarch64 && !openclSupport && !vulkanSupport
 , patchelf
 , static ? true # if false will build the shared objects as well
 }:
@@ -82,6 +86,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     clblast
   ] ++ lib.optionals blasSupport [
     openblas
+  ] ++ lib.optionals vulkanSupport [
+    vulkan-headers
+    vulkan-loader
   ];
 
   cmakeFlags = [
@@ -110,6 +117,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (!static) [
     (lib.cmakeBool "BUILD_SHARED_LIBS" true)
+  ]
+  ++ lib.optionals vulkanSupport [
+    (lib.cmakeBool "LLAMA_VULKAN" true)
   ];
 
   installPhase = ''
@@ -146,7 +156,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     license = licenses.mit;
     mainProgram = "llama-cpp-main";
     maintainers = with maintainers; [ dit7ya elohmeier ];
-    broken = (effectiveStdenv.isDarwin && effectiveStdenv.isx86_64) || lib.count lib.id [openclSupport blasSupport rocmSupport cudaSupport] == 0;
+    broken = (effectiveStdenv.isDarwin && effectiveStdenv.isx86_64)
+      || lib.count lib.id [openclSupport blasSupport rocmSupport cudaSupport vulkanSupport] == 0;
     platforms = platforms.unix;
   };
 })
