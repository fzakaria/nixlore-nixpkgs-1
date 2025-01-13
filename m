From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] alacritty: 0.14.0 -> 0.15.0
Date: Mon, 13 Jan 2025 23:14:47 +0000
Message-ID: <373582.patch.232bc55fb108@nixpkgs.nixlore.dev>
In-Reply-To: <373582@nixpkgs.nixlore.dev>
References: <373582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373582/commits/232bc55fb108c06b4e1fd1250af775a09e5de066
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/alacritty/alacritty/releases/tag/v0.15.0

Update pkgs/by-name/al/alacritty/package.nix

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/al/alacritty/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/al/alacritty/package.nix b/pkgs/by-name/al/alacritty/package.nix
index 67f349bf7ef3..29e2cfd084c6 100644
--- a/pkgs/by-name/al/alacritty/package.nix
+++ b/pkgs/by-name/al/alacritty/package.nix
@@ -22,6 +22,7 @@
   wayland,
   xdg-utils,
 
+  nix-update-script,
 }:
 let
   rpathLibs =
@@ -43,16 +44,16 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "alacritty";
-  version = "0.14.0";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "alacritty";
-    repo = pname;
+    repo = "alacritty";
     tag = "v${version}";
-    hash = "sha256-ZhkuuxTx2y8vOfxfpDpJAyNyDdRWab0pqyDdbOCQ2XE=";
+    hash = "sha256-CAxf0ltvYXYTdjQmLQnRwRRJUBgABbHSB8DxfAbgBdo=";
   };
 
-  cargoHash = "sha256-T+/G2z7H/egJ/IlP3KA31jydg1CmFdLW8bLYSf/yWck=";
+  cargoHash = "sha256-pVwPo9O3ortTtVzZn1p1grFGLBA2gVTOatdNFqNQ5zc=";
 
   nativeBuildInputs = [
     cmake
@@ -121,7 +122,10 @@ rustPlatform.buildRustPackage rec {
 
   dontPatchELF = true;
 
-  passthru.tests.test = nixosTests.terminal-emulators.alacritty;
+  passthru = {
+    tests.test = nixosTests.terminal-emulators.alacritty;
+    updateScript = nix-update-script { };
+  };
 
   meta = with lib; {
     description = "Cross-platform, GPU-accelerated terminal emulator";
