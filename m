From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gnome2.gnome_vfs: remove
Date: Thu, 27 Jun 2024 09:30:17 +0000
Message-ID: <322862.patch.0f18568d3a8b@nixpkgs.nixlore.dev>
In-Reply-To: <322862@nixpkgs.nixlore.dev>
References: <322862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322862/commits/0f18568d3a8beb7b06fdf88220aa19fbe9681241
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been long dead.
---
 pkgs/desktops/gnome-2/default.nix             |  3 +-
 .../gnome-2/platform/gnome-vfs/default.nix    | 48 -------------------
 .../top-level/pkg-config/pkg-config-data.json | 12 -----
 3 files changed, 1 insertion(+), 62 deletions(-)
 delete mode 100644 pkgs/desktops/gnome-2/platform/gnome-vfs/default.nix

diff --git a/pkgs/desktops/gnome-2/default.nix b/pkgs/desktops/gnome-2/default.nix
index 89bd5f7e15e3..65b628ba42b8 100644
--- a/pkgs/desktops/gnome-2/default.nix
+++ b/pkgs/desktops/gnome-2/default.nix
@@ -23,8 +23,6 @@ lib.makeScope pkgs.newScope (self: with self; {
 
   gnome_mime_data = callPackage ./platform/gnome-mime-data { };
 
-  gnome_vfs = callPackage ./platform/gnome-vfs { };
-
   libbonobo = callPackage ./platform/libbonobo { };
 
   libbonoboui = callPackage ./platform/libbonoboui { };
@@ -61,6 +59,7 @@ lib.makeScope pkgs.newScope (self: with self; {
   gnome_common = gnome-common;
   gnome_python = throw "gnome2.gnome_python has been removed"; # 2023-01-14
   gnome_python_desktop = throw "gnome2.gnome_python_desktop has been removed"; # 2023-01-14
+  gnome_vfs = throw "gnome2.gnome_vfs has been removed"; # 2024-06-27
   gtkhtml = throw "gnome2.gtkhtml has been removed"; # 2023-01-15
   gtkhtml4 = throw "gnome2.gtkhtml4 has been removed"; # 2023-01-15
   libglademm = throw "gnome2.libglademm has been removed"; # 2022-01-15
diff --git a/pkgs/desktops/gnome-2/platform/gnome-vfs/default.nix b/pkgs/desktops/gnome-2/platform/gnome-vfs/default.nix
deleted file mode 100644
index 7ce615fb3c71..000000000000
--- a/pkgs/desktops/gnome-2/platform/gnome-vfs/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ lib, stdenv, fetchurl, fetchpatch, pkg-config, libxml2, bzip2, openssl, dbus-glib
-, glib, gamin, cdparanoia, intltool, GConf, gnome_mime_data, avahi, acl
-, testers
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gnome-vfs";
-  version = "2.24.4";
-
-  src = let
-    inherit (finalAttrs) pname version;
-  in fetchurl {
-    url = "mirror://gnome/sources/gnome-vfs/${lib.versions.majorMinor version}/${pname}-${version}.tar.bz2";
-    sha256 = "1ajg8jb8k3snxc7rrgczlh8daxkjidmcv3zr9w809sq4p2sn9pk2";
-  };
-
-  outputs = [ "out" "dev" ];
-
-  nativeBuildInputs = [ intltool pkg-config ];
-  buildInputs =
-    [ libxml2 bzip2 openssl dbus-glib gamin cdparanoia
-      gnome_mime_data avahi acl
-    ];
-
-  propagatedBuildInputs = [ GConf glib ];
-
-  # struct SSL is opaque in openssl-1.1; and the SSL_free() man page
-  # says that one should not free members of it manually (in both
-  # the openssl-1.0 and openssl-1.1 man pages).
-  # https://bugs.gentoo.org/592540
-  patches = [ (fetchpatch {
-                name = "gnome-vfs-2.24.4-openssl-1.1.patch";
-                url = "https://bugs.gentoo.org/attachment.cgi?id=535944";
-                sha256 = "1q4icapvmwmd5rjah7rr0bqazzk5cg36znmjlpra20n9y27nz040";
-                extraPrefix = "";
-              })
-            ];
-
-  postPatch = "find . -name Makefile.in | xargs sed 's/-DG_DISABLE_DEPRECATED//g' -i ";
-
-  doCheck = false; # needs dbus daemon
-
-  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-
-  meta = {
-    pkgConfigModules = [ "gnome-vfs-2.0" "gnome-vfs-module-2.0" ];
-  };
-})
diff --git a/pkgs/top-level/pkg-config/pkg-config-data.json b/pkgs/top-level/pkg-config/pkg-config-data.json
index 94808884918f..96561fc7b7da 100644
--- a/pkgs/top-level/pkg-config/pkg-config-data.json
+++ b/pkgs/top-level/pkg-config/pkg-config-data.json
@@ -279,18 +279,6 @@
         "libgnome-keyring"
       ]
     },
-    "gnome-vfs-2.0": {
-      "attrPath": [
-        "gnome2",
-        "gnome_vfs"
-      ]
-    },
-    "gnome-vfs-module-2.0": {
-      "attrPath": [
-        "gnome2",
-        "gnome_vfs"
-      ]
-    },
     "gobject-2.0": {
       "attrPath": [
         "glib"
