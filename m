From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gfbgraph: drop
Date: Sun, 20 Apr 2025 10:40:52 +0000
Message-ID: <400310.patch.e186cebf0b4b@nixpkgs.nixlore.dev>
In-Reply-To: <400310@nixpkgs.nixlore.dev>
References: <400310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400310/commits/e186cebf0b4bf0cb985caae927ac5caeba9a511e
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gfbgraph was upstreamed upstream [1].
It is unmaintained upstream, the last commit was in 2021.
It is also a completely unused library in nixpkgs.

[1] https://gitlab.gnome.org/Archive/libgfbgraph
---
 pkgs/by-name/gf/gfbgraph/package.nix | 71 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 71 deletions(-)
 delete mode 100644 pkgs/by-name/gf/gfbgraph/package.nix

diff --git a/pkgs/by-name/gf/gfbgraph/package.nix b/pkgs/by-name/gf/gfbgraph/package.nix
deleted file mode 100644
index bc283264de3a..000000000000
--- a/pkgs/by-name/gf/gfbgraph/package.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  pkg-config,
-  glib,
-  librest,
-  gnome-online-accounts,
-  gnome,
-  libsoup_2_4,
-  json-glib,
-  gobject-introspection,
-  gtk-doc,
-  docbook-xsl-nons,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gfbgraph";
-  version = "0.2.5";
-
-  outputs = [
-    "out"
-    "dev"
-    "devdoc"
-  ];
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "nLOBs/eLoRNt+Xrz8G47EdzCqzOawI907aD4BX1mA+M=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    gobject-introspection
-    gtk-doc
-    docbook-xsl-nons
-  ];
-
-  buildInputs = [
-    glib
-    gnome-online-accounts
-  ];
-
-  propagatedBuildInputs = [
-    libsoup_2_4
-    json-glib
-    librest
-  ];
-
-  configureFlags = [
-    "--enable-introspection"
-    "--enable-gtk-doc"
-  ];
-
-  enableParallelBuilding = true;
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = pname;
-      versionPolicy = "odd-unstable";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://gitlab.gnome.org/GNOME/libgfbgraph";
-    description = "GLib/GObject wrapper for the Facebook Graph API";
-    maintainers = teams.gnome.members;
-    license = licenses.lgpl21Plus;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 88249e9ca3d3..48a83201dba2 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -690,6 +690,7 @@ mapAliases {
   gdome2 = throw "'gdome2' has been removed from nixpkgs, as it is umaintained and obsolete"; # Added 2024-12-29
   geocode-glib = "throw 'geocode-glib' has been removed, as it was unused and used outdated libraries"; # Added 2025-04-16
   geos_3_11 = throw "geos_3_11 has been removed from nixpgks. Please use a more recent 'geos' instead.";
+  gfbgraph = throw "'gfbgraph' has been removed as it was archived upstream and unused in nixpkgs"; # Added 2025-04-20
   gfortran48 = throw "'gfortran48' has been removed from nixpkgs"; # Added 2024-09-10
   gfortran49 = throw "'gfortran49' has been removed from nixpkgs"; # Added 2024-09-11
   gfortran7 = throw "gfortran7 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2024-11-20
