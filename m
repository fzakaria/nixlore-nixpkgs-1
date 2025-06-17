From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gramps: 6.0.1 -> 6.0.2
Date: Tue, 17 Jun 2025 09:50:08 +0000
Message-ID: <417490.patch.c15681e48024@nixpkgs.nixlore.dev>
In-Reply-To: <417490@nixpkgs.nixlore.dev>
References: <417490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417490/commits/c15681e48024478d8596d63d3e9f40eea1b17228
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gramps/disable-gtk-warning-dialog.patch   | 19 +++++++++----------
 pkgs/by-name/gr/gramps/package.nix            |  4 ++--
 2 files changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/gr/gramps/disable-gtk-warning-dialog.patch b/pkgs/by-name/gr/gramps/disable-gtk-warning-dialog.patch
index c97fe9dde9f4..5d07253de264 100644
--- a/pkgs/by-name/gr/gramps/disable-gtk-warning-dialog.patch
+++ b/pkgs/by-name/gr/gramps/disable-gtk-warning-dialog.patch
@@ -1,14 +1,13 @@
 diff --git a/gramps/gui/grampsgui.py b/gramps/gui/grampsgui.py
-index 0c0d4c3..522f65a 100644
+index 26ef1a2..217e2a6 100644
 --- a/gramps/gui/grampsgui.py
 +++ b/gramps/gui/grampsgui.py
-@@ -573,9 +573,6 @@ class Gramps:
-         dbstate = DbState()
-         self._vm = ViewManager(app, dbstate, config.get("interface.view-categories"))
+@@ -575,7 +575,7 @@ class Gramps:
  
--        if lin() and glocale.lang != "C" and not gettext.find(GTK_GETTEXT_DOMAIN):
--            _display_gtk_gettext_message(parent=self._vm.window)
--
-         _display_translator_message(parent=self._vm.window)
- 
-         self._vm.init_interface()
+         if (
+             lin()
+-            and "SNAP" not in os.environ
++            and False
+             and glocale.lang != "C"
+             and not gettext.find(GTK_GETTEXT_DOMAIN)
+         ):
diff --git a/pkgs/by-name/gr/gramps/package.nix b/pkgs/by-name/gr/gramps/package.nix
index 6bc0bdf53880..657b11d017bb 100644
--- a/pkgs/by-name/gr/gramps/package.nix
+++ b/pkgs/by-name/gr/gramps/package.nix
@@ -23,7 +23,7 @@
 }:
 
 python3Packages.buildPythonApplication rec {
-  version = "6.0.1";
+  version = "6.0.2";
   pname = "gramps";
   pyproject = true;
 
@@ -31,7 +31,7 @@ python3Packages.buildPythonApplication rec {
     owner = "gramps-project";
     repo = "gramps";
     tag = "v${version}";
-    hash = "sha256-EKiC7zFIAXwKXun8jixanVmBI5XyQlxBcN5rxbqdq9k=";
+    hash = "sha256-ivOa45NNw6h+QxPvN+2fOoQOU6t+HYslR4t9vA+xTic=";
   };
 
   patches = [
