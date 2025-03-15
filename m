From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl3: don't propagate build inputs
Date: Sat, 15 Mar 2025 08:22:49 +0000
Message-ID: <390062.patch.fb6fcd4e85d7@nixpkgs.nixlore.dev>
In-Reply-To: <390062@nixpkgs.nixlore.dev>
References: <390062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390062/commits/fb6fcd4e85d79f916eabaa0841cbdcb8e5619970
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl2-compat/package.nix |  7 +++++++
 pkgs/by-name/sd/sdl3/package.nix        | 17 +++++------------
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/sd/sdl2-compat/package.nix b/pkgs/by-name/sd/sdl2-compat/package.nix
index 6d4507dc41ae..0aabebd3a9cf 100644
--- a/pkgs/by-name/sd/sdl2-compat/package.nix
+++ b/pkgs/by-name/sd/sdl2-compat/package.nix
@@ -14,6 +14,8 @@
   sdl3,
   stdenv,
   testers,
+  libX11,
+  libGL,
   testSupport ? true,
 }:
 
@@ -35,6 +37,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     sdl3
+    libX11
+  ];
+
+  checkInputs = [
+    libGL
   ];
 
   outputs = [
diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index fea18b66aed7..fcb105e9947e 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -137,12 +137,8 @@ stdenv.mkDerivation (finalAttrs: {
       xorg.libXfixes
       xorg.libXi
       xorg.libXrandr
-    ];
-
-  propagatedBuildInputs = finalAttrs.dlopenPropagatedBuildInputs;
-
-  dlopenPropagatedBuildInputs =
-    [
+    ]
+    ++ [
       vulkan-headers
       vulkan-loader
     ]
@@ -176,12 +172,9 @@ stdenv.mkDerivation (finalAttrs: {
   env = {
     # Many dependencies are not directly linked to, but dlopen()'d at runtime. Adding them to the RPATH
     # helps them be found
-    NIX_LDFLAGS =
-      lib.optionalString
-        (stdenv.hostPlatform.hasSharedLibraries && stdenv.hostPlatform.extensions.sharedLibrary == ".so")
-        "-rpath ${
-          lib.makeLibraryPath (finalAttrs.dlopenBuildInputs ++ finalAttrs.dlopenPropagatedBuildInputs)
-        }";
+    NIX_LDFLAGS = lib.optionalString (
+      stdenv.hostPlatform.hasSharedLibraries && stdenv.hostPlatform.extensions.sharedLibrary == ".so"
+    ) "-rpath ${lib.makeLibraryPath (finalAttrs.dlopenBuildInputs)}";
   };
 
   passthru = {
