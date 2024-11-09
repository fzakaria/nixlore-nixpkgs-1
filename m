From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scopehal-apps: darwin support
Date: Sat, 09 Nov 2024 17:33:39 +0000
Message-ID: <354815.patch.5b74eb9b909e@nixpkgs.nixlore.dev>
In-Reply-To: <354815@nixpkgs.nixlore.dev>
References: <354815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354815/commits/5b74eb9b909e652fb27452074c071bb18c588e4e
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scopehal-apps/package.nix | 75 +++++++++++++++--------
 1 file changed, 49 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/sc/scopehal-apps/package.nix b/pkgs/by-name/sc/scopehal-apps/package.nix
index 9b13dcf52be5..aae1cbb53f04 100644
--- a/pkgs/by-name/sc/scopehal-apps/package.nix
+++ b/pkgs/by-name/sc/scopehal-apps/package.nix
@@ -21,9 +21,13 @@
   glslang,
   spirv-tools,
   ffts,
+  moltenvk,
+  apple-sdk_11,
+  darwinMinVersionHook,
+  llvmPackages,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "scopehal-apps";
   version = "0-unstable-2024-09-16";
 
@@ -37,30 +41,42 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
 
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    shaderc
-    spirv-tools
-    wrapGAppsHook4
-  ];
+  nativeBuildInputs =
+    [
+      cmake
+      pkg-config
+      shaderc
+      spirv-tools
+    ]
+    ++ lib.optionals stdenv.isLinux [
+      wrapGAppsHook4
+    ];
 
-  buildInputs = [
-    cairomm
-    ffts
-    glew
-    glfw
-    glslang
-    gtkmm3
-    liblxi
-    libsigcxx
-    libtirpc
-    vulkan-headers
-    vulkan-loader
-    vulkan-tools
-    yaml-cpp
-    zstd
-  ];
+  buildInputs =
+    [
+      cairomm
+      glew
+      glfw
+      glslang
+      liblxi
+      libsigcxx
+      vulkan-headers
+      vulkan-loader
+      vulkan-tools
+      yaml-cpp
+      zstd
+    ]
+    ++ lib.optionals stdenv.isLinux [
+      ffts
+      gtkmm3
+      libtirpc
+    ]
+    ++ lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ]
+    ++ lib.optionals stdenv.isDarwin [
+      apple-sdk_11
+      (darwinMinVersionHook "10.15")
+      moltenvk
+    ];
 
   # Targets InitializeSearchPaths
   postPatch = ''
@@ -68,12 +84,19 @@ stdenv.mkDerivation rec {
       --replace-fail '"/share/' '"/../share/'
   '';
 
+  cmakeFlags = lib.optionals stdenv.isDarwin [
+    "-DCMAKE_INSTALL_RPATH=${lib.strings.makeLibraryPath [ vulkan-loader ]}"
+  ];
+
   meta = {
     description = "Advanced test & measurement remote control and analysis suite";
     homepage = "https://www.ngscopeclient.org/";
     license = lib.licenses.bsd3;
     mainProgram = "ngscopeclient";
-    maintainers = with lib.maintainers; [ bgamari ];
-    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      bgamari
+      carlossless
+    ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 }
