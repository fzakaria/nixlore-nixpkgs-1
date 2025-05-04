From: "Mateus Alves" <98139059+redyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] Update pkgs/by-name/sc/scalar/package.nix
Date: Sun, 04 May 2025 23:25:18 +0000
Message-ID: <404242.patch.d310e6daac74@nixpkgs.nixlore.dev>
In-Reply-To: <404242@nixpkgs.nixlore.dev>
References: <404242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404242/commits/d310e6daac74364d273e2864e8fedd1c3e3827d5
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/sc/scalar/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scalar/package.nix b/pkgs/by-name/sc/scalar/package.nix
index 1c253db2c5af..e843e4b22103 100644
--- a/pkgs/by-name/sc/scalar/package.nix
+++ b/pkgs/by-name/sc/scalar/package.nix
@@ -32,7 +32,9 @@ stdenv.mkDerivation rec {
     runHook postUnpack
   '';
 
-  installPhase = ''
+  installPhase = ''    
+    runHook preInstall
+
     mkdir -p $out/lib/${pname} $out/bin
 
     cp -r opt/Scalar/* $out/lib/${pname}/
@@ -43,6 +45,8 @@ stdenv.mkDerivation rec {
     # Install all icons in their specific resolutions
     mkdir -p $out/share/icons/hicolor
     cp -r usr/share/icons/hicolor/* $out/share/icons/hicolor/
+
+    runHook postInstall
   '';
 
   desktopItems = [
