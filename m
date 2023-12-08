From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cinnamon.cinnamon-screensaver: Fix broken theming with pygobject 3.46
Date: Fri, 08 Dec 2023 12:50:57 +0000
Message-ID: <272900.patch.9bf9dead9ddd@nixpkgs.nixlore.dev>
In-Reply-To: <272900@nixpkgs.nixlore.dev>
References: <272900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272900/commits/9bf9dead9ddd2d40587995776d0621b2a7d6fd0f
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pygobject!231 ("Fix incompatibility for CssProvider.load_from_data()
(GTK 4.10)") breaks theming here since they eliminated any return value
from GtkCssProvider.load_from_data.

(cherry picked from commit 12f3bd8ac3b7ac016fdde5648632db984cfb521b)
---
 .../cinnamon/cinnamon-screensaver/default.nix   |  5 +++++
 ...fix-broken-theming-with-pygobject-3-46.patch | 17 +++++++++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/desktops/cinnamon/cinnamon-screensaver/fix-broken-theming-with-pygobject-3-46.patch

diff --git a/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix b/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix
index 956a87773d6d..91c495563058 100644
--- a/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix
@@ -38,6 +38,11 @@ stdenv.mkDerivation rec {
     hash = "sha256-d7h9OJ39HVQNCHNr13M1ybDFoU3Xnd1PEczGLHZU/lU=";
   };
 
+  patches = [
+    # See https://github.com/linuxmint/cinnamon-screensaver/issues/446#issuecomment-1819580053
+    ./fix-broken-theming-with-pygobject-3-46.patch
+  ];
+
   nativeBuildInputs = [
     pkg-config
     wrapGAppsHook
diff --git a/pkgs/desktops/cinnamon/cinnamon-screensaver/fix-broken-theming-with-pygobject-3-46.patch b/pkgs/desktops/cinnamon/cinnamon-screensaver/fix-broken-theming-with-pygobject-3-46.patch
new file mode 100644
index 000000000000..c594826d5261
--- /dev/null
+++ b/pkgs/desktops/cinnamon/cinnamon-screensaver/fix-broken-theming-with-pygobject-3-46.patch
@@ -0,0 +1,17 @@
+diff --git a/src/cinnamon-screensaver-main.py b/src/cinnamon-screensaver-main.py
+index 05b727c..a185159 100755
+--- a/src/cinnamon-screensaver-main.py
++++ b/src/cinnamon-screensaver-main.py
+@@ -139,9 +139,9 @@ class Main(Gtk.Application):
+ 
+             fallback_prov = Gtk.CssProvider()
+ 
+-            if fallback_prov.load_from_data(fallback_css.encode()):
+-                Gtk.StyleContext.add_provider_for_screen (Gdk.Screen.get_default(), fallback_prov, 600)
+-                Gtk.StyleContext.reset_widgets(Gdk.Screen.get_default())
++            fallback_prov.load_from_data(fallback_css.encode())
++            Gtk.StyleContext.add_provider_for_screen (Gdk.Screen.get_default(), fallback_prov, 600)
++            Gtk.StyleContext.reset_widgets(Gdk.Screen.get_default())
+ 
+ if __name__ == "__main__":
+     setproctitle.setproctitle('cinnamon-screensaver')
