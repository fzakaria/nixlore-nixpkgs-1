From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quodlibet: clean up derivation
Date: Mon, 23 Jun 2025 10:38:17 +0000
Message-ID: <419217.patch.0480b5451015@nixpkgs.nixlore.dev>
In-Reply-To: <419217@nixpkgs.nixlore.dev>
References: <419217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419217/commits/0480b545101520d4d37ccbb64683968d9332f500
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/quodlibet/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
index bca4a6e28452..629621b1fd5e 100644
--- a/pkgs/applications/audio/quodlibet/default.nix
+++ b/pkgs/applications/audio/quodlibet/default.nix
@@ -7,6 +7,7 @@
   gettext,
   gobject-introspection,
   wrapGAppsHook3,
+  writableTmpDirAsHomeHook,
 
   # runtime
   adwaita-icon-theme,
@@ -133,6 +134,7 @@ python3.pkgs.buildPythonApplication rec {
       glibcLocales
       hicolor-icon-theme
       xvfb-run
+      writableTmpDirAsHomeHook
     ]
     ++ (with python3.pkgs; [
       polib
@@ -158,7 +160,6 @@ python3.pkgs.buildPythonApplication rec {
 
   preCheck = ''
     export GDK_PIXBUF_MODULE_FILE=${librsvg}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache
-    export HOME=$(mktemp -d)
     export XDG_DATA_DIRS="$out/share:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_ICON_DIRS:$XDG_DATA_DIRS"
   '';
 
@@ -173,7 +174,7 @@ python3.pkgs.buildPythonApplication rec {
   '';
 
   preFixup = lib.optionalString (kakasi != null) ''
-    gappsWrapperArgs+=(--prefix PATH : ${kakasi}/bin)
+    gappsWrapperArgs+=(--prefix PATH : ${lib.getBin kakasi})
   '';
 
   meta = with lib; {
