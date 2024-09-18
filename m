From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_5/6]_gedit:_47.0_=E2=86=92_48.0?=
Date: Wed, 18 Sep 2024 16:01:51 +0000
Message-ID: <342828.patch.ce8da7980164@nixpkgs.nixlore.dev>
In-Reply-To: <342828@nixpkgs.nixlore.dev>
References: <342828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342828/commits/ce8da7980164ba7ac7db37707475c775f768e256
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/World/gedit/gedit/-/compare/47.0...48.0

The snippets plugin is considered buggy and is disabled by default.
---
 .../editors/gedit/correct-gir-lib-path.patch  | 21 +++++++++++--------
 pkgs/applications/editors/gedit/default.nix   | 18 +++-------------
 2 files changed, 15 insertions(+), 24 deletions(-)

diff --git a/pkgs/applications/editors/gedit/correct-gir-lib-path.patch b/pkgs/applications/editors/gedit/correct-gir-lib-path.patch
index b3689e420669..324324376000 100644
--- a/pkgs/applications/editors/gedit/correct-gir-lib-path.patch
+++ b/pkgs/applications/editors/gedit/correct-gir-lib-path.patch
@@ -1,13 +1,16 @@
 diff --git a/gedit/meson.build b/gedit/meson.build
-index a8683e61a..fc48669f7 100644
+index bc689e5..e3b90d8 100644
 --- a/gedit/meson.build
 +++ b/gedit/meson.build
-@@ -191,7 +191,7 @@ libgedit_shared_lib = shared_library(
-   c_args: libgedit_c_args,
-   link_args: libgedit_link_args,
-   install: true,
--  install_dir: get_option('libdir') / 'gedit',
-+  install_dir: get_option('prefix') / get_option('libdir') / 'gedit',
- )
+@@ -165,9 +165,9 @@ libgedit_private_headers += 'gedit-enum-types-private.h'
+ subdir('resources')
  
- # GObject Introspection
+ if host_machine.system() == 'windows'
+-  libgedit_shared_lib_install_dir = get_option('libdir')
++  libgedit_shared_lib_install_dir = get_option('prefix') / get_option('libdir')
+ else
+-  libgedit_shared_lib_install_dir = get_option('libdir') / 'gedit'
++  libgedit_shared_lib_install_dir = get_option('prefix') / get_option('libdir') / 'gedit'
+ endif
+ 
+ libgedit_shared_lib = shared_library(
diff --git a/pkgs/applications/editors/gedit/default.nix b/pkgs/applications/editors/gedit/default.nix
index c3fc6fae2dcf..7a7d05df52e8 100644
--- a/pkgs/applications/editors/gedit/default.nix
+++ b/pkgs/applications/editors/gedit/default.nix
@@ -4,7 +4,6 @@
 , mesonEmulatorHook
 , fetchurl
 , python3
-, python3Packages
 , pkg-config
 , gtk3
 , gtk-mac-integration
@@ -30,13 +29,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gedit";
-  version = "47.0";
+  version = "48.0";
 
   outputs = [ "out" "devdoc" ];
 
   src = fetchurl {
     url = "mirror://gnome/sources/gedit/${lib.versions.major version}/gedit-${version}.tar.xz";
-    sha256 = "+kpZfjTHbUrJFDG1rm4ZHJbGsK8XAuCJmrNRme36G/o=";
+    sha256 = "/g/vm3sHmRINuGrok6BgA2oTRFNS3tkWm6so04rPDoA=";
   };
 
   patches = [
@@ -54,7 +53,6 @@ stdenv.mkDerivation rec {
     perl
     pkg-config
     python3
-    python3Packages.wrapPython
     vala
     wrapGAppsHook3
     gtk-doc
@@ -87,16 +85,6 @@ stdenv.mkDerivation rec {
   # Reliably fails to generate gedit-file-browser-enum-types.h in time
   enableParallelBuilding = false;
 
-  pythonPath = with python3Packages; [
-    # https://github.com/NixOS/nixpkgs/issues/298716
-    pycairo
-  ];
-
-  postFixup = ''
-    buildPythonPath "$pythonPath"
-    patchPythonScript $out/lib/gedit/plugins/snippets/document.py
-  '';
-
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "gedit";
@@ -104,7 +92,7 @@ stdenv.mkDerivation rec {
   };
 
   meta = with lib; {
-    homepage = "https://gedit-technology.github.io/apps/gedit/";
+    homepage = "https://gitlab.gnome.org/World/gedit/gedit";
     description = "Former GNOME text editor";
     maintainers = with maintainers; [ bobby285271 ];
     license = licenses.gpl2Plus;
