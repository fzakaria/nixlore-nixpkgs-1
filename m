From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] godot_4: add version test
Date: Tue, 12 Nov 2024 01:54:28 +0000
Message-ID: <355322.patch.5393569fe72a@nixpkgs.nixlore.dev>
In-Reply-To: <355322@nixpkgs.nixlore.dev>
References: <355322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355322/commits/5393569fe72a6ac67355e38c0afc5b4cd2f944d8
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/godot_4/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/godot_4/package.nix b/pkgs/by-name/go/godot_4/package.nix
index d48b0b0a6d09..a01943badade 100644
--- a/pkgs/by-name/go/godot_4/package.nix
+++ b/pkgs/by-name/go/godot_4/package.nix
@@ -26,6 +26,7 @@
   scons,
   speechd-minimal,
   stdenv,
+  testers,
   udev,
   vulkan-loader,
   wayland,
@@ -58,7 +59,7 @@ let
 
   arch = stdenv.hostPlatform.linuxArch;
 
-  attrs = rec {
+  attrs = finalAttrs: rec {
     pname = "godot4${suffix}";
     version = "4.3-stable";
     commitHash = "77dcf97d82cbfe4e4615475fa52ca03da645dbd8";
@@ -223,6 +224,13 @@ let
         runHook postInstall
       '';
 
+    passthru.tests = {
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+        version = lib.replaceStrings [ "-" ] [ "." ] version;
+      };
+    };
+
     meta = {
       changelog = "https://github.com/godotengine/godot/releases/tag/${version}";
       description = "Free and Open Source 2D and 3D game engine";
@@ -242,7 +250,6 @@ let
 
 in
 stdenv.mkDerivation (
-  finalAttrs:
   if withMono then
     dotnetCorePackages.addNuGetDeps {
       nugetDeps = ./deps.nix;
@@ -252,7 +259,7 @@ stdenv.mkDerivation (
           old.buildInputs
           ++ lib.concatLists (lib.attrValues (lib.getAttrs runtimeIds dotnet-sdk_8.targetPackages));
       };
-    } attrs finalAttrs
+    } attrs
   else
     attrs
 )
