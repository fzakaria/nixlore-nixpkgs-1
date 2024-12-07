From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_01/15]_glycin-loaders:_1.1.1_=E2=86=92_1.1.2?=
Date: Sat, 07 Dec 2024 14:39:25 +0000
Message-ID: <362830.patch.cda1b025ec85@nixpkgs.nixlore.dev>
In-Reply-To: <362830@nixpkgs.nixlore.dev>
References: <362830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362830/commits/cda1b025ec85d2009f1afc97c96e1d69695aa896
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/sophie-h/glycin/-/compare/1.1.1...1.1.2

* Disabled bindgen for libheif-rs.
---
 pkgs/by-name/gl/glycin-loaders/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gl/glycin-loaders/package.nix b/pkgs/by-name/gl/glycin-loaders/package.nix
index 80ea584a6389..dae6bc3fa810 100644
--- a/pkgs/by-name/gl/glycin-loaders/package.nix
+++ b/pkgs/by-name/gl/glycin-loaders/package.nix
@@ -18,16 +18,15 @@
 , ninja
 , pkg-config
 , rustc
-, rustPlatform
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "glycin-loaders";
-  version = "1.1.1";
+  version = "1.1.2";
 
   src = fetchurl {
     url = "mirror://gnome/sources/glycin/${lib.versions.majorMinor finalAttrs.version}/glycin-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Vg7kIWfB7SKCZhjmHYPkkUDbW/R6Zam6js4s1z0qSqg=";
+    hash = "sha256-Qccr4eybpV2pDIL8GFc7dC3/WCsJr8N7RWXEfpnMj/Q=";
   };
 
   patches = [
@@ -45,7 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     pkg-config
     rustc
-    rustPlatform.bindgenHook # for libheif-sys
   ];
 
   buildInputs = [
