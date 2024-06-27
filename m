From: "Timothy Jesionowski" <timothy.n.jesionowski+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gaphor: 2.8.2 -> 2.25.1
Date: Thu, 27 Jun 2024 11:54:35 +0000
Message-ID: <322887.patch.a36d2885e975@nixpkgs.nixlore.dev>
In-Reply-To: <322887@nixpkgs.nixlore.dev>
References: <322887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322887/commits/a36d2885e9751dddcba789b105b8fb3a8167e702
X-GitHub-Login: TJesionowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/gaphor/default.nix | 42 ++++++++++++++++++++----------
 1 file changed, 28 insertions(+), 14 deletions(-)

diff --git a/pkgs/tools/misc/gaphor/default.nix b/pkgs/tools/misc/gaphor/default.nix
index 68f922d4abd8..74a3c3c5b7b0 100644
--- a/pkgs/tools/misc/gaphor/default.nix
+++ b/pkgs/tools/misc/gaphor/default.nix
@@ -1,52 +1,66 @@
 { lib
+, babel
+, better-exceptions
 , buildPythonApplication
-, fetchPypi
 , copyDesktopItems
-, gobject-introspection
-, poetry-core
-, wrapGAppsHook3
-, gtksourceview4
-, pango
+, defusedxml
+, dulwich
+, fetchPypi
 , gaphas
 , generic
-, jedi
-, pycairo
-, pygobject3
-, tinycss2
+, gobject-introspection
 , gtk3
+, gtksourceview5
+, jedi
+, libadwaita
 , librsvg
 , makeDesktopItem
+, pango
+, pillow
+, poetry-core
+, pycairo
+, pydot
+, pygobject3
 , python
+, tinycss2
+, wrapGAppsHook4
 }:
 
 buildPythonApplication rec {
   pname = "gaphor";
-  version = "2.8.2";
+  version = "2.25.1";
 
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-+qqsSLjdY2I19fxdfkOEQ9DhTTHccUDll4O5yqtLiz0=";
+    sha256 = "sha256-9PNgU1/9RL6QXba0gn4zHCAtSV3iY0HOY1Rf6bkyzxY=";
   };
 
   nativeBuildInputs = [
     copyDesktopItems
     gobject-introspection
     poetry-core
-    wrapGAppsHook3
+    wrapGAppsHook4
   ];
 
   buildInputs = [
-    gtksourceview4
+    gtksourceview5
     pango
   ];
 
   propagatedBuildInputs = [
+    babel
+    better-exceptions
+    defusedxml
+    dulwich
     gaphas
     generic
     jedi
+    libadwaita
+    pillow
     pycairo
+    pydot
     pygobject3
     tinycss2
   ];
