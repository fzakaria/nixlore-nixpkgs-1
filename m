From: "volesen" <vincolesen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.moltenvk: Add `enableStatic` option
Date: Thu, 08 Aug 2024 16:39:28 +0000
Message-ID: <333259.patch.73868e0808a2@nixpkgs.nixlore.dev>
In-Reply-To: <333259@nixpkgs.nixlore.dev>
References: <333259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333259/commits/73868e0808a2e6799069b12924479c8b2816eaf9
X-GitHub-Login: volesen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/moltenvk/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/darwin/moltenvk/default.nix b/pkgs/os-specific/darwin/moltenvk/default.nix
index 5e5747b1b4fb..65e8d93f41aa 100644
--- a/pkgs/os-specific/darwin/moltenvk/default.nix
+++ b/pkgs/os-specific/darwin/moltenvk/default.nix
@@ -16,6 +16,7 @@
   Foundation,
   Metal,
   QuartzCore,
+  enableStatic ? stdenv.hostPlatform.isStatic,
   # MoltenVK supports using private APIs to implement some Vulkan functionality.
   # Applications that use private APIs can’t be distributed on the App Store,
   # but that’s not really a concern for nixpkgs, so use them by default.
@@ -23,9 +24,6 @@
   enablePrivateAPIUsage ? true,
 }:
 
-let
-  inherit (stdenv.hostPlatform) isStatic;
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "MoltenVK";
   version = "1.2.9";
@@ -142,7 +140,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postBuild =
-    if isStatic then
+    if enableStatic then
       ''
         mkdir -p Package/Release/MoltenVK/static
         cp Products/Release/libMoltenVK.a Package/Release/MoltenVK/static
@@ -174,8 +172,8 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    libraryExtension=${if isStatic then ".a" else ".dylib"}
-    packagePath=${if isStatic then "static" else "dynamic/dylib"}
+    libraryExtension=${if enableStatic then ".a" else ".dylib"}
+    packagePath=${if enableStatic then "static" else "dynamic/dylib"}
 
     mkdir -p "$out/lib" "$out/share/vulkan/icd.d" "$bin/bin" "$dev"
 
