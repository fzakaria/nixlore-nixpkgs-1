From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_039/100]_pango:_1.50.14_=E2=86=92_1.51.0?=
Date: Tue, 21 Nov 2023 19:50:27 +0000
Message-ID: <269032.patch.93e0c42c778b@nixpkgs.nixlore.dev>
In-Reply-To: <269032@nixpkgs.nixlore.dev>
References: <269032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269032/commits/93e0c42c778ba49ebe6a31a56a97af626546e054
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/pango/-/compare/1.50.14...1.51.1

Possible wrong tag:

https://gitlab.gnome.org/GNOME/pango/-/issues/760

Also dropped unneeded substituteInPlace (not related to this bump):

https://github.com/GNOME/pango/commit/cc9072ad21c20d6ce7b0313e8d301fb5d5faab18

Some usage of cairo DWrite are introduced here (which needs 1.17.8), but they
are for Windows so far.

Changelog-reviewed-by: Bobby Rong <rjl931189261@126.com>
Changelog-reviewed-by: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/development/libraries/pango/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
index 3d866a922954..43f2eae80935 100644
--- a/pkgs/development/libraries/pango/default.nix
+++ b/pkgs/development/libraries/pango/default.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation rec {
   pname = "pango";
-  version = "1.50.14";
+  version = "1.51.0";
 
   outputs = [ "bin" "out" "dev" ] ++ lib.optional withIntrospection "devdoc";
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "HWfyBb/DGMJ6Kc/ftoKFaN9WZ5XfDLUdIYnN5/LVgeg=";
+    sha256 = "dO/BCa5vkDu+avd+qirGCUuO4kWi4j8TKnqPCGLRqfU=";
   };
 
   depsBuildBuild = [
@@ -80,9 +80,6 @@ stdenv.mkDerivation rec {
   # it should be a build-time dep for build
   # TODO: send upstream
   postPatch = ''
-    substituteInPlace meson.build \
-      --replace "dependency('gi-docgen', ver" "dependency('gi-docgen', native:true, ver"
-
     substituteInPlace docs/meson.build \
       --replace "'gi-docgen', req" "'gi-docgen', native:true, req"
   '';
