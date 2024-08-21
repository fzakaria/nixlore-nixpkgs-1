From: =?utf-8?q?Fausto_J=C3=A1quez?= <46538610+Faustrox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catppuccin-cursors 0.3.0 -> 0.3.1
Date: Wed, 21 Aug 2024 20:24:18 +0000
Message-ID: <336398.patch.0b3e6298c9be@nixpkgs.nixlore.dev>
In-Reply-To: <336398@nixpkgs.nixlore.dev>
References: <336398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336398/commits/0b3e6298c9becec75143c068207a4a12a92cd535
X-GitHub-Login: Faustrox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catppuccin-cursors/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/catppuccin-cursors/package.nix b/pkgs/by-name/ca/catppuccin-cursors/package.nix
index 1a46f4370bfb..604b04e50e0c 100644
--- a/pkgs/by-name/ca/catppuccin-cursors/package.nix
+++ b/pkgs/by-name/ca/catppuccin-cursors/package.nix
@@ -5,6 +5,7 @@
 , just
 , xcursorgen
 , hyprcursor
+, xcur2png
 }:
 
 let
@@ -14,7 +15,7 @@ let
   };
   variantName = { palette, color }: palette + color;
   variants = lib.mapCartesianProduct variantName dimensions;
-  version = "0.3.0";
+  version = "0.3.1";
 in
 stdenvNoCC.mkDerivation {
   pname = "catppuccin-cursors";
@@ -24,10 +25,10 @@ stdenvNoCC.mkDerivation {
     owner = "catppuccin";
     repo = "cursors";
     rev = "v${version}";
-    hash = "sha256-LJyBnXDUGBLOD4qPI7l0YC0CcqYTtgoMJc1H2yLqk9g=";
+    hash = "sha256-CuzD6O/RImFKLWzJoiUv7nlIdoXNvwwl+k5mTeVIY10=";
   };
 
-  nativeBuildInputs = [ just inkscape xcursorgen hyprcursor ];
+  nativeBuildInputs = [ just inkscape xcursorgen hyprcursor xcur2png ];
 
   outputs = variants ++ [ "out" ]; # dummy "out" output to prevent breakage
 
