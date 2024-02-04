From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-utils: wrap with gdbus which is required for the `xdg.portal.xdgOpenUsePortal` option
Date: Sun, 04 Feb 2024 23:41:29 +0000
Message-ID: <286391.patch.bc58c5634c34@nixpkgs.nixlore.dev>
In-Reply-To: <286391@nixpkgs.nixlore.dev>
References: <286391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286391/commits/bc58c5634c3425367116795e9eae913ea5656b6a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/xdg-utils/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
index da0ff0c01677..3db16f067148 100644
--- a/pkgs/tools/X11/xdg-utils/default.nix
+++ b/pkgs/tools/X11/xdg-utils/default.nix
@@ -2,7 +2,7 @@
 # docs deps
 , libxslt, docbook_xml_dtd_412, docbook_xml_dtd_43, docbook_xsl, xmlto
 # runtime deps
-, resholve, bash, coreutils, dbus, file, gawk, gnugrep, gnused, jq, lockfileProgs, nettools, procmail, procps, xdg-user-dirs
+, resholve, bash, coreutils, dbus, file, gawk, glib, gnugrep, gnused, jq, lockfileProgs, nettools, procmail, procps, xdg-user-dirs
 , perl, perlPackages
 , mimiSupport ? false
 , withXdgOpenUsePortalPatch ? true }:
@@ -61,7 +61,7 @@ let
     {
       scripts = [ "bin/xdg-email" ];
       interpreter = "${bash}/bin/bash";
-      inputs = commonDeps ++ [ gawk "${placeholder "out"}/bin" ];
+      inputs = commonDeps ++ [ gawk glib.bin "${placeholder "out"}/bin" ];
       execer = [
         "cannot:${placeholder "out"}/bin/xdg-mime"
         "cannot:${placeholder "out"}/bin/xdg-open"
@@ -71,7 +71,6 @@ let
       fake.external = commonFakes ++ [
         "exo-open"           # XFCE
         "gconftool-2"        # GNOME
-        "gdbus"              # Flatpak (calls xdg-portal)
         "gio"                # GNOME (new)
         "gnome-open"         # GNOME (very old)
         "gvfs-open"          # GNOME (old)
@@ -127,7 +126,7 @@ let
     {
       scripts = [ "bin/xdg-open" ];
       interpreter = "${bash}/bin/bash";
-      inputs = commonDeps ++ [ nettools "${placeholder "out"}/bin" ];
+      inputs = commonDeps ++ [ nettools glib.bin "${placeholder "out"}/bin" ];
       execer = [
         "cannot:${placeholder "out"}/bin/xdg-mime"
       ];
@@ -138,7 +137,6 @@ let
         "dde-open"            # Deepin
         "enlightenment_open"  # Enlightenment
         "exo-open"            # XFCE
-        "gdbus"               # Flatpak (calls xdg-portal)
         "gio"                 # GNOME (new)
         "gnome-open"          # GNOME (very old)
         "gvfs-open"           # GNOME (old)
