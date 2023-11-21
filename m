From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/34] mate.atril: Use webkitgtk 4.1 ABI
Date: Tue, 21 Nov 2023 21:30:44 +0000
Message-ID: <269060.patch.d65f1e0f9d2c@nixpkgs.nixlore.dev>
In-Reply-To: <269060@nixpkgs.nixlore.dev>
References: <269060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269060/commits/d65f1e0f9d2c46af8ab1d0f03ef7430ebfa5bca8
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reduce the number of webkits needed to build a default configuration and progress in getting rid of libsoup 2 ABI.
---
 pkgs/desktops/mate/atril/default.nix | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/mate/atril/default.nix b/pkgs/desktops/mate/atril/default.nix
index 6c93c5084b4b..fcb305aab698 100644
--- a/pkgs/desktops/mate/atril/default.nix
+++ b/pkgs/desktops/mate/atril/default.nix
@@ -1,7 +1,11 @@
 { lib
 , stdenv
 , fetchurl
+, fetchpatch
+, autoreconfHook
 , pkg-config
+, gtk-doc
+, yelp-tools
 , gettext
 , gtk3
 , glib
@@ -14,7 +18,7 @@
 , mate
 , wrapGAppsHook
 , enableEpub ? true
-, webkitgtk
+, webkitgtk_4_1
 , enableDjvu ? true
 , djvulibre
 , enablePostScript ? true
@@ -34,8 +38,21 @@ stdenv.mkDerivation rec {
     sha256 = "pTphOsuXAaGK1nG/WQJU0c6Da6CuG+LAvYlI/fa0kaQ=";
   };
 
+
+
+  patches = [
+    # Use webkigtk 4.1 ABI.
+    (fetchpatch {
+      url = "https://github.com/mate-desktop/atril/commit/92f7d054d2a534bb08f92821e910625ecc0a3760.patch";
+      hash = "sha256-8vFCgvs+ll+BHM6c/paPDulDWFkF4T1M/RAO8RCPYcc=";
+    })
+  ];
+
   nativeBuildInputs = [
+    autoreconfHook
     pkg-config
+    gtk-doc
+    yelp-tools
     gettext
     wrapGAppsHook
   ];
@@ -53,7 +70,7 @@ stdenv.mkDerivation rec {
     texlive.bin.core # for synctex, used by the pdf back-end
   ]
   ++ lib.optionals enableDjvu [ djvulibre ]
-  ++ lib.optionals enableEpub [ webkitgtk ]
+  ++ lib.optionals enableEpub [ webkitgtk_4_1 ]
   ++ lib.optionals enablePostScript [ libspectre ]
   ++ lib.optionals enableXps [ libgxps ]
   ;
