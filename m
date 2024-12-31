From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] xfce.xfce4-windowck-plugin: 0.5.1 -> 0.5.2
Date: Tue, 31 Dec 2024 14:49:58 +0000
Message-ID: <369692.patch.d3ebeea249dc@nixpkgs.nixlore.dev>
In-Reply-To: <369692@nixpkgs.nixlore.dev>
References: <369692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369692/commits/d3ebeea249dc4b82edd0cf734f714ea531b1e32a
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/panel-plugins/xfce4-windowck-plugin/-/compare/xfce4-windowck-plugin-0.5.1...xfce4-windowck-plugin-0.5.2
---
 .../xfce4-windowck-plugin/default.nix              | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-windowck-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-windowck-plugin/default.nix
index 970ad85a4199..d3ee36b6effb 100644
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-windowck-plugin/default.nix
+++ b/pkgs/desktops/xfce/panel-plugins/xfce4-windowck-plugin/default.nix
@@ -2,10 +2,13 @@
   stdenv,
   lib,
   fetchurl,
-  intltool,
+  gettext,
   pkg-config,
+  glib,
+  gtk3,
   libwnck,
   libxfce4ui,
+  libxfce4util,
   xfce4-panel,
   xfconf,
   gitUpdater,
@@ -13,22 +16,25 @@
 
 stdenv.mkDerivation rec {
   pname = "xfce4-windowck-plugin";
-  version = "0.5.1";
+  version = "0.5.2";
 
   src = fetchurl {
     # Use dist tarballs to avoid pulling extra deps and generating images ourselves.
     url = "mirror://xfce/src/panel-plugins/xfce4-windowck-plugin/${lib.versions.majorMinor version}/xfce4-windowck-plugin-${version}.tar.bz2";
-    sha256 = "sha256-p4FEi3gemE072lmw2qsNGE1M7CJSMW9zcKxKmO/kgfQ=";
+    sha256 = "sha256-3E7V3JS9Bd5UlUQfDKuyYKs+H2ziex+skuN/kJwM/go=";
   };
 
   nativeBuildInputs = [
-    intltool
+    gettext
     pkg-config
   ];
 
   buildInputs = [
+    glib
+    gtk3
     libwnck
     libxfce4ui
+    libxfce4util
     xfce4-panel
     xfconf
   ];
