From: "Maxine Aubrey" <max@ine.dev>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_gaphor:_2.8.2_=E2=86=92_2.23.0?=
Date: Thu, 11 Jan 2024 21:50:55 +0000
Message-ID: <280364.patch.902964dee6a7@nixpkgs.nixlore.dev>
In-Reply-To: <280364@nixpkgs.nixlore.dev>
References: <280364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280364/commits/902964dee6a71f917ec99ad540015923c8bfee5f
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/gaphor/default.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/gaphor/default.nix b/pkgs/tools/misc/gaphor/default.nix
index 48f9fa7a7bba..28d200596fe1 100644
--- a/pkgs/tools/misc/gaphor/default.nix
+++ b/pkgs/tools/misc/gaphor/default.nix
@@ -5,7 +5,7 @@
 , gobject-introspection
 , poetry-core
 , wrapGAppsHook
-, gtksourceview4
+, gtksourceview5
 , pango
 , gaphas
 , generic
@@ -13,21 +13,23 @@
 , pycairo
 , pygobject3
 , tinycss2
-, gtk3
+, gtk4
+, libadwaita
 , librsvg
 , makeDesktopItem
 , python
+, python3Packages
 }:
 
 buildPythonApplication rec {
   pname = "gaphor";
-  version = "2.8.2";
+  version = "2.23.0";
 
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-+qqsSLjdY2I19fxdfkOEQ9DhTTHccUDll4O5yqtLiz0=";
+    sha256 = "sha256-/JvWvzNprY8CsMBeLPdMR4WEZa6OUhUv2TdgZI5kpos=";
   };
 
   nativeBuildInputs = [
@@ -38,8 +40,10 @@ buildPythonApplication rec {
   ];
 
   buildInputs = [
-    gtksourceview4
+    gtksourceview5
     pango
+    gtk4
+    libadwaita
   ];
 
   propagatedBuildInputs = [
@@ -49,6 +53,7 @@ buildPythonApplication rec {
     pycairo
     pygobject3
     tinycss2
+    python3Packages.defusedxml
   ];
 
   desktopItems = makeDesktopItem {
@@ -69,7 +74,7 @@ buildPythonApplication rec {
   preFixup = ''
     makeWrapperArgs+=(
       "''${gappsWrapperArgs[@]}" \
-      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
+      --prefix XDG_DATA_DIRS : "${gtk4}/share/gsettings-schemas/${gtk4.name}/" \
       --set GDK_PIXBUF_MODULE_FILE "${librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache"
     )
   '';
