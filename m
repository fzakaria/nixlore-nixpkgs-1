From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pop-gtk-theme: fix cross-compilation
Date: Tue, 08 Jul 2025 11:31:00 +0000
Message-ID: <423455.patch.d780e942be3c@nixpkgs.nixlore.dev>
In-Reply-To: <423455@nixpkgs.nixlore.dev>
References: <423455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423455/commits/d780e942be3caaa81ad8d42fa058af71a4983dc0
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use optipng and inkscape from buildPackages, not from target

Signed-off-by: Alexander V. Nikolaev <avn@avnik.info>
---
 pkgs/by-name/po/pop-gtk-theme/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/pop-gtk-theme/package.nix b/pkgs/by-name/po/pop-gtk-theme/package.nix
index ffcd53531128..da11dd534d50 100644
--- a/pkgs/by-name/po/pop-gtk-theme/package.nix
+++ b/pkgs/by-name/po/pop-gtk-theme/package.nix
@@ -12,6 +12,7 @@
   gdk-pixbuf,
   librsvg,
   python3,
+  buildPackages,
 }:
 
 stdenv.mkDerivation {
@@ -50,9 +51,9 @@ stdenv.mkDerivation {
     for file in $(find -name render-\*.sh); do
       substituteInPlace "$file" \
         --replace 'INKSCAPE="/usr/bin/inkscape"' \
-                  'INKSCAPE="${inkscape}/bin/inkscape"' \
+                  'INKSCAPE="${buildPackages.inkscape}/bin/inkscape"' \
         --replace 'OPTIPNG="/usr/bin/optipng"' \
-                  'OPTIPNG="${optipng}/bin/optipng"'
+                  'OPTIPNG="${buildPackages.optipng}/bin/optipng"'
     done
   '';
 
