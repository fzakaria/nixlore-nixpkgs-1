From: "Daryl Ronningen" <relms@relms.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swayosd: 0.1.0 -> 0.2.0
Date: Thu, 06 Mar 2025 23:53:34 +0000
Message-ID: <387761.patch.82066221487e@nixpkgs.nixlore.dev>
In-Reply-To: <387761@nixpkgs.nixlore.dev>
References: <387761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387761/commits/82066221487e82df64619c80490d16313d76a185
X-GitHub-Login: Relms12345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ErikReider/SwayOSD/compare/v0.1.0...v0.2.0
---
 pkgs/by-name/sw/swayosd/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sw/swayosd/package.nix b/pkgs/by-name/sw/swayosd/package.nix
index d4ed483bc8ed..14c16ee06715 100644
--- a/pkgs/by-name/sw/swayosd/package.nix
+++ b/pkgs/by-name/sw/swayosd/package.nix
@@ -3,11 +3,11 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
-  wrapGAppsHook3,
+  wrapGAppsHook4,
   brightnessctl,
   cargo,
   coreutils,
-  gtk-layer-shell,
+  gtk4-layer-shell,
   libevdev,
   libinput,
   libpulseaudio,
@@ -17,25 +17,26 @@
   sassc,
   stdenv,
   udev,
+  dbus,
 }:
 stdenv.mkDerivation rec {
   pname = "swayosd";
-  version = "0.1.0";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "ErikReider";
     repo = "SwayOSD";
     rev = "v${version}";
-    hash = "sha256-GyvRWEzTxQxTAk+xCLFsHdd1SttBliOgJ6eZqAxQMME=";
+    hash = "sha256-V3V18BoBRJU8mtvwWXvdYPbKBDIHdu5LzVSkDkGJjFU=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-oeLhJwlOITp8YHJdZQY7oo8Z31WUT4Y70dHd3tDDsk8=";
+    hash = "sha256-b5Ei6k9p/KiyiSSl5zxDXrTgGAq24O5ll0BvyJ/41F8=";
   };
 
   nativeBuildInputs = [
-    wrapGAppsHook3
+    wrapGAppsHook4
     pkg-config
     meson
     rustc
@@ -45,12 +46,13 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    gtk-layer-shell
+    gtk4-layer-shell
     libevdev
     libinput
     libpulseaudio
     udev
     sassc
+    dbus
   ];
 
   patches = [
