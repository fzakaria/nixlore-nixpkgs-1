From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appmenu-glib-translator: adress code review
Date: Sat, 21 Jun 2025 13:01:00 +0000
Message-ID: <418736.patch.cdc7171be1b6@nixpkgs.nixlore.dev>
In-Reply-To: <418736@nixpkgs.nixlore.dev>
References: <418736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418736/commits/cdc7171be1b6a15560a4bc8be4edb96d3200bf2a
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ap/appmenu-glib-translator/package.nix    | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ap/appmenu-glib-translator/package.nix b/pkgs/by-name/ap/appmenu-glib-translator/package.nix
index 88265a3086c0..310b3e5b5548 100644
--- a/pkgs/by-name/ap/appmenu-glib-translator/package.nix
+++ b/pkgs/by-name/ap/appmenu-glib-translator/package.nix
@@ -1,15 +1,13 @@
 {
   lib,
   fetchFromGitLab,
+  stdenv,
   glib,
-  gtk3,
+  gobject-introspection,
   meson,
   ninja,
   pkg-config,
-  gobject-introspection,
   vala,
-  stdenv,
-  wrapGAppsHook3,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "appmenu-glib-translator";
@@ -19,7 +17,6 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "vala-panel-project";
     repo = "vala-panel-appmenu";
     tag = finalAttrs.version;
-    fetchSubmodules = true;
     hash = "sha256-v5J3nwViNiSKRPdJr+lhNUdKaPG82fShPDlnmix5tlY=";
   };
 
@@ -30,19 +27,15 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
 
     pkg-config
-    wrapGAppsHook3
+    gobject-introspection
     vala
   ];
 
-  buildInputs = [
-    glib
-    gobject-introspection
-    gtk3
-  ];
+  propagatedBuildInputs = [ glib ];
 
   meta = {
-    description = "GTK module that strips menus from all GTK programs, converts to MenuModel and sends to AppMenu";
-    homepage = "https://gitlab.com/vala-panel-project/vala-panel-appmenu/-/tree/${finalAttrs.version}/subprojects/appmenu-gtk-module";
+    description = "Library for translating from DBusMenu to GMenuModel";
+    homepage = "https://gitlab.com/vala-panel-project/vala-panel-appmenu/-/tree/${finalAttrs.version}/subprojects/appmenu-glib-translator";
     license = lib.licenses.lgpl3Plus;
     maintainers = with lib.maintainers; [ perchun ];
     platforms = lib.platforms.linux;
