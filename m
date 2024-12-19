From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geary: fix cross compilation
Date: Thu, 19 Dec 2024 21:19:03 +0000
Message-ID: <366636.patch.c5aa34f7ae28@nixpkgs.nixlore.dev>
In-Reply-To: <366636@nixpkgs.nixlore.dev>
References: <366636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366636/commits/c5aa34f7ae28b5409b90d0d03891f042682f204a
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geary/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/geary/package.nix b/pkgs/by-name/ge/geary/package.nix
index 824105f773ca..1ebfe224a606 100644
--- a/pkgs/by-name/ge/geary/package.nix
+++ b/pkgs/by-name/ge/geary/package.nix
@@ -56,12 +56,10 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    appstream-glib
     desktop-file-utils
     gettext
     gobject-introspection
     itstool
-    libxml2
     meson
     ninja
     pkg-config
@@ -72,6 +70,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     adwaita-icon-theme
+    appstream-glib
     enchant2
     folks
     gcr
@@ -91,6 +90,7 @@ stdenv.mkDerivation rec {
     libsecret
     libunwind
     libstemmer
+    libxml2
     libytnef
     sqlite
     webkitgtk_4_1
@@ -109,6 +109,8 @@ stdenv.mkDerivation rec {
     "-Dcontractor=enabled" # install the contractor file (Pantheon specific)
   ];
 
+  strictDeps = true;
+
   # NOTE: Remove `build-auxyaml_to_json.py` when no longer needed, see:
   # https://gitlab.gnome.org/GNOME/geary/commit/f7f72143e0f00ca5e0e6a798691805c53976ae31#0cc1139e3347f573ae1feee5b73dbc8a8a21fcfa
   postPatch = ''
