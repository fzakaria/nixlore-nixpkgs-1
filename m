From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] torzu: use system vulkan libraries
Date: Sun, 26 Jan 2025 18:30:24 +0000
Message-ID: <377059.patch.af92d6c5f6f7@nixpkgs.nixlore.dev>
In-Reply-To: <377059@nixpkgs.nixlore.dev>
References: <377059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377059/commits/af92d6c5f6f7e8ec76e58c93d207099077754de4
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/torzu/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/torzu/package.nix b/pkgs/by-name/to/torzu/package.nix
index 06cd23badc4e..755c4b4d2cfb 100644
--- a/pkgs/by-name/to/torzu/package.nix
+++ b/pkgs/by-name/to/torzu/package.nix
@@ -27,6 +27,9 @@
   nv-codec-headers-12,
   pkg-config,
   qt6,
+  spirv-tools,
+  spirv-headers,
+  vulkan-utility-libraries,
   vulkan-headers,
   vulkan-loader,
   yasm,
@@ -147,7 +150,10 @@ stdenv.mkDerivation (finalAttrs: {
     # intentionally omitted: renderdoc - heavy, developer only
     SDL2
     # intentionally omitted: stb - header only libraries, vendor uses git snapshot
+    spirv-tools
+    spirv-headers
     vulkan-memory-allocator
+    vulkan-utility-libraries
     # intentionally omitted: xbyak - prefer vendored version for compatibility
     zlib
     zstd
@@ -167,10 +173,11 @@ stdenv.mkDerivation (finalAttrs: {
 
     # use system libraries
     # NB: "external" here means "from the externals/ directory in the source",
-    # so "off" means "use system"
+    # so "false" means "use system"
     (lib.cmakeBool "YUZU_USE_EXTERNAL_SDL2" false)
-    (lib.cmakeBool "YUZU_USE_EXTERNAL_VULKAN_HEADERS" true)
-    "-DVulkan_INCLUDE_DIRS=${vulkan-headers}/include"
+    (lib.cmakeBool "YUZU_USE_EXTERNAL_VULKAN_HEADERS" false)
+    (lib.cmakeBool "YUZU_USE_EXTERNAL_VULKAN_UTILITY_LIBRARIES" false)
+    (lib.cmakeBool "YUZU_USE_EXTERNAL_VULKAN_SPIRV_TOOLS" false)
 
     # # don't use system ffmpeg, suyu uses internal APIs
     # (lib.cmakeBool "YUZU_USE_BUNDLED_FFMPEG" true)
