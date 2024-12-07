From: "Jo-Blade" <bladeur13@free.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] authenticator: 4.4.0 -> 4.5.0
Date: Sat, 07 Dec 2024 23:55:12 +0000
Message-ID: <362980.patch.a94932dd4a33@nixpkgs.nixlore.dev>
In-Reply-To: <362980@nixpkgs.nixlore.dev>
References: <362980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362980/commits/a94932dd4a33de1138fba6cad311040628d42715
X-GitHub-Login: Jo-Blade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/authenticator/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/authenticator/package.nix b/pkgs/by-name/au/authenticator/package.nix
index 57e8b7620731..8a4779d649a0 100644
--- a/pkgs/by-name/au/authenticator/package.nix
+++ b/pkgs/by-name/au/authenticator/package.nix
@@ -20,26 +20,36 @@
 , sqlite
 , wayland
 , zbar
+, glycin-loaders
 }:
 
 stdenv.mkDerivation rec {
   pname = "authenticator";
-  version = "4.4.0";
+  version = "4.5.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "Authenticator";
     rev = version;
-    hash = "sha256-LNYhUDV5nM46qx29xXE6aCEdBo7VnwT61YgAW0ZXW30=";
+    hash = "sha256-g4+ntBuAEH9sj61CiS5t95nMfCgaWJTgiwRXtwrUTs0=";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit src;
     name = "${pname}-${version}";
-    hash = "sha256-ntkKH4P3Ui2NZSVy87hGAsRA1GDRwoK9UnA/nFjyLnA=";
+    hash = "sha256-XNAC1eA+11gAvMRu95huRM+YHdsrg5Sqpzb6F3Rgu5U=";
   };
 
+  preFixup = ''
+    gappsWrapperArgs+=(
+      # vp8enc preset
+      --prefix GST_PRESET_PATH : "${gst_all_1.gst-plugins-good}/share/gstreamer-1.0/presets"
+      # See https://gitlab.gnome.org/sophie-h/glycin/-/blob/0.1.beta.2/glycin/src/config.rs#L44
+      --prefix XDG_DATA_DIRS : "${glycin-loaders}/share"
+    )
+  '';
+
   nativeBuildInputs = [
     appstream-glib
     desktop-file-utils
@@ -59,6 +69,8 @@ stdenv.mkDerivation rec {
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
     (gst_all_1.gst-plugins-bad.override { enableZbar = true; })
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-rs
     gtk4
     libadwaita
     openssl
