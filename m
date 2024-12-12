From: "Will Owens" <ghthor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remmina: enable gvnc plugin
Date: Thu, 12 Dec 2024 14:16:19 +0000
Message-ID: <364609.patch.7725b666cb86@nixpkgs.nixlore.dev>
In-Reply-To: <364609@nixpkgs.nixlore.dev>
References: <364609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364609/commits/7725b666cb86e4557f7467a36a522344fee6b704
X-GitHub-Login: ghthor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Gtk-VNC pluging has broader VNC protocol support so including it can
be useful when connecting to VNC servers that the VNC plugin does not
gel with.
---
 pkgs/applications/networking/remote/remmina/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/networking/remote/remmina/default.nix b/pkgs/applications/networking/remote/remmina/default.nix
index 69f773163d0a..ff46e72a6f70 100644
--- a/pkgs/applications/networking/remote/remmina/default.nix
+++ b/pkgs/applications/networking/remote/remmina/default.nix
@@ -41,6 +41,8 @@
   wayland,
   # The themes here are soft dependencies; only icons are missing without them.
   adwaita-icon-theme,
+  withGtkVnc ? stdenv.hostPlatform.isLinux,
+  gtk-vnc,
   withKf5Wallet ? stdenv.hostPlatform.isLinux,
   libsForQt5,
   withLibsecret ? stdenv.hostPlatform.isLinux,
@@ -104,6 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
       libappindicator-gtk3
       libdbusmenu-gtk3
     ]
+    ++ lib.optionals withGtkVnc [ gtk-vnc ]
     ++ lib.optionals withLibsecret [ libsecret ]
     ++ lib.optionals withKf5Wallet [ libsForQt5.kwallet ]
     ++ lib.optionals withWebkitGtk [ webkitgtk_4_1 ]
@@ -119,6 +122,9 @@ stdenv.mkDerivation (finalAttrs: {
       "-DWITH_LIBSECRET=${if withLibsecret then "ON" else "OFF"}"
       "-DWITH_WEBKIT2GTK=${if withWebkitGtk then "ON" else "OFF"}"
     ]
+    ++ lib.optionals withGtkVnc [
+      "-DWITH_GVNC=ON"
+    ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       "-DHAVE_LIBAPPINDICATOR=OFF"
       "-DWITH_CUPS=OFF"
