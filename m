From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gns3-gui: 2.2.49 -> 2.2.50
Date: Wed, 23 Oct 2024 19:58:09 +0000
Message-ID: <350775.patch.b7e40a18deb7@nixpkgs.nixlore.dev>
In-Reply-To: <350775@nixpkgs.nixlore.dev>
References: <350775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350775/commits/b7e40a18deb7899ed7f7df30d3bd8cf65af96f7d
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/GNS3/gns3-gui/compare/v2.2.49...v2.2.50
---
 pkgs/applications/networking/gns3/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/gns3/default.nix b/pkgs/applications/networking/gns3/default.nix
index c34309258fc9..238b629d4236 100644
--- a/pkgs/applications/networking/gns3/default.nix
+++ b/pkgs/applications/networking/gns3/default.nix
@@ -1,12 +1,10 @@
 { callPackage
 , libsForQt5
-, python311Packages
 }:
 
 let
   mkGui = args: callPackage (import ./gui.nix (args)) {
     inherit (libsForQt5) wrapQtAppsHook;
-    python3Packages = python311Packages;
   };
 
   mkServer = args: callPackage (import ./server.nix (args)) { };
@@ -14,14 +12,14 @@ in
 {
   guiStable = mkGui {
     channel = "stable";
-    version = "2.2.49";
-    hash = "sha256-hvLJ4VilcgtpxHeboeSUuGAco9LEnUB8J6vy/ZPajbU=";
+    version = "2.2.50";
+    hash = "sha256-A6aLp/fN/0u5VIOX6d0QrZ2zWuNPvhI1xfw7cKU9jRA=";
   };
 
   guiPreview = mkGui {
     channel = "stable";
-    version = "2.2.49";
-    hash = "sha256-hvLJ4VilcgtpxHeboeSUuGAco9LEnUB8J6vy/ZPajbU=";
+    version = "2.2.50";
+    hash = "sha256-A6aLp/fN/0u5VIOX6d0QrZ2zWuNPvhI1xfw7cKU9jRA=";
   };
 
   serverStable = mkServer {
