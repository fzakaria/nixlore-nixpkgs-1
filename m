From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rpi-imager: 1.7.5 -> 1.8.1
Date: Fri, 20 Oct 2023 11:46:29 +0000
Message-ID: <262280.patch.e2e4463a976d@nixpkgs.nixlore.dev>
In-Reply-To: <262280@nixpkgs.nixlore.dev>
References: <262280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262280/commits/e2e4463a976d8e8c96a20b504322cf06673f4ba7
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/raspberrypi/rpi-imager/releases/tag/v1.8.1
https://github.com/raspberrypi/rpi-imager/compare/v1.7.5...v1.8.1
---
 pkgs/tools/misc/rpi-imager/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/rpi-imager/default.nix b/pkgs/tools/misc/rpi-imager/default.nix
index 61ca001563f5..f34161567ee6 100644
--- a/pkgs/tools/misc/rpi-imager/default.nix
+++ b/pkgs/tools/misc/rpi-imager/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , wrapQtAppsHook
 , cmake
+, pkg-config
 , util-linux
 , curl
 , libarchive
@@ -12,23 +13,25 @@
 , qttools
 , qtquickcontrols2
 , qtgraphicaleffects
+, xz
 , nix-update-script
 , enableTelemetry ? false
 }:
 
 stdenv.mkDerivation rec {
   pname = "rpi-imager";
-  version = "1.7.5";
+  version = "1.8.1";
 
   src = fetchFromGitHub {
     owner = "raspberrypi";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-yB+H1zWL40KzxOrBuvg7nBC3zmWilsOgOW7ndiDWuDA=";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-drHiZ0eYYvJg6/v3oEozGAbBKm1KLpec+kYZWwpT9yM=";
   };
 
   nativeBuildInputs = [
     cmake
+    pkg-config
     util-linux
     wrapQtAppsHook
   ];
@@ -48,6 +51,7 @@ stdenv.mkDerivation rec {
     qttools
     qtquickcontrols2
     qtgraphicaleffects
+    xz
   ];
 
   sourceRoot = "${src.name}/src";
