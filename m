From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] openclonk: unstable-2023-10-30 -> 9.0-unstable-2025-01-11
Date: Sat, 03 May 2025 10:40:45 +0000
Message-ID: <403871.patch.04e1cd780ead@nixpkgs.nixlore.dev>
In-Reply-To: <403871@nixpkgs.nixlore.dev>
References: <403871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403871/commits/04e1cd780ead351327def20f3a760375461c5ffa
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the game at run-time.
---
 pkgs/by-name/op/openclonk/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/op/openclonk/package.nix b/pkgs/by-name/op/openclonk/package.nix
index 3da07ca1be7f..92d9ada39a5b 100644
--- a/pkgs/by-name/op/openclonk/package.nix
+++ b/pkgs/by-name/op/openclonk/package.nix
@@ -42,14 +42,14 @@ let
   };
 in
 stdenv.mkDerivation {
-  version = "unstable-2023-10-30";
+  version = "9.0-unstable-2025-01-11";
   pname = "openclonk";
 
   src = fetchFromGitHub {
     owner = "openclonk";
     repo = "openclonk";
-    rev = "5275334a11ef7c23ce809f35d6b443abd91b415f";
-    sha256 = "14x5b2rh739156l4072rbsnv9n862jz1zafi6ng158ja5fwl16l2";
+    rev = "db975b4a887883f4413d1ce3181f303d83ee0ab5";
+    hash = "sha256-Vt7umsfe2TVZAeKJOXCi2ZCbSv6wAotuMflS7ii7Y/E=";
   };
 
   patches = [
@@ -62,9 +62,14 @@ stdenv.mkDerivation {
     })
   ];
 
-  postInstall = lib.optionalString enableSoundtrack ''
-    ln -sv ${soundtrack_src} $out/share/games/openclonk/Music.ocg
-  '';
+  postInstall =
+    ''
+      mv $out/games/openclonk $out/bin
+      rm -r $out/games
+    ''
+    + lib.optionalString enableSoundtrack ''
+      ln -sv ${soundtrack_src} $out/share/games/openclonk/Music.ocg
+    '';
 
   nativeBuildInputs = [
     cmake
