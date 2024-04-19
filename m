From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dunst: add options for X and Wayland support
Date: Fri, 19 Apr 2024 21:26:59 +0000
Message-ID: <305398.patch.afcfcd2f94b0@nixpkgs.nixlore.dev>
In-Reply-To: <305398@nixpkgs.nixlore.dev>
References: <305398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305398/commits/afcfcd2f94b0f949e04688ddabd6ae2b5f5069e2
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dunst/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/du/dunst/package.nix b/pkgs/by-name/du/dunst/package.nix
index 6e25bd3066eb..c40e275affc1 100644
--- a/pkgs/by-name/du/dunst/package.nix
+++ b/pkgs/by-name/du/dunst/package.nix
@@ -4,6 +4,7 @@
 , wayland, wayland-protocols
 , libXinerama, libnotify, pango, xorgproto, librsvg
 , testers, dunst
+, withX11 ? true, withWayland ? true
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -20,10 +21,11 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ perl pkg-config which systemd makeWrapper ];
 
   buildInputs = [
-    cairo dbus gdk-pixbuf glib libX11 libXScrnSaver
-    libXinerama libnotify pango xorgproto librsvg libXrandr
-    wayland wayland-protocols
-  ];
+    cairo dbus gdk-pixbuf glib
+    libnotify pango librsvg
+  ]
+  ++ lib.optionals withX11 [ libX11 libXScrnSaver libXinerama xorgproto libXrandr]
+  ++ lib.optionals withWayland [ wayland wayland-protocols ];
 
   outputs = [ "out" "man" ];
 
@@ -33,7 +35,9 @@ stdenv.mkDerivation (finalAttrs: {
     "SYSCONFDIR=$(out)/etc"
     "SERVICEDIR_DBUS=$(out)/share/dbus-1/services"
     "SERVICEDIR_SYSTEMD=$(out)/lib/systemd/user"
-  ];
+  ]
+  ++ lib.optional (!withX11) "X11=0"
+  ++ lib.optional (!withWayland) "WAYLAND=0";
 
   postInstall = ''
     wrapProgram $out/bin/dunst \
