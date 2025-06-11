From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-decoder: remove unneeded dependencies
Date: Wed, 11 Jun 2025 10:01:01 +0000
Message-ID: <415806.patch.069045b84627@nixpkgs.nixlore.dev>
In-Reply-To: <415806@nixpkgs.nixlore.dev>
References: <415806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415806/commits/069045b84627e5ebe5a4c2941c078067d7328819
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/gnome-decoder/default.nix | 6 ------
 pkgs/top-level/all-packages.nix                      | 2 +-
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/applications/graphics/gnome-decoder/default.nix b/pkgs/applications/graphics/gnome-decoder/default.nix
index 39e309b70e5f..fc7a3fee8e05 100644
--- a/pkgs/applications/graphics/gnome-decoder/default.nix
+++ b/pkgs/applications/graphics/gnome-decoder/default.nix
@@ -11,7 +11,6 @@
   glib,
   gtk4,
   libadwaita,
-  zbar,
   sqlite,
   openssl,
   pipewire,
@@ -23,7 +22,6 @@
   wrapGAppsHook4,
   appstream-glib,
   desktop-file-utils,
-  glycin-loaders,
   nix-update-script,
 }:
 
@@ -48,8 +46,6 @@ clangStdenv.mkDerivation rec {
     gappsWrapperArgs+=(
       # vp8enc preset
       --prefix GST_PRESET_PATH : "${gst-plugins-good}/share/gstreamer-1.0/presets"
-      # See https://gitlab.gnome.org/sophie-h/glycin/-/blob/0.1.beta.2/glycin/src/config.rs#L44
-      --prefix XDG_DATA_DIRS : "${glycin-loaders}/share"
     )
   '';
 
@@ -62,7 +58,6 @@ clangStdenv.mkDerivation rec {
     desktop-file-utils
     cargo
     rustc
-    rustPlatform.bindgenHook
     rustPlatform.cargoSetupHook
   ];
 
@@ -70,7 +65,6 @@ clangStdenv.mkDerivation rec {
     glib
     gtk4
     libadwaita
-    zbar
     sqlite
     openssl
     pipewire
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b20f87db9d05..5b79ab36f7ac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3084,8 +3084,8 @@ with pkgs;
       gst-plugins-base
       gst-plugins-good
       gst-plugins-rs
+      gst-plugins-bad
       ;
-    gst-plugins-bad = gst_all_1.gst-plugins-bad.override { enableZbar = true; };
   };
 
   gnome-panel-with-modules = callPackage ../by-name/gn/gnome-panel/wrapper.nix { };
