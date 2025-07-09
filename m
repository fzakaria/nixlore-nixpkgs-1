From: "Alexander Shpilkin" <ashpilkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parlatype: 4.2 -> 4.3
Date: Wed, 09 Jul 2025 15:33:45 +0000
Message-ID: <423814.patch.fd41ed9f5f7d@nixpkgs.nixlore.dev>
In-Reply-To: <423814@nixpkgs.nixlore.dev>
References: <423814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423814/commits/fd41ed9f5f7dfe5eede319da55bd6e7960abb6a5
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also reenable gobject-introspection and pocketsphinx integrations.
---
 pkgs/by-name/pa/parlatype/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/parlatype/package.nix b/pkgs/by-name/pa/parlatype/package.nix
index e4b76c0e81f8..ba1858e43e77 100644
--- a/pkgs/by-name/pa/parlatype/package.nix
+++ b/pkgs/by-name/pa/parlatype/package.nix
@@ -6,6 +6,7 @@
   desktop-file-utils,
   gettext,
   glib,
+  gobject-introspection,
   gst_all_1,
   gtk4,
   hicolor-icon-theme,
@@ -16,25 +17,27 @@
   meson,
   ninja,
   pkg-config,
+  pocketsphinx,
   python3,
   wrapGAppsHook4,
 }:
 
 stdenv.mkDerivation rec {
   pname = "parlatype";
-  version = "4.2";
+  version = "4.3";
 
   src = fetchFromGitHub {
     owner = "gkarsay";
     repo = "parlatype";
-    rev = "v${version}";
-    sha256 = "1wi9f23zgvsa98xcxgghm53jlafnr3pan1zl4gkn0yd8b2d6avhk";
+    tag = "v${version}";
+    sha256 = "1kjsbwr08k1kzaan555zjk37r3l5qhpgrvjb1p57dnygk2g3hsm2";
   };
 
   nativeBuildInputs = [
     appstream-glib
     desktop-file-utils
     gettext
+    gobject-introspection
     itstool
     libxml2
     meson
@@ -56,12 +59,18 @@ stdenv.mkDerivation rec {
     hicolor-icon-theme
     isocodes
     libadwaita
+    pocketsphinx
   ];
 
   postPatch = ''
     patchShebangs libparlatype/tests/data/generate_config_data
   '';
 
+  mesonFlags = [
+    "-Dgir=true"
+    "-Dpocketsphinx=true"
+  ];
+
   doCheck = false;
 
   meta = with lib; {
