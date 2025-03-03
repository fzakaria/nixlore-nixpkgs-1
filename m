From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_011/100]_gnome-nibbles:_4.1.0_=E2=86=92_4.2.rc6?=
Date: Mon, 03 Mar 2025 00:12:58 +0000
Message-ID: <386514.patch.f89333df4190@nixpkgs.nixlore.dev>
In-Reply-To: <386514@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514/commits/f89333df41909d762fbc0dfc61d81b3b4f58467b
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-nibbles/-/compare/4.1.0...4.2.rc6

Changelog-Reviewed-By: Bobby Rong <rjl931189261@126.com>
---
 pkgs/by-name/gn/gnome-nibbles/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-nibbles/package.nix b/pkgs/by-name/gn/gnome-nibbles/package.nix
index bd8b259efd12..57b2ac912ecc 100644
--- a/pkgs/by-name/gn/gnome-nibbles/package.nix
+++ b/pkgs/by-name/gn/gnome-nibbles/package.nix
@@ -7,7 +7,6 @@
   gtk4,
   wrapGAppsHook4,
   librsvg,
-  gsound,
   gettext,
   itstool,
   vala,
@@ -22,11 +21,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-nibbles";
-  version = "4.1.0";
+  version = "4.2.rc6";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-nibbles/${lib.versions.majorMinor finalAttrs.version}/gnome-nibbles-${finalAttrs.version}.tar.xz";
-    hash = "sha256-YyQb2KFfWRgKYYEgQeLo85hiJn3J5lLz0XNULFUNkpI=";
+    hash = "sha256-CfDIsjToOBxgJGXAMLDMoNoL1ylQEaFPo5dS37lh4B4=";
   };
 
   nativeBuildInputs = [
@@ -44,12 +43,18 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gtk4
     librsvg
-    gsound
     libadwaita
     libgee
     libgnome-games-support_2_0
   ];
 
+  # The "we can link with libadwaita?" valac.links() check fails otherwise.
+  # Command line: `valac testfile.vala --pkg=libadwaita-1 --Xcc=-w --Xcc=-DVALA_STRICT_C` -> 1
+  # testfile.vala.c:50:46: error: passing argument 2 of 'adw_about_dialog_set_developers'
+  # from incompatible pointer type [-Wincompatible-pointer-types]
+  # 50 |         adw_about_dialog_set_developers (ad, s);
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+
   passthru = {
     updateScript = gnome.updateScript { packageName = "gnome-nibbles"; };
   };
