From: "Ashhhleyyy" <ash@ashhhleyyy.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-builder: add glib to PATH
Date: Thu, 17 Apr 2025 18:23:37 +0000
Message-ID: <399538.patch.e9076fac8ad6@nixpkgs.nixlore.dev>
In-Reply-To: <399538@nixpkgs.nixlore.dev>
References: <399538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399538/commits/e9076fac8ad6715d552c2a1861c5c834607dd6d1
X-GitHub-Login: ashhhleyyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnome-builder uses the gdbus binary from glib to access the a11y bus of the host[1]
with gdbus missing, this will log two critical errors but otherwise continue fine,
however the next subsequent build will cause the IDE to hang and the UI to freeze

[1]: https://gitlab.gnome.org/GNOME/gnome-builder/-/commit/a759de1b2c68245a4cf813b9cdbaab084f3d7131
---
 pkgs/by-name/gn/gnome-builder/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gn/gnome-builder/package.nix b/pkgs/by-name/gn/gnome-builder/package.nix
index eff3dc8ae526..b7e66548a843 100644
--- a/pkgs/by-name/gn/gnome-builder/package.nix
+++ b/pkgs/by-name/gn/gnome-builder/package.nix
@@ -12,6 +12,7 @@
   gi-docgen,
   gobject-introspection,
   gom,
+  glib,
   gtk4,
   gtksourceview5,
   json-glib,
@@ -142,6 +143,8 @@ stdenv.mkDerivation (finalAttrs: {
     gappsWrapperArgs+=(
       # For sysprof-agent
       --prefix PATH : "${sysprof}/bin"
+      # For detecting a11y bus on host
+      --prefix PATH : "${glib}/bin"
       # libpanel icons
       --prefix XDG_DATA_DIRS : "${libpanel}/share"
     )
