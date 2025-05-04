From: "redyf" <mateusalvespereira7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] chore: switch from rec to finalAttrs
Date: Sun, 04 May 2025 23:25:27 +0000
Message-ID: <404242.patch.2043e9516d1a@nixpkgs.nixlore.dev>
In-Reply-To: <404242@nixpkgs.nixlore.dev>
References: <404242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404242/commits/2043e9516d1a9d47ace0fe43c621360bb826c7c7
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scalar/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sc/scalar/package.nix b/pkgs/by-name/sc/scalar/package.nix
index f1aaf25f1d48..7e62391f3161 100644
--- a/pkgs/by-name/sc/scalar/package.nix
+++ b/pkgs/by-name/sc/scalar/package.nix
@@ -9,13 +9,13 @@
   dpkg,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "scalar";
   version = "0.1.188";
 
   src = fetchurl {
     url = "https://download.scalar.com/linux/deb/x64";
-    name = "scalar-app-${version}amd64.deb";
+    name = "scalar-app-${finalAttrs.version}amd64.deb";
     hash = "sha256-ZziTuqCuJcgRBLeF8ipXhI1vUmzfckvaEtA5BiYuCnA=";
   };
 
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
 
     cp -r opt/Scalar/* $out/opt/scalar/
 
-    makeWrapper ${electron}/bin/electron $out/bin/scalar \
+    makeWrapper ${lib.getExe electron} $out/bin/scalar \
       --add-flags "$out/opt/scalar/resources/app.asar --no-startup-window"  # Prevent startup window
 
     # Install all icons in their specific resolutions
@@ -65,4 +65,4 @@ stdenv.mkDerivation rec {
     mainProgram = "scalar";
     maintainers = with lib.maintainers; [ redyf ];
   };
-}
+})
