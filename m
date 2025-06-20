From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] gtkextra: drop
Date: Fri, 20 Jun 2025 20:50:24 +0000
Message-ID: <418539.patch.427b8d701115@nixpkgs.nixlore.dev>
In-Reply-To: <418539@nixpkgs.nixlore.dev>
References: <418539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418539/commits/427b8d7011157e61169cdbc18e87d759a1129e0b
X-GitHub-Login: leeaustinadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unused, and has not built [since 2025-01-15](https://hydra.nixos.org/build/282898738).

(cherry picked from commit 511658edc4349edb719fc7a59ab7a121c24f9583)
---
 pkgs/by-name/gt/gtkextra/package.nix | 55 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 55 deletions(-)
 delete mode 100644 pkgs/by-name/gt/gtkextra/package.nix

diff --git a/pkgs/by-name/gt/gtkextra/package.nix b/pkgs/by-name/gt/gtkextra/package.nix
deleted file mode 100644
index cdaa88e98161..000000000000
--- a/pkgs/by-name/gt/gtkextra/package.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  pkg-config,
-  gobject-introspection,
-  file,
-  gtk2,
-  glib,
-  cairo,
-  atk,
-  pango,
-  libtiff,
-  libpng,
-  libjpeg,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gtkextra";
-  version = "3.3.4";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/project/gtkextra/${lib.versions.majorMinor version}/${pname}-${version}.tar.gz";
-    sha256 = "1mpihbyzhv3ymfim93l9xnxmzhwyqdba5xb4rdn5vggdg25766v5";
-  };
-
-  postPatch = ''
-    substituteInPlace configure \
-      --replace "/usr/bin/file" "${file}/bin/file"
-  '';
-
-  nativeBuildInputs = [
-    gobject-introspection
-    pkg-config
-  ];
-
-  buildInputs = [
-    gtk2
-    glib
-    cairo
-    atk
-    pango
-    libtiff
-    libpng
-    libjpeg
-  ];
-
-  meta = with lib; {
-    homepage = "https://gtkextra.sourceforge.net/";
-    description = "GtkExtra is a useful set of widgets for creating GUI's for GTK+";
-    license = licenses.lgpl2Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ tesq0 ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 76e17ea78c81..cd3f0c6487dc 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -844,6 +844,7 @@ mapAliases {
   gtk-engine-bluecurve = "'gtk-engine-bluecurve' has been removed as it has been archived upstream."; # Added 2024-12-04
   gtk2fontsel = throw "'gtk2fontsel' has been removed due to lack of maintenance upstream. GTK now has a built-in font chooser so it's no longer needed for newer apps"; # Added 2024-10-19
   gtkcord4 = dissent; # Added 2024-03-10
+  gtkextra = throw "'gtkextra' has been removed due to lack of maintenance upstream."; # Added 2025-06-10
   gtkperf = throw "'gtkperf' has been removed due to lack of maintenance upstream"; # Added 2024-09-14
   guardian-agent = throw "'guardian-agent' has been removed, as it hasn't been maintained upstream in years and accumulated many vulnerabilities"; # Added 2024-06-09
   guile-disarchive = disarchive; # Added 2023-10-27
