From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dissent: 0.0.27 -> 0.0.30
Date: Tue, 10 Sep 2024 12:23:50 +0000
Message-ID: <340996.patch.1e557511c606@nixpkgs.nixlore.dev>
In-Reply-To: <340996@nixpkgs.nixlore.dev>
References: <340996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340996/commits/1e557511c606a619fe0e576bfed8ed2bb4be9741
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dissent/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/dissent/package.nix b/pkgs/by-name/di/dissent/package.nix
index ecc1b68c50d4..1014b1f1fc33 100644
--- a/pkgs/by-name/di/dissent/package.nix
+++ b/pkgs/by-name/di/dissent/package.nix
@@ -7,18 +7,20 @@
 , libcanberra-gtk3
 , pkg-config
 , sound-theme-freedesktop
+, libspelling
+, gtksourceview5
 , wrapGAppsHook4
 }:
 
 buildGoModule rec {
   pname = "dissent";
-  version = "0.0.27";
+  version = "0.0.30";
 
   src = fetchFromGitHub {
     owner = "diamondburned";
     repo = "dissent";
     rev = "v${version}";
-    hash = "sha256-aksQgkeisNvfp++Gobg4ITA1au2GzTgKmFtVCrLkfac=";
+    hash = "sha256-wBDN9eUPOr9skTTgA0ea50Byta3qVr1loRrfMWhnxP8=";
   };
 
   nativeBuildInputs = [
@@ -37,6 +39,8 @@ buildGoModule rec {
     libadwaita
     libcanberra-gtk3
     sound-theme-freedesktop
+    libspelling
+    gtksourceview5
   ];
 
   postInstall = ''
@@ -47,7 +51,7 @@ buildGoModule rec {
     install -D -m 444 -t $out/share/dbus-1/services nix/so.libdb.dissent.service
   '';
 
-  vendorHash = "sha256-8LY7XEMe91rGOGLr6TJhoEnl2cWArcQ5VXMV9NpZaL8=";
+  vendorHash = "sha256-TXqdO+DjnDD/+zwm3gK3+sxMTEVSHuceKz4ZJVH5Y34=";
 
   meta = with lib; {
     description = "A third-party Discord client designed for a smooth, native experience (formerly gtkcord4)";
