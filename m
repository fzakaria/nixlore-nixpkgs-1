From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <fdschonborn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] budgie.budgie-control-center: Replace Magpie with Mutter
Date: Fri, 24 Nov 2023 03:39:42 +0000
Message-ID: <269553.patch.47523ccec274@nixpkgs.nixlore.dev>
In-Reply-To: <269553@nixpkgs.nixlore.dev>
References: <269553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269553/commits/47523ccec2742bb9dbbd05d0eae714107f882967
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Magpie no longer provides the "org.gnome.mutter" settings schema.

Signed-off-by: Federico Damián Schonborn <fdschonborn@gmail.com>
---
 pkgs/desktops/budgie/budgie-control-center/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/budgie/budgie-control-center/default.nix b/pkgs/desktops/budgie/budgie-control-center/default.nix
index 7c11fe7933e5..1a51c3dfc1f1 100644
--- a/pkgs/desktops/budgie/budgie-control-center/default.nix
+++ b/pkgs/desktops/budgie/budgie-control-center/default.nix
@@ -39,7 +39,6 @@
 , libwacom
 , libxml2
 , libxslt
-, magpie
 , meson
 , modemmanager
 , networkmanager
@@ -109,6 +108,7 @@ stdenv.mkDerivation rec {
     gnome.gnome-remote-desktop
     gnome.gnome-settings-daemon
     gnome.gnome-user-share
+    gnome.mutter
     gsettings-desktop-schemas
     gsound
     gtk3
@@ -126,7 +126,6 @@ stdenv.mkDerivation rec {
     libsecret
     libwacom
     libxml2
-    magpie
     modemmanager
     networkmanager
     polkit
@@ -159,7 +158,7 @@ stdenv.mkDerivation rec {
       --prefix XDG_DATA_DIRS : "${gdk-pixbuf}/share"
       --prefix XDG_DATA_DIRS : "${librsvg}/share"
       # WM keyboard shortcuts
-      --prefix XDG_DATA_DIRS : "${magpie}/share"
+      --prefix XDG_DATA_DIRS : "${gnome.mutter}/share"
     )
   '';
 
