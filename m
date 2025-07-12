From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/22] dwm-status: replace `rec` with `finalAttrs`
Date: Sat, 12 Jul 2025 16:26:48 +0000
Message-ID: <424634.patch.9b2228216a35@nixpkgs.nixlore.dev>
In-Reply-To: <424634@nixpkgs.nixlore.dev>
References: <424634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424634/commits/9b2228216a35d42922e5daf14e84fe1dd6845072
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwm-status/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/dw/dwm-status/package.nix b/pkgs/by-name/dw/dwm-status/package.nix
index 0da73c866772..55bc5836a37e 100644
--- a/pkgs/by-name/dw/dwm-status/package.nix
+++ b/pkgs/by-name/dw/dwm-status/package.nix
@@ -7,7 +7,7 @@
   libnotify,
   makeWrapper,
   pkg-config,
-  xorg,
+  libX11,
   enableAlsaUtils ? true,
   alsa-utils,
   coreutils,
@@ -31,14 +31,14 @@ let
     ];
 in
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dwm-status";
   version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "Gerschtli";
-    repo = pname;
-    tag = version;
+    repo = "dwm-status";
+    tag = finalAttrs.version;
     hash = "sha256-982JFYZroskKppAOZjBWOFt624FfRjhXpYN57s/cM50=";
   };
 
@@ -50,7 +50,7 @@ rustPlatform.buildRustPackage rec {
     dbus
     gdk-pixbuf
     libnotify
-    xorg.libX11
+    libX11
   ];
 
   useFetchCargoVendor = true;
@@ -65,7 +65,7 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "Highly performant and configurable DWM status service";
     homepage = "https://github.com/Gerschtli/dwm-status";
-    changelog = "https://github.com/Gerschtli/dwm-status/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/Gerschtli/dwm-status/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       gepbird
@@ -74,4 +74,4 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "dwm-status";
     platforms = lib.platforms.linux;
   };
-}
+})
