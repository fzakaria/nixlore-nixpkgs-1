From: "Julian Stecklina" <js@alien8.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] xdg-desktop-portal: use systemd instead of systemdMinimal
Date: Sun, 29 Oct 2023 12:15:29 +0000
Message-ID: <264163.patch.e08025b5a239@nixpkgs.nixlore.dev>
In-Reply-To: <264163@nixpkgs.nixlore.dev>
References: <264163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264163/commits/e08025b5a239467c5de365645e223689a8c28cc4
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/xdg-desktop-portal/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
index 2cadab4a6742..ee20b819eec0 100644
--- a/pkgs/development/libraries/xdg-desktop-portal/default.nix
+++ b/pkgs/development/libraries/xdg-desktop-portal/default.nix
@@ -6,7 +6,7 @@
 , flatpak
 , fuse3
 , bubblewrap
-, systemdMinimal
+, systemd
 , geoclue2
 , glib
 , gsettings-desktop-schemas
@@ -61,13 +61,16 @@ stdenv.mkDerivation (finalAttrs: {
     flatpak
     fuse3
     bubblewrap
-    systemdMinimal # libsystemd
     glib
     gsettings-desktop-schemas
     json-glib
     libportal
     pipewire
 
+    # For libsystemd. We could use systemdLibs, but systemd is already
+    # in the closure due to dbus.
+    systemd
+
     # For icon validator
     gdk-pixbuf
     librsvg
