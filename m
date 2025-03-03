From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyprgraphics: 0.1.1 -> 0.1.2
Date: Mon, 03 Mar 2025 08:09:33 +0000
Message-ID: <386634.patch.2039a81611b7@nixpkgs.nixlore.dev>
In-Reply-To: <386634@nixpkgs.nixlore.dev>
References: <386634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386634/commits/2039a81611b70327d16ee1ba06eccd3cd3e6287b
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add passthru update script
---
 pkgs/by-name/hy/hyprgraphics/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/hy/hyprgraphics/package.nix b/pkgs/by-name/hy/hyprgraphics/package.nix
index 7ae214efc537..8e1316362822 100644
--- a/pkgs/by-name/hy/hyprgraphics/package.nix
+++ b/pkgs/by-name/hy/hyprgraphics/package.nix
@@ -1,7 +1,8 @@
 {
   lib,
-  gcc14Stdenv,
+  stdenv,
   fetchFromGitHub,
+  nix-update-script,
   cmake,
   pkg-config,
   cairo,
@@ -14,15 +15,15 @@
   pixman,
 }:
 
-gcc14Stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "hyprgraphics";
-  version = "0.1.1";
+  version = "0.1.2";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprgraphics";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FFLJzFTyNhS7tBEEECx0B8Ye/bpmxhFVEKlECgMLc6c=";
+    hash = "sha256-U62Fo0w+aIXBAsSSYsfDsoe3YmoxWMArJ7pN2HNOAqo=";
   };
 
   nativeBuildInputs = [
@@ -48,6 +49,10 @@ gcc14Stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  passthru = {
+    updateScript = nix-update-script {};
+  };
+
   meta = {
     homepage = "https://github.com/hyprwm/hyprgraphics";
     description = "Cpp graphics library for Hypr* ecosystem";
