From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] pantheon.elementary-settings-daemon: 1.3.1 -> 8.0.0
Date: Fri, 26 Jul 2024 13:47:47 +0000
Message-ID: <330174.patch.33316af5e5a7@nixpkgs.nixlore.dev>
In-Reply-To: <330174@nixpkgs.nixlore.dev>
References: <330174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330174/commits/33316af5e5a78350ee7a6674c5aa9cb80f385a59
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/settings-daemon/compare/1.3.1...8.0.0
---
 .../elementary-settings-daemon/default.nix      | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/desktops/pantheon/services/elementary-settings-daemon/default.nix b/pkgs/desktops/pantheon/services/elementary-settings-daemon/default.nix
index ed9da1181514..d2780cdcfe65 100644
--- a/pkgs/desktops/pantheon/services/elementary-settings-daemon/default.nix
+++ b/pkgs/desktops/pantheon/services/elementary-settings-daemon/default.nix
@@ -5,31 +5,33 @@
 , meson
 , ninja
 , pkg-config
-, python3
 , vala
 , accountsservice
 , dbus
 , desktop-file-utils
 , fwupd
+, gdk-pixbuf
 , geoclue2
+, gexiv2
 , glib
 , gobject-introspection
 , gtk3
 , granite
 , libgee
+, packagekit
 , systemd
 , wrapGAppsHook3
 }:
 
 stdenv.mkDerivation rec {
   pname = "elementary-settings-daemon";
-  version = "1.3.1";
+  version = "8.0.0";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "settings-daemon";
     rev = version;
-    sha256 = "sha256-mEmc9uLwUTObsP70P0G2vcRdQF6do/wMTQjvfLUU//o=";
+    sha256 = "sha256-e70OVdvyKzzF+W7epzj23/Q1lsJiSJd7z1fj41sWfWU=";
   };
 
   nativeBuildInputs = [
@@ -38,7 +40,6 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    python3
     vala
     wrapGAppsHook3
   ];
@@ -47,19 +48,17 @@ stdenv.mkDerivation rec {
     accountsservice
     dbus
     fwupd
+    gdk-pixbuf
     geoclue2
+    gexiv2
     glib
     gtk3
     granite
     libgee
+    packagekit
     systemd
   ];
 
-  postPatch = ''
-    chmod +x meson/post_install.py
-    patchShebangs meson/post_install.py
-  '';
-
   passthru = {
     updateScript = nix-update-script { };
   };
