From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lact: fix opencl support
Date: Wed, 28 May 2025 20:44:08 +0000
Message-ID: <411886.patch.ded3843eaced@nixpkgs.nixlore.dev>
In-Reply-To: <411886@nixpkgs.nixlore.dev>
References: <411886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411886/commits/ded3843eaced8468b18429ee2e9a9f7b3b9a6823
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 pkgs/by-name/la/lact/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
index 8da5d876e930..8058349d6a80 100644
--- a/pkgs/by-name/la/lact/package.nix
+++ b/pkgs/by-name/la/lact/package.nix
@@ -58,10 +58,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
         lib.makeLibraryPath [
           vulkan-loader
           libdrm
+          ocl-icd
         ]
       }"
       "-C link-arg=-Wl,--add-needed,${vulkan-loader}/lib/libvulkan.so"
       "-C link-arg=-Wl,--add-needed,${libdrm}/lib/libdrm.so"
+      "-C link-arg=-Wl,--add-needed,${ocl-icd}/lib/libOpenCL.so"
     ]
   );
 
@@ -104,10 +106,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     patchelf $out/bin/.lact-wrapped \
     --add-needed libvulkan.so \
     --add-needed libdrm.so \
+    --add-needed libOpenCL.so \
     --add-rpath ${
       lib.makeLibraryPath [
         vulkan-loader
         libdrm
+        ocl-icd
       ]
     }
   '';
