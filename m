From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] gnome2: Remove rest of the aliases
Date: Mon, 02 Dec 2024 00:00:03 +0000
Message-ID: <360908.patch.efd71e15283e@nixpkgs.nixlore.dev>
In-Reply-To: <360908@nixpkgs.nixlore.dev>
References: <360908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360908/commits/efd71e15283ec6f686bff5f0070d7ed6cfee567d
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No-one should be using gnome2 nowadays.
---
 pkgs/desktops/gnome-2/default.nix | 45 +++++++++++++++++--------------
 1 file changed, 25 insertions(+), 20 deletions(-)

diff --git a/pkgs/desktops/gnome-2/default.nix b/pkgs/desktops/gnome-2/default.nix
index 67af761d3a38..b2316891f942 100644
--- a/pkgs/desktops/gnome-2/default.nix
+++ b/pkgs/desktops/gnome-2/default.nix
@@ -32,27 +32,32 @@ lib.makeScope pkgs.newScope (self: with self; {
   };
 
 } // lib.optionalAttrs config.allowAliases {
-  inherit (pkgs)
-    # GTK Libs
-    glib glibmm atk atkmm cairo pango pangomm gtkmm2 libcanberra-gtk2
+  # added 2024-12-02
+  glib = throw "gnome2.glib has been removed, please use top-level glib";
+  glibmm = throw "gnome2.glibmm has been removed, please use top-level glibmm";
+  atk = throw "gnome2.atk has been removed, please use top-level atk";
+  atkmm = throw "gnome2.atkmm has been removed, please use top-level atkmm";
+  cairo = throw "gnome2.cairo has been removed, please use top-level cairo";
+  pango = throw "gnome2.pango has been removed, please use top-level pango";
+  pangomm = throw "gnome2.pangomm has been removed, please use top-level pangomm";
+  gtkmm2 = throw "gnome2.gtkmm2 has been removed, please use top-level gtkmm2";
+  libcanberra-gtk2 = throw "gnome2.libcanberra-gtk2 has been removed, please use top-level libcanberra-gtk2";
+  libsoup = throw "gnome2.libsoup has been removed, please use top-level libsoup";
+  libwnck2 = throw "gnome2.libwnck2 has been removed, please use top-level libwnck2";
+  gtk-doc = throw "gnome2.gtk-doc has been removed, please use top-level gtk-doc";
+  gnome-doc-utils = throw "gnome2.gnome-doc-utils has been removed, please use top-level gnome-doc-utils";
+  gvfs = throw "gnome2.gvfs has been removed, please use top-level gvfs";
+  gtk = throw "gnome2.gtk has been removed, please use top-level gtk2";
+  gtkmm = throw "gnome2.gtkmm has been removed, please use top-level gtkmm2";
+  gtkdoc = throw "gnome2.gtkdoc has been removed, please use top-level gtk-doc";
+  startup_notification = throw "gnome2.startup_notification has been removed, please use top-level libstartup_notification";
+  startupnotification = throw "gnome2.startupnotification has been removed, please use top-level libstartup_notification";
+  gnomedocutils = throw "gnome2.gnomedocutils has been removed, please use top-level gnome-doc-utils";
+  gnome-icon-theme = throw "gnome2.gnome-icon-theme has been removed, please use top-level gnome-icon-theme";
+  gnome_icon_theme = throw "gnome2.gnome_icon_theme has been removed, please use top-level gnome-icon-theme";
+  gnomeicontheme = throw "gnome2.gnomeicontheme has been removed, please use top-level gnome-icon-theme";
+  gnome_common = throw "gnome2.gnome_common has been removed, please use top-level gnome-common";
 
-    # Included for backwards compatibility
-    libsoup libwnck2 gtk-doc gnome-doc-utils
-
-    gvfs # added 2019-09-03
-  ;
-
-  gtk = pkgs.gtk2;
-  gtkmm = pkgs.gtkmm2;
-
-  gtkdoc = pkgs.gtk-doc;
-  startup_notification = pkgs.libstartup_notification;
-  startupnotification = pkgs.libstartup_notification;
-  gnomedocutils = pkgs.gnome-doc-utils;
-  gnome-icon-theme = pkgs.gnome-icon-theme;
-  gnome_icon_theme = self.gnome-icon-theme;
-  gnomeicontheme = self.gnome-icon-theme;
-  gnome_common = gnome-common;
   gnome_python = throw "gnome2.gnome_python has been removed"; # 2023-01-14
   gnome_python_desktop = throw "gnome2.gnome_python_desktop has been removed"; # 2023-01-14
   gnome_vfs = throw "gnome2.gnome_vfs has been removed"; # 2024-06-27
