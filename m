From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_01/34]_libxmlxx:_2.40.1_=E2=86=92_2.42.2?=
Date: Tue, 21 Nov 2023 21:30:12 +0000
Message-ID: <269060.patch.7c75709e3462@nixpkgs.nixlore.dev>
In-Reply-To: <269060@nixpkgs.nixlore.dev>
References: <269060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269060/commits/7c75709e34629e236a39d964a9fb90cfa180d626
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/libxmlplusplus/libxmlplusplus/blob/2.42.2/NEWS

- Uses Meson by default now, Perl not needed.
- Docs not installed since those are not part of the Meson-built tarball and building them would be pain.

Also clean up the expression:

- Add dev output.
- Format with nixpkgs-fmt.
- Use finalAttrs pattern.
- Update meta.website.
---
 .../libraries/libxmlxx/default.nix            | 45 ++++++++++++-------
 1 file changed, 28 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/libraries/libxmlxx/default.nix b/pkgs/development/libraries/libxmlxx/default.nix
index 9ec4090f60f0..3750479904c8 100644
--- a/pkgs/development/libraries/libxmlxx/default.nix
+++ b/pkgs/development/libraries/libxmlxx/default.nix
@@ -1,39 +1,50 @@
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
-  version = "2.40.1";
+  version = "2.42.2";
+
+  outputs = [ "out" "dev" ];
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "1sb3akryklvh2v6m6dihdnbpf1lkx441v972q9hlz1sq6bfspm2a";
+    url = "mirror://gnome/sources/libxml++/${lib.versions.majorMinor finalAttrs.version}/libxml++-${finalAttrs.version}.tar.xz";
+    hash = "sha256-pDOYf1TMHsqoSvJq8EemLfnohFdODWhuXdxvcEQcFSs=";
   };
 
-  configureFlags = [
-    # remove if library is updated
-    "CXXFLAGS=-std=c++11"
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
   ];
 
-  outputs = [ "out" "devdoc" ];
-
-  nativeBuildInputs = [ pkg-config perl ];
-
-  propagatedBuildInputs = [ libxml2 glibmm ];
+  propagatedBuildInputs = [
+    libxml2
+    glibmm
+  ];
 
   passthru = {
     updateScript = gnome.updateScript {
       attrPath = "libxmlxx";
-      packageName = pname;
+      packageName = "libxml++";
       versionPolicy = "odd-unstable";
       freeze = true;
     };
   };
 
   meta = with lib; {
-    homepage = "https://libxmlplusplus.sourceforge.net/";
+    homepage = "https://libxmlplusplus.github.io/libxmlplusplus/";
     description = "C++ wrapper for the libxml2 XML parser library";
     license = licenses.lgpl2Plus;
     platforms = platforms.unix;
     maintainers = with maintainers; [ ];
   };
-}
+})
