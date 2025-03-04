From: "arminius-smh" <armin@sprejz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swayosd: 0.1.0 -> 0.2.0
Date: Tue, 04 Mar 2025 17:28:54 +0000
Message-ID: <387052.patch.ec0d31d375f8@nixpkgs.nixlore.dev>
In-Reply-To: <387052@nixpkgs.nixlore.dev>
References: <387052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387052/commits/ec0d31d375f8f782561ac0483782d40385bceb5e
X-GitHub-Login: arminius-smh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swayosd/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sw/swayosd/package.nix b/pkgs/by-name/sw/swayosd/package.nix
index d4ed483bc8ed..e4c63e331eea 100644
--- a/pkgs/by-name/sw/swayosd/package.nix
+++ b/pkgs/by-name/sw/swayosd/package.nix
@@ -3,11 +3,12 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
-  wrapGAppsHook3,
+  wrapGAppsHook4,
   brightnessctl,
   cargo,
   coreutils,
-  gtk-layer-shell,
+  dbus,
+  gtk4-layer-shell,
   libevdev,
   libinput,
   libpulseaudio,
@@ -20,22 +21,22 @@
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
@@ -45,10 +46,11 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    gtk-layer-shell
+    gtk4-layer-shell
     libevdev
     libinput
     libpulseaudio
+    dbus
     udev
     sassc
   ];
