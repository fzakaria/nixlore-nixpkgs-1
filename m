From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] byzanz: remove
Date: Mon, 21 Oct 2024 07:17:34 +0000
Message-ID: <350164.patch.7e542e0970e6@nixpkgs.nixlore.dev>
In-Reply-To: <350164@nixpkgs.nixlore.dev>
References: <350164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350164/commits/7e542e0970e6982a8333d3b10b4652ce93c53839
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/byzanz/add-amflags.patch            | 12 ----
 pkgs/applications/video/byzanz/default.nix    | 64 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 4 files changed, 1 insertion(+), 78 deletions(-)
 delete mode 100644 pkgs/applications/video/byzanz/add-amflags.patch
 delete mode 100644 pkgs/applications/video/byzanz/default.nix

diff --git a/pkgs/applications/video/byzanz/add-amflags.patch b/pkgs/applications/video/byzanz/add-amflags.patch
deleted file mode 100644
index aeaa195798a4..000000000000
--- a/pkgs/applications/video/byzanz/add-amflags.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/Makefile.am b/Makefile.am
-index 6eedb51..7b54313 100644
---- a/Makefile.am
-+++ b/Makefile.am
-@@ -1,5 +1,7 @@
- SUBDIRS = macros data gifenc src po
- 
-+ACLOCAL_AMFLAGS = -I macros
-+
- EXTRA_DIST = \
- 	MAINTAINERS \
- 	depcomp \
diff --git a/pkgs/applications/video/byzanz/default.nix b/pkgs/applications/video/byzanz/default.nix
deleted file mode 100644
index a19f03727023..000000000000
--- a/pkgs/applications/video/byzanz/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{ lib, stdenv
-, fetchgit
-, wrapGAppsHook3
-, cairo
-, glib
-, gnome-common
-, gst_all_1
-, gtk3
-, intltool
-, libtool
-, pkg-config
-, which
-, xorg
-}:
-
-stdenv.mkDerivation {
-  pname = "byzanz";
-  version = "unstable-2016-03-12";
-
-  src = fetchgit {
-    url = "https://gitlab.gnome.org/Archive/byzanz";
-    rev = "81235d235d12c9687897f7fc6ec0de1feaed6623";
-    hash = "sha256-3DUwXCPBAmeCRlDkiPUgwNyBa6bCvC/TLguMCK3bo4E=";
-  };
-
-  patches = [ ./add-amflags.patch ];
-
-  preBuild = ''
-    ./autogen.sh --prefix=$out
-  '';
-
-  env.NIX_CFLAGS_COMPILE = builtins.concatStringsSep " " [
-    "-Wno-error=deprecated-declarations"
-    "-Wno-error=incompatible-pointer-types"
-  ];
-
-  nativeBuildInputs = [ pkg-config intltool ];
-  buildInputs = [
-    which
-    gnome-common
-    glib
-    libtool
-    cairo
-    gtk3
-    xorg.xwininfo
-    xorg.libXdamage
-  ] ++ (with gst_all_1; [
-    gstreamer
-    gst-plugins-base
-    gst-plugins-bad
-    gst-plugins-good
-    gst-plugins-ugly
-    gst-libav
-    wrapGAppsHook3
-  ]);
-
-  meta = with lib; {
-    description = "Tool to record a running X desktop to an animation suitable for presentation in a web browser";
-    homepage = "https://github.com/GNOME/byzanz";
-    license = licenses.gpl3;
-    platforms = platforms.linux;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index fad47d137f0f..0f11bd942beb 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -213,6 +213,7 @@ mapAliases {
   bitwarden_rs-sqlite = vaultwarden-sqlite;
   bitwarden_rs-vault = vaultwarden-vault;
 
+  byzanz = throw "'byzanz' has been removed, upstream archived. 'ffmpeg' can be used instead, see https://trac.ffmpeg.org/wiki/Capture/Desktop"; # Added 2024-10-21
 
 
   ### C ###
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 85dc76a96bfc..eb23fd62d4e1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6140,8 +6140,6 @@ with pkgs;
 
   buku = callPackage ../applications/misc/buku { };
 
-  byzanz = callPackage ../applications/video/byzanz { };
-
   anydesk = callPackage ../applications/networking/remote/anydesk { };
 
   anystyle-cli = callPackage ../tools/misc/anystyle-cli { };
