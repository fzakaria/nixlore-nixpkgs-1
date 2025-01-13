From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/4]_libosmium:_2.20.0_=E2=86=92_2.21.0?=
Date: Mon, 13 Jan 2025 14:10:53 +0000
Message-ID: <373459.patch.7fed512fbc6f@nixpkgs.nixlore.dev>
In-Reply-To: <373459@nixpkgs.nixlore.dev>
References: <373459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373459/commits/7fed512fbc6fb9f080a73505d7968c959d11682a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libosmium/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/li/libosmium/package.nix b/pkgs/by-name/li/libosmium/package.nix
index 77a269650c59..026e0f6ae545 100644
--- a/pkgs/by-name/li/libosmium/package.nix
+++ b/pkgs/by-name/li/libosmium/package.nix
@@ -11,15 +11,15 @@
   lz4,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libosmium";
-  version = "2.20.0";
+  version = "2.21.0";
 
   src = fetchFromGitHub {
     owner = "osmcode";
     repo = "libosmium";
-    rev = "v${version}";
-    sha256 = "sha256-QM6Nj2cmrhUysR2enFKhTWXdBXNqM21/Yqdn/zXEfYE=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IGZQBziXKYVG+uKLjHr6LsIF5H8klq6LGF5j1KrfHZU=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -33,18 +33,18 @@ stdenv.mkDerivation rec {
     lz4
   ];
 
-  cmakeFlags = [ "-DINSTALL_GDALCPP:BOOL=ON" ];
+  cmakeFlags = [ (lib.cmakeBool "INSTALL_GDALCPP" true) ];
 
   doCheck = true;
 
-  meta = with lib; {
+  meta = {
     description = "Fast and flexible C++ library for working with OpenStreetMap data";
     homepage = "https://osmcode.org/libosmium/";
-    license = licenses.boost;
+    license = lib.licenses.boost;
     changelog = [
-      "https://github.com/osmcode/libosmium/releases/tag/v${version}"
-      "https://github.com/osmcode/libosmium/blob/v${version}/CHANGELOG.md"
+      "https://github.com/osmcode/libosmium/releases/tag/v${finalAttrs.version}"
+      "https://github.com/osmcode/libosmium/blob/v${finalAttrs.version}/CHANGELOG.md"
     ];
-    maintainers = with maintainers; teams.geospatial.members ++ [ das-g ];
+    maintainers = lib.teams.geospatial.members ++ (with lib.maintainers; [ das-g ]);
   };
-}
+})
