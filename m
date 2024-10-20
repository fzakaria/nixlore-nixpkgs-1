From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] catppuccin-cursors: 0.4.0 -> 1.0.0
Date: Sun, 20 Oct 2024 20:39:53 +0000
Message-ID: <350093.patch.6403bcb2abea@nixpkgs.nixlore.dev>
In-Reply-To: <350093@nixpkgs.nixlore.dev>
References: <350093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350093/commits/6403bcb2abeaf76f4bb88423d19baf0f7fa79996
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catppuccin-cursors/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/catppuccin-cursors/package.nix b/pkgs/by-name/ca/catppuccin-cursors/package.nix
index 95531507df76..7c4278822e73 100644
--- a/pkgs/by-name/ca/catppuccin-cursors/package.nix
+++ b/pkgs/by-name/ca/catppuccin-cursors/package.nix
@@ -6,8 +6,10 @@
 , xcursorgen
 , hyprcursor
 , xcur2png
+, catppuccin-whiskers
+, python3
+, python3Packages
 }:
-
 let
   dimensions = {
     palette = [ "frappe" "latte" "macchiato" "mocha" ];
@@ -15,7 +17,7 @@ let
   };
   variantName = { palette, color }: palette + color;
   variants = lib.mapCartesianProduct variantName dimensions;
-  version = "0.4.0";
+  version = "1.0.0";
 in
 stdenvNoCC.mkDerivation {
   pname = "catppuccin-cursors";
@@ -25,10 +27,10 @@ stdenvNoCC.mkDerivation {
     owner = "catppuccin";
     repo = "cursors";
     rev = "v${version}";
-    hash = "sha256-VxLwZkZdV1xH4jeqtszqSnhNrgF3uamEXBLPKIc4lXE=";
+    hash = "sha256-LZ2k8i4w68VW4YFmC659iMQsQyduHJOfyL8cLlXhUHo=";
   };
 
-  nativeBuildInputs = [ just inkscape xcursorgen hyprcursor xcur2png ];
+  nativeBuildInputs = [ just inkscape xcursorgen hyprcursor xcur2png catppuccin-whiskers python3 python3Packages.pyside6 ];
 
   outputs = variants ++ [ "out" ]; # dummy "out" output to prevent breakage
 
