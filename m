From: "Ludovico Piero" <lewdovico@gnuweeb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wleave: 0.4.1 -> 0.5.1
Date: Sun, 09 Feb 2025 17:03:39 +0000
Message-ID: <380673.patch.105b640ae114@nixpkgs.nixlore.dev>
In-Reply-To: <380673@nixpkgs.nixlore.dev>
References: <380673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380673/commits/105b640ae11406c5b6b01552d531e9c64ec8867e
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full Changelog: https://github.com/AMNatty/wleave/compare/0.4.1...0.5.1

Signed-off-by: Ludovico Piero <lewdovico@gnuweeb.org>
---
 pkgs/by-name/wl/wleave/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/wl/wleave/package.nix b/pkgs/by-name/wl/wleave/package.nix
index d83e8b399757..9ba22db2ae39 100644
--- a/pkgs/by-name/wl/wleave/package.nix
+++ b/pkgs/by-name/wl/wleave/package.nix
@@ -5,25 +5,25 @@
   at-spi2-atk,
   pkg-config,
   glib,
-  gtk3,
-  gtk-layer-shell,
+  gtk4,
+  gtk4-layer-shell,
   installShellFiles,
   scdoc,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "wleave";
-  version = "0.4.1";
+  version = "0.5.1";
 
   src = fetchFromGitHub {
     owner = "AMNatty";
     repo = "wleave";
     rev = version;
-    hash = "sha256-PkEj0RlSxhxG9qOJkuMTVj6r0lxsm7V8b1AIaCVaXCQ=";
+    hash = "sha256-xl0JOepQDvYdeTv0LFYzp8QdufKXkayJcHklLBjupeA=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-HDlL/tRc60kLW2qoa/TYKe11RbpX0CCmkPiKa7BRK80=";
+  cargoHash = "sha256-csnArsVk/Ifhi3aO3bSG0mkSA81KACxR/xC1L8JJfmc=";
 
   nativeBuildInputs = [
     pkg-config
@@ -33,8 +33,8 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     at-spi2-atk
-    gtk3
-    gtk-layer-shell
+    gtk4
+    gtk4-layer-shell
     glib
   ];
 
@@ -63,7 +63,7 @@ rustPlatform.buildRustPackage rec {
   '';
 
   meta = with lib; {
-    description = "Wayland-native logout script written in GTK3";
+    description = "Wayland-native logout script written in GTK4";
     homepage = "https://github.com/AMNatty/wleave";
     license = licenses.mit;
     mainProgram = "wleave";
