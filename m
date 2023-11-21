From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_082/100]_libcloudproviders:_0.3.1_=E2=86=92_0.3.4?=
Date: Tue, 21 Nov 2023 19:51:10 +0000
Message-ID: <269032.patch.6e91958614f4@nixpkgs.nixlore.dev>
In-Reply-To: <269032@nixpkgs.nixlore.dev>
References: <269032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269032/commits/6e91958614f4ba8d67791448f2a4f7ef5bea853d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/World/libcloudproviders/-/compare/0.3.1...0.3.4

- A new way to register providers using .desktop files:
  https://gitlab.gnome.org/World/libcloudproviders/-/commit/6e839d09b10225a05c8db52a9d0acea80299dc2a

  As before, this is done by monitoring `XDG_DATA_DIRS`.
  We just need to link `share/applications` in addition to `share/cloud-providers`,
  which is already the case for most DEs.

Changelog-reviewed-by: Bobby Rong <rjl931189261@126.com>
Changelog-reviewed-by: Jan Tojnar <jtojnar@gmail.com>
---
 .../libraries/libcloudproviders/default.nix   | 27 ++++++++++++++++---
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/libcloudproviders/default.nix b/pkgs/development/libraries/libcloudproviders/default.nix
index 41a51f001451..c85ae6d150e4 100644
--- a/pkgs/development/libraries/libcloudproviders/default.nix
+++ b/pkgs/development/libraries/libcloudproviders/default.nix
@@ -1,14 +1,27 @@
-{ lib, stdenv, fetchurl, meson, ninja, pkg-config, gobject-introspection, vala, gtk-doc, docbook_xsl, glib, mesonEmulatorHook }:
+{ stdenv
+, lib
+, fetchurl
+, meson
+, ninja
+, pkg-config
+, gobject-introspection
+, vala
+, gtk-doc
+, docbook_xsl
+, glib
+, mesonEmulatorHook
+, gnome
+}:
 
 # TODO: Add installed tests once https://gitlab.gnome.org/World/libcloudproviders/issues/4 is fixed
 
 stdenv.mkDerivation rec {
   pname = "libcloudproviders";
-  version = "0.3.1";
+  version = "0.3.4";
 
   src = fetchurl {
-    url = "https://gitlab.gnome.org/World/${pname}/repository/archive.tar.gz?ref=${version}";
-    sha256 = "0zazjhj3xbwxyzi2b2aws7qdnwn092zg9yrk9v3wd19m3mxq5na3";
+    url = "mirror://gnome/sources/libcloudproviders/${lib.versions.majorMinor version}/libcloudproviders-${version}.tar.xz";
+    sha256 = "49cWDD5F/jIWwHx5iLtPyBOXwy0fxhE68O3+hjIDn2U=";
   };
 
   outputs = [ "out" "dev" "devdoc" ];
@@ -32,6 +45,12 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ glib ];
 
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "libcloudproviders";
+    };
+  };
+
   meta = with lib; {
     description = "DBus API that allows cloud storage sync clients to expose their services";
     homepage = "https://gitlab.gnome.org/World/libcloudproviders";
