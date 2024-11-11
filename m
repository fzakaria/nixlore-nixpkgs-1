From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] stardust-xr-server: Add tests
Date: Mon, 11 Nov 2024 19:39:54 +0000
Message-ID: <355256.patch.c21b0d3fbab9@nixpkgs.nixlore.dev>
In-Reply-To: <355256@nixpkgs.nixlore.dev>
References: <355256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355256/commits/c21b0d3fbab9a2b94f754b7c87f1a48e33808e5d
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stardust-xr-server/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stardust-xr-server/package.nix b/pkgs/by-name/st/stardust-xr-server/package.nix
index f9567d8c54d7..35ebdb94830b 100644
--- a/pkgs/by-name/st/stardust-xr-server/package.nix
+++ b/pkgs/by-name/st/stardust-xr-server/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  stardust-xr-server,
   nix-update-script,
   rustPlatform,
   cmake,
@@ -12,6 +13,8 @@
   openxr-loader,
   pkg-config,
   xorg,
+  testers,
+  nixosTests,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -55,7 +58,16 @@ rustPlatform.buildRustPackage rec {
     install -D ${cpm-cmake}/share/cpm/CPM.cmake $(echo $cargoDepsCopy/stereokit-sys-*/StereoKit)/build/cpm/CPM_0.32.2.cmake
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      inherit (nixosTests) stardust-xr-server;
+      versionTest = testers.testVersion {
+        inherit version;
+        package = stardust-xr-server;
+      };
+    };
+  };
 
   meta = {
     description = "Wayland compositor and display server for 3D applications";
