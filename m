From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_032/100]_gnome.gnome-calendar:_44.1_=E2=86=92_45.beta?=
Date: Tue, 21 Nov 2023 19:50:20 +0000
Message-ID: <269032.patch.ab719e4f07bd@nixpkgs.nixlore.dev>
In-Reply-To: <269032@nixpkgs.nixlore.dev>
References: <269032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269032/commits/ab719e4f07bd1613f366b2fa37adde1ad85f0086
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-calendar/-/compare/44.1...45.beta

geocode-glib_2 dependency no longer needed:

https://github.com/GNOME/gnome-calendar/commit/eff84e9905895cef83a285140296124dff6f689c

Changelog-reviewed-by: Bobby Rong <rjl931189261@126.com>
Changelog-reviewed-by: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/desktops/gnome/apps/gnome-calendar/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/gnome/apps/gnome-calendar/default.nix b/pkgs/desktops/gnome/apps/gnome-calendar/default.nix
index 3cd8ef3ba313..f3491139ab95 100644
--- a/pkgs/desktops/gnome/apps/gnome-calendar/default.nix
+++ b/pkgs/desktops/gnome/apps/gnome-calendar/default.nix
@@ -7,7 +7,6 @@
 , wrapGAppsHook4
 , libgweather
 , geoclue2
-, geocode-glib_2
 , gettext
 , libxml2
 , gnome
@@ -22,11 +21,11 @@
 
 stdenv.mkDerivation rec {
   pname = "gnome-calendar";
-  version = "44.1";
+  version = "45.beta";
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.major version}/${pname}-${version}.tar.xz";
-    sha256 = "MKG3OLZwvRJORiRo5nEYf8DbpbnuKvao69nnh0vzt34=";
+    sha256 = "mXMSqtx636LilvdmKs5n0+FSfkOEbzp5ktBbtjPPNdw=";
   };
 
   nativeBuildInputs = [
@@ -46,7 +45,6 @@ stdenv.mkDerivation rec {
     glib
     libgweather
     geoclue2
-    geocode-glib_2
     gsettings-desktop-schemas
     libadwaita
   ];
