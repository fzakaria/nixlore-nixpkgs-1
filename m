From: "lukts30" <llukas21307@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] libguestfs: build appliance daemon (guestfsd)
Date: Thu, 17 Oct 2024 18:29:00 +0000
Message-ID: <349339.patch.3eb0e27d7a25@nixpkgs.nixlore.dev>
In-Reply-To: <349339@nixpkgs.nixlore.dev>
References: <349339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349339/commits/3eb0e27d7a250be860af775042e15cd8b38e576d
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libguestfs/package.nix | 27 +++++++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libguestfs/package.nix b/pkgs/by-name/li/libguestfs/package.nix
index 33ed25d6d52f..ae369c1d314a 100644
--- a/pkgs/by-name/li/libguestfs/package.nix
+++ b/pkgs/by-name/li/libguestfs/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   autoreconfHook,
   makeWrapper,
+  removeReferencesTo,
   libxcrypt,
   ncurses,
   cpio,
@@ -20,7 +21,7 @@
   libcap,
   libcap_ng,
   libconfig,
-  systemd,
+  systemdLibs,
   fuse,
   yajl,
   libvirt,
@@ -61,6 +62,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs =
     [
       autoreconfHook
+      removeReferencesTo
       bison
       cdrkit
       cpio
@@ -94,7 +96,7 @@ stdenv.mkDerivation rec {
       libcap
       libcap_ng
       libconfig
-      systemd
+      systemdLibs
       fuse
       yajl
       libvirt
@@ -114,6 +116,10 @@ stdenv.mkDerivation rec {
       gettext-stub
       ounit
     ])
+    ++ [
+      ocamlPackages'.augeas
+      (hivex.override { ocamlPackages = ocamlPackages'; })
+    ]
     ++ lib.optional javaSupport jdk;
 
   prePatch = ''
@@ -129,9 +135,14 @@ stdenv.mkDerivation rec {
     patchShebangs .
   '';
   configureFlags = [
+    "--enable-daemon"
+    "--enable-install-daemon"
     "--disable-appliance"
-    "--disable-daemon"
     "--with-distro=NixOS"
+    "--disable-perl" # build broken since 1.53.x
+    "--with-readline"
+    "CPPFLAGS=-I${lib.getDev libxml2}/include/libxml2"
+    "INSTALL_OCAMLLIB=${placeholder "out"}/lib/ocaml"
     "--with-guestfs-path=${placeholder "out"}/lib/guestfs"
   ] ++ lib.optionals (!javaSupport) [ "--without-java" ];
   patches = [ ./libguestfs-syms.patch ];
@@ -141,7 +152,17 @@ stdenv.mkDerivation rec {
   installFlags = [ "REALLY_INSTALL=yes" ];
   enableParallelBuilding = true;
 
+  outputs = [
+    "out"
+    "guestfsd"
+  ];
+
   postInstall = ''
+    # move guestfsd (the component running in the appliance) to a separate output
+    mkdir -p $guestfsd/bin
+    mv $out/sbin/guestfsd $guestfsd/bin/guestfsd
+    remove-references-to -t $out $guestfsd/bin/guestfsd
+
     mv "$out/lib/ocaml/guestfs" "$OCAMLFIND_DESTDIR/guestfs"
     for bin in $out/bin/*; do
       wrapProgram "$bin" \
