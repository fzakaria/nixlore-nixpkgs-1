From: "Ludanta Spirito" <guardspirit@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] [modrinth-app] Fix for non-GTK
Date: Sat, 15 Feb 2025 23:31:36 +0000
Message-ID: <382436.patch.235b5fc77025@nixpkgs.nixlore.dev>
In-Reply-To: <382436@nixpkgs.nixlore.dev>
References: <382436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382436/commits/235b5fc770252bec64e081ead19cbe11af27e17a
X-GitHub-Login: luna-spirito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/modrinth-app/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/modrinth-app/package.nix b/pkgs/by-name/mo/modrinth-app/package.nix
index 65ea5598cb1a..494651fecd15 100644
--- a/pkgs/by-name/mo/modrinth-app/package.nix
+++ b/pkgs/by-name/mo/modrinth-app/package.nix
@@ -22,6 +22,8 @@
   udev,
   wrapGAppsHook4,
   xorg,
+  gsettings-desktop-schemas,
+  gtk3,
 }:
 
 symlinkJoin {
@@ -32,7 +34,7 @@ symlinkJoin {
 
   nativeBuildInputs = [ wrapGAppsHook4 ];
 
-  buildInputs = [ glib-networking ];
+  buildInputs = [ glib-networking gsettings-desktop-schemas ];
 
   runtimeDependencies = lib.optionalString stdenv.hostPlatform.isLinux (
     lib.makeLibraryPath [
@@ -65,6 +67,10 @@ symlinkJoin {
 
   postBuild = ''
     gappsWrapperArgs+=(
+      # Fix GLib-GIO-ERROR **: No GSettings schemas are installed on the system
+      --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}"
+      # Fix GLib-GIO-ERROR **: Settings schema 'org.gtk.Settings.FileChooser' is not installed
+      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}"
       --prefix PATH : ${lib.makeSearchPath "bin/java" jdks}
       ${lib.optionalString stdenv.hostPlatform.isLinux ''
         --prefix PATH : ${lib.makeBinPath [ xorg.xrandr ]}
