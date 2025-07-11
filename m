From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swaynotificationcenter: 0.11.0 -> 0.12.0
Date: Fri, 11 Jul 2025 16:51:22 +0000
Message-ID: <424355.patch.017eeb921195@nixpkgs.nixlore.dev>
In-Reply-To: <424355@nixpkgs.nixlore.dev>
References: <424355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424355/commits/017eeb921195163a57aa519322a0ee672169cc2f
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sw/swaynotificationcenter/package.nix     | 22 ++++++++++---------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/sw/swaynotificationcenter/package.nix b/pkgs/by-name/sw/swaynotificationcenter/package.nix
index e9eb571eea4f..1248027bfcef 100644
--- a/pkgs/by-name/sw/swaynotificationcenter/package.nix
+++ b/pkgs/by-name/sw/swaynotificationcenter/package.nix
@@ -5,18 +5,19 @@
   testers,
   wrapGAppsHook3,
   bash-completion,
+  blueprint-compiler,
   dbus,
   dbus-glib,
   fish,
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
@@ -34,13 +35,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "SwayNotificationCenter";
-  version = "0.11.0";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "ErikReider";
     repo = "SwayNotificationCenter";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-kRawYbBLVx0ie4t7tChkA8QJShS83fUcGrJSKkxBy8Q=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-F7fccUaQUSHHqXO0lvnW1H3Af2YTQwQ17rNFhprgFz4=";
   };
 
   # build pkg-config is required to locate the native `scdoc` input
@@ -48,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     bash-completion
+    blueprint-compiler
     # cmake # currently conflicts with meson
     fish
     glib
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
