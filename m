From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_6/9]_gtk-vnc:_1.3.1_=E2=86=92_1.4.0?=
Date: Wed, 08 Jan 2025 09:36:50 +0000
Message-ID: <372080.patch.5aff3b0a8902@nixpkgs.nixlore.dev>
In-Reply-To: <372080@nixpkgs.nixlore.dev>
References: <372080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372080/commits/5aff3b0a890288e24f19c53ac8abecdda3c161d8
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gtk-vnc/-/compare/v1.3.1...1.4.0
---
 pkgs/by-name/gt/gtk-vnc/package.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gt/gtk-vnc/package.nix b/pkgs/by-name/gt/gtk-vnc/package.nix
index c459a6b4030e..d50ef04a53fa 100644
--- a/pkgs/by-name/gt/gtk-vnc/package.nix
+++ b/pkgs/by-name/gt/gtk-vnc/package.nix
@@ -12,12 +12,13 @@
   cyrus_sasl,
   pulseaudioSupport ? stdenv.hostPlatform.isLinux,
   libpulseaudio,
-  libgcrypt,
+  gmp,
   gtk3,
   vala,
   gettext,
   perl,
   python3,
+  gi-docgen,
   gnome,
   gdk-pixbuf,
   zlib,
@@ -25,18 +26,19 @@
 
 stdenv.mkDerivation rec {
   pname = "gtk-vnc";
-  version = "1.3.1";
+  version = "1.4.0";
 
   outputs = [
     "out"
     "bin"
     "man"
     "dev"
+    "devdoc"
   ];
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "USdjrE4FWdAVi2aCyl3Ro71jPwgvXkNJ1xWOa1+A8c4=";
+    url = "mirror://gnome/sources/gtk-vnc/${lib.versions.majorMinor version}/gtk-vnc-${version}.tar.xz";
+    sha256 = "G+ZMTkdgxSs+wzBnKQ0e+kCtTOyrbGc4E4BOPFWdloM=";
   };
 
   nativeBuildInputs = [
@@ -48,6 +50,7 @@ stdenv.mkDerivation rec {
     gettext
     perl # for pod2man
     python3
+    gi-docgen
   ];
 
   buildInputs =
@@ -57,7 +60,7 @@ stdenv.mkDerivation rec {
       gdk-pixbuf
       zlib
       glib
-      libgcrypt
+      gmp
       cyrus_sasl
       gtk3
     ]
@@ -69,9 +72,14 @@ stdenv.mkDerivation rec {
     "-Dpulseaudio=disabled"
   ];
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
+      packageName = "gtk-vnc";
       versionPolicy = "none";
     };
   };
