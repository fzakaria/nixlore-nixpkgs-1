From: "Tom Boettcher" <tboett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] coolercontrold: Add graphics drivers
Date: Sat, 31 May 2025 16:58:53 +0000
Message-ID: <412720.patch.d2c2cfb3c33f@nixpkgs.nixlore.dev>
In-Reply-To: <412720@nixpkgs.nixlore.dev>
References: <412720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412720/commits/d2c2cfb3c33fdea278331f5b1bdaf0498c7c9490
X-GitHub-Login: tboettch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This eliminates the need for NVIDIA CLI tools for controlling fans
(this feature: https://gitlab.com/coolercontrol/coolercontrol/-/issues/288)
---
 pkgs/applications/system/coolercontrol/coolercontrold.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/system/coolercontrol/coolercontrold.nix b/pkgs/applications/system/coolercontrol/coolercontrold.nix
index d1e5e43fc8c1..3f076af5efb8 100644
--- a/pkgs/applications/system/coolercontrol/coolercontrold.nix
+++ b/pkgs/applications/system/coolercontrol/coolercontrold.nix
@@ -4,6 +4,7 @@
   libdrm,
   coolercontrol,
   runtimeShell,
+  addDriverRunpath,
 }:
 
 {
@@ -21,6 +22,7 @@ rustPlatform.buildRustPackage {
   cargoHash = "sha256-ZyYyQcaYd3VZ7FL0Hki33JO3LscPfBT5gl+nw2cXvUs=";
 
   buildInputs = [ libdrm ];
+  nativeBuildInputs = [ addDriverRunpath ];
 
   postPatch = ''
     # copy the frontend static resources to a directory for embedding
@@ -38,6 +40,10 @@ rustPlatform.buildRustPackage {
       --replace-fail '/usr/bin' "$out/bin"
   '';
 
+  postFixup = ''
+    addDriverRunpath "$out/bin/$pname"
+  '';
+
   passthru.tests.version = testers.testVersion {
     package = coolercontrol.coolercontrold;
     # coolercontrold prints its version with "v" prefix
