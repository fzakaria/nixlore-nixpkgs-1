From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] dxvk_3: add flag and patch for Darwin compatibility
Date: Wed, 09 Dec 2026 18:41:40 +0000
Message-ID: <599963.patch.afb9363aad74@nixpkgs.nixlore.dev>
In-Reply-To: <599963@nixpkgs.nixlore.dev>
References: <599963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599963/commits/afb9363aad74066dd250c0149ce141c1ab9a23c7
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the only feature that DXVK requires, which is not implemented by
KosmicKrisp. With this patch, the FFXIV Evercold Benchmark runs.
---
 pkgs/by-name/dx/dxvk_3/package.nix            |  6 +++++
 .../patches/0001-darwin-dxvk-compat.patch     | 25 +++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/dx/dxvk_3/patches/0001-darwin-dxvk-compat.patch

diff --git a/pkgs/by-name/dx/dxvk_3/package.nix b/pkgs/by-name/dx/dxvk_3/package.nix
index 1fce36689ebd..937cc815a1a3 100644
--- a/pkgs/by-name/dx/dxvk_3/package.nix
+++ b/pkgs/by-name/dx/dxvk_3/package.nix
@@ -18,6 +18,7 @@
   sdl2Support ? (!stdenv.hostPlatform.isWindows),
   sdl3Support ? (!stdenv.hostPlatform.isWindows),
   glfwSupport ? (!stdenv.hostPlatform.isWindows),
+  enableDarwinCompat ? false,
 }:
 
 assert stdenv.hostPlatform.isWindows -> !glfwSupport && !sdl2Support && !sdl3Support;
@@ -51,6 +52,11 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true; # Needed for the DirectX headers, libdisplay-info, and dxbc-spirv
   };
 
+  patches = lib.optionals enableDarwinCompat [
+    # Patch DXVK to work with KosmicKrisp even though it doesn’t support some required features.
+    ./patches/0001-darwin-dxvk-compat.patch
+  ];
+
   postPatch = ''
     substituteInPlace subprojects/libdisplay-info/tool/gen-search-table.py \
       --replace-fail "/usr/bin/env python3" "${lib.getBin pkgsBuildHost.python3}/bin/python3"
diff --git a/pkgs/by-name/dx/dxvk_3/patches/0001-darwin-dxvk-compat.patch b/pkgs/by-name/dx/dxvk_3/patches/0001-darwin-dxvk-compat.patch
new file mode 100644
index 000000000000..530c1ca31cea
--- /dev/null
+++ b/pkgs/by-name/dx/dxvk_3/patches/0001-darwin-dxvk-compat.patch
@@ -0,0 +1,25 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Wed, 9 Dec 2026 12:19:49 -0500
+Subject: [PATCH 2/2] darwin-dxvk-compat
+
+---
+ src/dxvk/dxvk_device_info.cpp | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/dxvk/dxvk_device_info.cpp b/src/dxvk/dxvk_device_info.cpp
+index 0720e783..f8ffae0f 100644
+--- a/src/dxvk/dxvk_device_info.cpp
++++ b/src/dxvk/dxvk_device_info.cpp
+@@ -873,7 +873,7 @@ namespace dxvk {
+       ENABLE_FEATURE(core.features, depthClamp, true),
+       ENABLE_FEATURE(core.features, drawIndirectFirstInstance, false),
+       ENABLE_FEATURE(core.features, dualSrcBlend, true),
+-      ENABLE_FEATURE(core.features, fillModeNonSolid, true),
++      ENABLE_FEATURE(core.features, fillModeNonSolid, false),
+       ENABLE_FEATURE(core.features, fragmentStoresAndAtomics, true),
+       ENABLE_FEATURE(core.features, fullDrawIndexUint32, true),
+       ENABLE_FEATURE(core.features, geometryShader, true),
+-- 
+2.56.0
+
