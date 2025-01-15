From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnumeric: fix cross build
Date: Wed, 15 Jan 2025 10:24:15 +0000
Message-ID: <374007.patch.a858b339e202@nixpkgs.nixlore.dev>
In-Reply-To: <374007@nixpkgs.nixlore.dev>
References: <374007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374007/commits/a858b339e20296199553a1daa86180d350178e8a
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnumeric/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/gn/gnumeric/package.nix b/pkgs/by-name/gn/gnumeric/package.nix
index f67aeb287241..90fd4bcab103 100644
--- a/pkgs/by-name/gn/gnumeric/package.nix
+++ b/pkgs/by-name/gn/gnumeric/package.nix
@@ -2,13 +2,17 @@
   lib,
   stdenv,
   fetchurl,
+  autoconf,
+  automake,
   pkg-config,
   intltool,
+  libxml2,
   perlPackages,
   goffice,
   gnome,
   adwaita-icon-theme,
   wrapGAppsHook3,
+  glib,
   gtk3,
   bison,
   python3Packages,
@@ -30,14 +34,20 @@ stdenv.mkDerivation rec {
   configureFlags = [ "--disable-component" ];
 
   nativeBuildInputs = [
+    autoconf
+    automake
     pkg-config
     intltool
     bison
     itstool
+    glib # glib-compile-resources
+    libxml2 # xmllint
+    python.pythonOnBuildForHost
     wrapGAppsHook3
   ];
 
   # ToDo: optional libgda, introspection?
+  # TODO: fix Perl plugin when cross-compiling
   buildInputs =
     [
       goffice
@@ -53,6 +63,11 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  postPatch = ''
+    substituteInPlace configure.ac \
+      --replace-fail 'GLIB_COMPILE_RESOURCES=' 'GLIB_COMPILE_RESOURCES="glib-compile-resources"#'
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = pname;
