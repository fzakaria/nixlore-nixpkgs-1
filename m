From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Avoid top-level `with ...;` in pkgs/development/lisp-modules-new-obsolete/ql.nix
Date: Tue, 26 Mar 2024 16:21:28 +0000
Message-ID: <299241.patch.60ebb1a450f8@nixpkgs.nixlore.dev>
In-Reply-To: <299241@nixpkgs.nixlore.dev>
References: <299241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299241/commits/60ebb1a450f8fd3d9ba93df7fa1fc86960ca3bd4
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lisp-modules-new-obsolete/ql.nix          | 110 +++++++++---------
 1 file changed, 53 insertions(+), 57 deletions(-)

diff --git a/pkgs/development/lisp-modules-new-obsolete/ql.nix b/pkgs/development/lisp-modules-new-obsolete/ql.nix
index da76d8dd5775..f33fb1f97df5 100644
--- a/pkgs/development/lisp-modules-new-obsolete/ql.nix
+++ b/pkgs/development/lisp-modules-new-obsolete/ql.nix
@@ -1,22 +1,18 @@
 { pkgs, build-asdf-system, fixup ? pkgs.lib.id, ... }:
 
-with pkgs;
-with lib;
-with lib.lists;
-with lib.strings;
-
 let
+  inherit (pkgs) lib;
 
   # FIXME: automatically add nativeLibs based on conditions signalled
 
   # Try to keep this list sorted
   extras = {
     cffi-libffi = pkg: {
-      nativeBuildInputs = [ libffi ];
-      nativeLibs = [ libffi ];
+      nativeBuildInputs = [ pkgs.libffi ];
+      nativeLibs = [ pkgs.libffi ];
     };
     "cl+ssl" = pkg: {
-      nativeLibs = [ openssl_1_1 ];
+      nativeLibs = [ pkgs.openssl_1_1 ];
     };
     "cl-ana.hdf-cffi" = pkg: {
       nativeBuildInputs = [ pkgs.hdf5 ];
@@ -24,76 +20,76 @@ let
       NIX_LDFLAGS = [ "-lhdf5" ];
     };
     cl-async-ssl = pkg: {
-      nativeLibs = [ openssl_1_1 ];
+      nativeLibs = [ pkgs.openssl_1_1 ];
     };
     cl-cffi-gtk-glib = pkg: {
-      nativeLibs = [ glib ];
+      nativeLibs = [ pkgs.glib ];
     };
     cl-cffi-gtk-cairo = pkg: {
-      nativeLibs = [ cairo ];
+      nativeLibs = [ pkgs.cairo ];
     };
     cl-cffi-gtk-gdk = pkg: {
-      nativeLibs = [ gtk3 ];
+      nativeLibs = [ pkgs.gtk3 ];
     };
     cl-cffi-gtk-gdk-pixbuf = pkg: {
-      nativeLibs = [ gdk-pixbuf ];
+      nativeLibs = [ pkgs.gdk-pixbuf ];
     };
     cl-cffi-gtk-pango = pkg: {
-      nativeLibs = [ pango ];
+      nativeLibs = [ pkgs.pango ];
     };
     cl-cairo2 = pkg: {
-      nativeLibs = [ cairo ];
+      nativeLibs = [ pkgs.cairo ];
     };
     cl-cairo2-xlib = pkg: {
-      nativeLibs = [ gtk2-x11 ];
+      nativeLibs = [ pkgs.gtk2-x11 ];
     };
     cl-devil = pkg: {
       nativeBuildInputs = [ pkgs.libdevil ];
       nativeLibs = [ pkgs.libdevil ];
     };
     cl-freeimage = pkg: {
-      nativeLibs = [ freeimage ];
+      nativeLibs = [ pkgs.freeimage ];
     };
     cl-freetype2 = pkg: {
-      nativeLibs = [ freetype ];
-      nativeBuildInputs = [ freetype ];
+      nativeLibs = [ pkgs.freetype ];
+      nativeBuildInputs = [ pkgs.freetype ];
       patches = [ ./patches/cl-freetype2-fix-grovel-includes.patch ];
     };
     cl-glfw = pkg: {
-      nativeLibs = [ glfw ];
+      nativeLibs = [ pkgs.glfw ];
     };
     cl-glfw-opengl-core = pkg: {
-      nativeLibs = [ libGL ];
+      nativeLibs = [ pkgs.libGL ];
     };
     cl-glfw3 = pkg: {
-      nativeLibs = [ glfw ];
+      nativeLibs = [ pkgs.glfw ];
     };
     cl-glu = pkg: {
-      nativeLibs = [ libGLU ];
+      nativeLibs = [ pkgs.libGLU ];
     };
     cl-glut = pkg: {
-      nativeLibs = [ freeglut ];
+      nativeLibs = [ pkgs.freeglut ];
     };
     cl-gobject-introspection = pkg: {
-      nativeLibs = [ glib gobject-introspection ];
+      nativeLibs = [ pkgs.glib pkgs.gobject-introspection ];
     };
     cl-gtk2-gdk = pkg: {
-      nativeLibs = [ gtk2-x11 ];
+      nativeLibs = [ pkgs.gtk2-x11 ];
     };
     cl-gtk2-glib = pkg: {
-      nativeLibs = [ glib ];
+      nativeLibs = [ pkgs.glib ];
     };
     cl-gtk2-pango = pkg: {
-      nativeLibs = [ pango ];
+      nativeLibs = [ pkgs.pango ];
     };
     cl-liballegro = pkg: {
       # build doesnt fail without this, but fails on runtime
       # weird...
-      nativeLibs = [ allegro5 ];
+      nativeLibs = [ pkgs.allegro5 ];
     };
     cl-libuv = pkg: {
-      nativeBuildInputs = [ libuv ];
-      nativeLibs = [ libuv ];
+      nativeBuildInputs = [ pkgs.libuv ];
+      nativeLibs = [ pkgs.libuv ];
     };
     cl-libxml2 = pkg: {
       nativeLibs = [ pkgs.libxml2 ];
@@ -102,11 +98,11 @@ let
       nativeLibs = [ pkgs.libyaml ];
     };
     cl-mysql = pkg: {
-      nativeLibs = [ mariadb.client ];
+      nativeLibs = [ pkgs.mariadb.client ];
     };
     cl-ode = pkg: {
       nativeLibs = let
-        ode' = ode.overrideAttrs (o: {
+        ode' = pkgs.ode.overrideAttrs (o: {
           configureFlags = [
             "--enable-shared"
             "--enable-double-precision"
@@ -115,24 +111,24 @@ let
       in [ ode' ];
     };
     cl-opengl = pkg: {
-      nativeLibs = [ libGL ];
+      nativeLibs = [ pkgs.libGL ];
     };
     cl-pango = pkg: {
-      nativeLibs = [ pango ];
+      nativeLibs = [ pkgs.pango ];
     };
     cl-rabbit = pkg: {
-      nativeBuildInputs = [ rabbitmq-c ];
-      nativeLibs = [ rabbitmq-c ];
+      nativeBuildInputs = [ pkgs.rabbitmq-c ];
+      nativeLibs = [ pkgs.rabbitmq-c ];
     };
     cl-rdkafka = pkg: {
-      nativeBuildInputs = [ rdkafka ];
-      nativeLibs = [ rdkafka ];
+      nativeBuildInputs = [ pkgs.rdkafka ];
+      nativeLibs = [ pkgs.rdkafka ];
     };
     cl-readline = pkg: {
       nativeLibs = [ pkgs.readline ];
     };
     cl-rsvg2 = pkg: {
-      nativeLibs = [ librsvg ];
+      nativeLibs = [ pkgs.librsvg ];
     };
     "cl-sat.glucose" = pkg: {
       propagatedBuildInputs = [ pkgs.glucose ];
@@ -143,41 +139,41 @@ let
       propagatedBuildInputs = [ pkgs.minisat ];
     };
     cl-webkit2 = pkg: {
-      nativeLibs = [ webkitgtk ];
+      nativeLibs = [ pkgs.webkitgtk ];
     };
     classimp = pkg: {
-      nativeLibs = [ assimp ];
+      nativeLibs = [ pkgs.assimp ];
       meta.broken = true; # Requires assimp ≤ 5.0.x.
     };
     clsql-postgresql = pkg: {
-      nativeLibs = [ postgresql.lib ];
+      nativeLibs = [ pkgs.postgresql.lib ];
     };
     clsql-sqlite3 = pkg: {
-      nativeLibs = [ sqlite ];
+      nativeLibs = [ pkgs.sqlite ];
     };
     dbd-mysql = pkg: {
-      nativeLibs = [ mariadb.client ];
+      nativeLibs = [ pkgs.mariadb.client ];
     };
     gsll = pkg: {
       nativeBuildInputs = [ pkgs.gsl ];
       nativeLibs = [ pkgs.gsl ];
     };
     iolib = pkg: {
-      nativeBuildInputs = [ libfixposix ];
-      nativeLibs = [ libfixposix ];
+      nativeBuildInputs = [ pkgs.libfixposix ];
+      nativeLibs = [ pkgs.libfixposix ];
       systems = [ "iolib" "iolib/os" "iolib/pathnames" ];
     };
     lev = pkg: {
-      nativeLibs = [ libev ];
+      nativeLibs = [ pkgs.libev ];
     };
     lispbuilder-sdl-cffi = pkg: {
-      nativeLibs = [ SDL ];
+      nativeLibs = [ pkgs.SDL ];
     };
     lla = pkg: {
-      nativeLibs = [ openblas ];
+      nativeLibs = [ pkgs.openblas ];
     };
     mssql = pkg: {
-      nativeLibs = [ freetds ];
+      nativeLibs = [ pkgs.freetds ];
     };
     osicat = pkg: {
       LD_LIBRARY_PATH = "${pkg}/posix/";
@@ -203,16 +199,16 @@ let
       nativeLibs = [ pkgs.zeromq ];
     };
     sdl2 = pkg: {
-      nativeLibs = [ SDL2 ];
+      nativeLibs = [ pkgs.SDL2 ];
     };
     sqlite = pkg: {
-      nativeLibs = [ sqlite ];
+      nativeLibs = [ pkgs.sqlite ];
     };
     trivial-package-manager = pkg: {
       propagatedBuildInputs = [ pkgs.which ];
     };
     trivial-ssh-libssh2 = pkg: {
-      nativeLibs = [ libssh2 ];
+      nativeLibs = [ pkgs.libssh2 ];
     };
     zmq = pkg: {
       nativeBuildInputs = [ pkgs.zeromq ];
@@ -224,14 +220,14 @@ let
     lib.optionalAttrs (builtins.pathExists ./imported.nix)
       (import ./imported.nix { inherit (pkgs) runCommand fetchzip; pkgs = builtQlpkgs; });
 
-  builtQlpkgs = mapAttrs (n: v: build v) qlpkgs;
+  builtQlpkgs = lib.mapAttrs (n: v: build v) qlpkgs;
 
   build = pkg:
     let
       builtPkg = build-asdf-system pkg;
       withExtras = pkg //
-                   (optionalAttrs
-                     (hasAttr pkg.pname extras)
+                   (lib.optionalAttrs
+                     (lib.hasAttr pkg.pname extras)
                      (extras.${pkg.pname} builtPkg));
       fixedUp = fixup withExtras;
     in build-asdf-system fixedUp;
