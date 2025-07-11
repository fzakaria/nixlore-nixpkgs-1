From: "balor" <me@balor.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swaynotificationcenter: 0.11.0 -> 0.12.0
Date: Fri, 11 Jul 2025 21:47:02 +0000
Message-ID: <424438.patch.517196a3f2f6@nixpkgs.nixlore.dev>
In-Reply-To: <424438@nixpkgs.nixlore.dev>
References: <424438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424438/commits/517196a3f2f642e16c8993ce4adbe3174de08fce
X-GitHub-Login: balor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sw/swaynotificationcenter/package.nix     | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sw/swaynotificationcenter/package.nix b/pkgs/by-name/sw/swaynotificationcenter/package.nix
index e9eb571eea4f..966dbbba94dd 100644
--- a/pkgs/by-name/sw/swaynotificationcenter/package.nix
+++ b/pkgs/by-name/sw/swaynotificationcenter/package.nix
@@ -11,16 +11,17 @@
   gdk-pixbuf,
   glib,
   gobject-introspection,
-  gtk-layer-shell,
-  gtk3,
+  gtk4-layer-shell,
+  gtk4,
   gvfs,
   json-glib,
+  libadwaita,
   libgee,
-  libhandy,
   libnotify,
   libpulseaudio,
   librsvg,
   meson,
+  blueprint-compiler,
   ninja,
   pkg-config,
   python3,
@@ -34,13 +35,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "SwayNotificationCenter";
-  version = "0.11.0";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "ErikReider";
     repo = "SwayNotificationCenter";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-kRawYbBLVx0ie4t7tChkA8QJShS83fUcGrJSKkxBy8Q=";
+    hash = "sha256-F7fccUaQUSHHqXO0lvnW1H3Af2YTQwQ17rNFhprgFz4=";
   };
 
   # build pkg-config is required to locate the native `scdoc` input
@@ -53,6 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     gobject-introspection
     meson
+    blueprint-compiler
     ninja
     pkg-config
     python3
@@ -67,16 +69,16 @@ stdenv.mkDerivation (finalAttrs: {
     dbus-glib
     gdk-pixbuf
     glib
-    gtk-layer-shell
-    gtk3
+    gtk4-layer-shell
+    gtk4
     gvfs
     json-glib
+    libadwaita
     libgee
-    libhandy
     libnotify
     libpulseaudio
     librsvg
-    pantheon.granite
+    pantheon.granite7
     # systemd # ends with broken permission
     wayland-scanner
   ];
