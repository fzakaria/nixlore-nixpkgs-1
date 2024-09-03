From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] hwinfo: use more up-to-date pci.ids / usb.ids
Date: Tue, 03 Sep 2024 10:13:03 +0000
Message-ID: <339225.patch.28f75f3278f2@nixpkgs.nixlore.dev>
In-Reply-To: <339225@nixpkgs.nixlore.dev>
References: <339225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339225/commits/28f75f3278f2eeeca3e2550cff310a840a85ec1a
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

context: https://github.com/openSUSE/hwinfo/pull/144
---
 pkgs/by-name/hw/hwinfo/package.nix | 28 ++++++++++++++++++++++++----
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/hw/hwinfo/package.nix b/pkgs/by-name/hw/hwinfo/package.nix
index 646c246e4cc4..a034bf9b3773 100644
--- a/pkgs/by-name/hw/hwinfo/package.nix
+++ b/pkgs/by-name/hw/hwinfo/package.nix
@@ -14,6 +14,8 @@
   runCommand,
   validatePkgConfig,
   gitUpdater,
+  buildPackages,
+  perlPackages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,17 +32,21 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     flex
     validatePkgConfig
+    perl
+    perlPackages.XMLWriter
+    perlPackages.XMLParser
   ];
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
 
   buildInputs = [
     libuuid
     libx86emu
-    perl
   ];
 
   postPatch = ''
     # used by the build system
     echo ${finalAttrs.version} > VERSION
+
     # Replace /usr paths with Nix store paths
     substituteInPlace Makefile \
       --replace-fail "/sbin" "/bin" \
@@ -58,12 +64,26 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "/sbin/rmmod" "${kmod}/bin/rmmod" \
       --replace-fail "/usr/bin/udevinfo" "${systemdMinimal}/bin/udevinfo" \
       --replace-fail "/usr/bin/udevadm" "${systemdMinimal}/bin/udevadm"
+
   '';
 
-  makeFlags = [
-    "LIBDIR=/lib"
-  ];
+  # The pci/usb ids in hwinfo are ancient. We can get a more up-to-date list simply by copying from systemd
+  preBuild = ''
+    # since we don't have .git, we cannot run this.
+    rm git2log
+    pushd src/ids
+    cp ${systemdMinimal.src}/hwdb.d/pci.ids src/pci
+    cp ${systemdMinimal.src}/hwdb.d/usb.ids src/usb
+    # taken from https://github.com/openSUSE/hwinfo/blob/c87f449f1d4882c71b0a1e6dc80638224a5baeed/src/ids/update_pci_usb
+    perl -pi -e 'undef $_ if /^C\s/..1' src/usb
+    perl ./convert_hd src/pci
+    perl ./convert_hd src/usb
+
+    make check_hd CC=$CC_FOR_BUILD
+    popd
+  '';
 
+  makeFlags = [ "LIBDIR=/lib" ];
   installFlags = [ "DESTDIR=$(out)" ];
 
   passthru = {
