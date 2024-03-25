From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-utils: fix cross-compilation
Date: Mon, 25 Mar 2024 21:49:50 +0000
Message-ID: <299023.patch.5d64447efd8f@nixpkgs.nixlore.dev>
In-Reply-To: <299023@nixpkgs.nixlore.dev>
References: <299023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299023/commits/5d64447efd8f7e655970da940168bf1fe13eac43
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/xdg-utils/default.nix | 32 ++++++++++++++++++++++++++--
 1 file changed, 30 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
index b9c286328a49..f46189a9153e 100644
--- a/pkgs/tools/X11/xdg-utils/default.nix
+++ b/pkgs/tools/X11/xdg-utils/default.nix
@@ -4,6 +4,7 @@
 # runtime deps
 , resholve, bash, coreutils, dbus, file, gawk, glib, gnugrep, gnused, jq, nettools, procmail, procps, xdg-user-dirs
 , perl, perlPackages
+, makeWrapper
 , mimiSupport ? false
 , withXdgOpenUsePortalPatch ? true }:
 
@@ -234,7 +235,9 @@ stdenv.mkDerivation rec {
   ];
 
   # just needed when built from git
-  nativeBuildInputs = [ libxslt docbook_xml_dtd_412 docbook_xml_dtd_43 docbook_xsl xmlto ];
+  nativeBuildInputs = [
+    libxslt docbook_xml_dtd_412 docbook_xml_dtd_43 docbook_xsl xmlto
+  ] ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) makeWrapper;
 
   # explicitly provide a runtime shell so patchShebangs is consistent across build platforms
   buildInputs = [ bash ];
@@ -243,7 +246,32 @@ stdenv.mkDerivation rec {
     cp ${mimisrc}/xdg-open $out/bin/xdg-open
   '';
 
-  preFixup = lib.concatStringsSep "\n" (map (resholve.phraseSolution "xdg-utils-resholved") solutions);
+  ## Cross-compiling with resholve is currently broken, so we just manually patch this in that case:
+  # https://github.com/abathur/resholve/issues/115
+  preFixup = lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform)
+    (lib.concatStringsSep "\n" (map (resholve.phraseSolution "xdg-utils-resholved") solutions));
+  postFixup = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
+    for bin in $out/bin/*; do
+      wrapProgram "$bin" \
+        --prefix PATH : ${lib.makeBinPath [
+          coreutils
+          dbus
+          file
+          gawk
+          glib.bin
+          gnugrep
+          gnused
+          jq
+          nettools
+          perl
+          perlPackages.FileMimeInfo
+          procmail
+          procps
+          xdg-user-dirs
+        ]}:${placeholder "out"}/bin \
+        --prefix PERL5LIB : ${with perlPackages; makePerlPath [ FileMimeInfo ]}
+    done
+  '';
 
   meta = with lib; {
     homepage = "https://www.freedesktop.org/wiki/Software/xdg-utils/";
