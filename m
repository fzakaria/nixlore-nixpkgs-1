From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_004/100]_gnome.gnome-control-center:_45.alpha_=E2=86=92_?= =?utf-8?q?45.beta?=
Date: Tue, 21 Nov 2023 19:49:52 +0000
Message-ID: <269032.patch.6d284110a07f@nixpkgs.nixlore.dev>
In-Reply-To: <269032@nixpkgs.nixlore.dev>
References: <269032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269032/commits/6d284110a07fc872be14a279a13f6e36052b8719
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-control-center/-/compare/45.alpha...45.beta

Replace gkbd-keyboard-display with tecla:

https://github.com/GNOME/gnome-control-center/commit/4e340b76026ffe564941bcc7cfa8f7d2f09b2bc8

Use new libadwaita widgets. New Privacy panel.

Changelog-reviewed-by: Bobby Rong <rjl931189261@126.com>
Changelog-reviewed-by: Jan Tojnar <jtojnar@gmail.com>
---
 .../desktops/gnome/core/gnome-control-center/default.nix | 9 +++++----
 .../desktops/gnome/core/gnome-control-center/paths.patch | 8 ++++----
 2 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/desktops/gnome/core/gnome-control-center/default.nix b/pkgs/desktops/gnome/core/gnome-control-center/default.nix
index a7203e1810dc..fb2e840ece6b 100644
--- a/pkgs/desktops/gnome/core/gnome-control-center/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-control-center/default.nix
@@ -20,13 +20,13 @@
 , gnome-desktop
 , gnome-online-accounts
 , gnome-settings-daemon
+, gnome-tecla
 , gnome
 , gsettings-desktop-schemas
 , gsound
 , gst_all_1
 , gtk4
 , ibus
-, libgnomekbd
 , libgtop
 , libgudev
 , libadwaita
@@ -66,18 +66,19 @@
 
 stdenv.mkDerivation rec {
   pname = "gnome-control-center";
-  version = "45.alpha";
+  version = "45.beta";
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.major version}/${pname}-${version}.tar.xz";
-    sha256 = "sha256-0Exsn2yo+ywyOS24p+qt30OiP6XZhlgB+0Z1DK0TwpA=";
+    sha256 = "sha256-DGwHNKAbNK+RSMzx28xalZ88+bsEpTvTB6nykORe8p4=";
   };
 
   patches = [
     (substituteAll {
       src = ./paths.patch;
       gcm = gnome-color-manager;
-      inherit glibc libgnomekbd tzdata shadow;
+      tecla = gnome-tecla;
+      inherit glibc tzdata shadow;
       inherit cups networkmanagerapplet;
     })
   ];
diff --git a/pkgs/desktops/gnome/core/gnome-control-center/paths.patch b/pkgs/desktops/gnome/core/gnome-control-center/paths.patch
index b60a19f2ecb5..8a2a38cc642d 100644
--- a/pkgs/desktops/gnome/core/gnome-control-center/paths.patch
+++ b/pkgs/desktops/gnome/core/gnome-control-center/paths.patch
@@ -62,12 +62,12 @@ index 6c2cb5614..8f57159cc 100644
    layout_variant = cc_input_source_get_layout_variant (source);
  
    if (layout_variant && layout_variant[0])
--    commandline = g_strdup_printf ("gkbd-keyboard-display -l \"%s\t%s\"",
-+    commandline = g_strdup_printf ("@libgnomekbd@/bin/gkbd-keyboard-display -l \"%s\t%s\"",
+-    commandline = g_strdup_printf ("tecla \"%s+%s\"",
++    commandline = g_strdup_printf ("@tecla@/bin/tecla \"%s+%s\"",
  				   layout, layout_variant);
    else
--    commandline = g_strdup_printf ("gkbd-keyboard-display -l %s",
-+    commandline = g_strdup_printf ("@libgnomekbd@/bin/gkbd-keyboard-display -l %s",
+-    commandline = g_strdup_printf ("tecla %s",
++    commandline = g_strdup_printf ("@tecla@/bin/tecla %s",
  				   layout);
  
    g_spawn_command_line_async (commandline, NULL);
