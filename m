From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_02/34]_libxmlxx3:_3.0.1_=E2=86=92_3.2.4?=
Date: Tue, 21 Nov 2023 21:30:13 +0000
Message-ID: <269060.patch.89119df97382@nixpkgs.nixlore.dev>
In-Reply-To: <269060@nixpkgs.nixlore.dev>
References: <269060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269060/commits/89119df973827a8e0ba5e39c10f400819e300611
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/libxmlplusplus/libxmlplusplus/blob/3.2.4/NEWS

- Uses Meson by default now, Perl not needed.
- Docs not installed since those are not part of the Meson-built tarball and building them would be pain.

Also clean up the expression:

- Format with nixpkgs-fmt.
- Use finalAttrs pattern.
- Update meta.website.
- Propagate glibmm, since it is in Requires section of the pkg-config. The dependency will be dropped completely in libxml++ 5.x.
---
 pkgs/development/libraries/libxmlxx/v3.nix | 49 +++++++++++++---------
 1 file changed, 29 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/libraries/libxmlxx/v3.nix b/pkgs/development/libraries/libxmlxx/v3.nix
index 02c990ae3547..eba01b9ec92f 100644
--- a/pkgs/development/libraries/libxmlxx/v3.nix
+++ b/pkgs/development/libraries/libxmlxx/v3.nix
@@ -1,41 +1,50 @@
-{ lib, stdenv, fetchurl, pkg-config, libxml2, glibmm, perl, gnome }:
-
-stdenv.mkDerivation rec {
+{ lib
+, stdenv
+, fetchurl
+, pkg-config
+, libxml2
+, glibmm
+, meson
+, ninja
+, gnome
+}:
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "libxml++";
-  version = "3.0.1";
+  version = "3.2.4";
+
+  outputs = [ "out" "dev" ];
 
   src = fetchurl {
-    url = "mirror://gnome/sources/libxml++/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "19kik79fmg61nv0by0a5f9wchrcfjwzvih4v2waw01hqflhqvp0r";
+    url = "mirror://gnome/sources/libxml++/${lib.versions.majorMinor finalAttrs.version}/libxml++-${finalAttrs.version}.tar.xz";
+    hash = "sha256-ulP16spFt59OwbOyi8gTb84mhzzTjy44HZNVKJ5DJAU=";
   };
 
-  outputs = [ "out" "dev" "doc" "devdoc" ];
-
-  nativeBuildInputs = [ pkg-config perl ];
-
-  buildInputs = [ glibmm ];
-
-  propagatedBuildInputs = [ libxml2 ];
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+  ];
 
-  postFixup = ''
-    substituteInPlace $dev/lib/pkgconfig/libxml++-3.0.pc \
-      --replace 'docdir=''${datarootdir}' "docdir=$doc/share"
-  '';
+  propagatedBuildInputs = [
+    libxml2
+    glibmm
+  ];
 
   passthru = {
     updateScript = gnome.updateScript {
       attrPath = "libxmlxx3";
-      packageName = pname;
+      packageName = "libxml++";
       versionPolicy = "odd-unstable";
       freeze = true;
     };
   };
 
   meta = with lib; {
-    homepage = "https://libxmlplusplus.sourceforge.net/";
+    homepage = "https://libxmlplusplus.github.io/libxmlplusplus/";
     description = "C++ wrapper for the libxml2 XML parser library, version 3";
     license = licenses.lgpl2Plus;
     platforms = platforms.unix;
     maintainers = with maintainers; [ loskutov ];
   };
-}
+})
