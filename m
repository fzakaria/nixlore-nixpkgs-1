From: "Eric Helgeson" <erichelgeson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netatalk: 4.2.0 -> 4.2.3
Date: Tue, 15 Apr 2025 02:23:19 +0000
Message-ID: <398742.patch.82c87ea0c7a1@nixpkgs.nixlore.dev>
In-Reply-To: <398742@nixpkgs.nixlore.dev>
References: <398742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398742/commits/82c87ea0c7a1d707394de8ad81d3ef72025ff62a
X-GitHub-Login: erichelgeson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0000-no-install-under-usr-cupsd.patch     | 29 -------------------
 .../0001-no-install-under-var-CNID.patch      | 13 ---------
 pkgs/by-name/ne/netatalk/package.nix          | 25 ++++++----------
 3 files changed, 9 insertions(+), 58 deletions(-)
 delete mode 100644 pkgs/by-name/ne/netatalk/0000-no-install-under-usr-cupsd.patch
 delete mode 100644 pkgs/by-name/ne/netatalk/0001-no-install-under-var-CNID.patch

diff --git a/pkgs/by-name/ne/netatalk/0000-no-install-under-usr-cupsd.patch b/pkgs/by-name/ne/netatalk/0000-no-install-under-usr-cupsd.patch
deleted file mode 100644
index aa816565c03e..000000000000
--- a/pkgs/by-name/ne/netatalk/0000-no-install-under-usr-cupsd.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-diff --git a/config/meson.build b/config/meson.build
-index 4d750dba..f6bd6e6e 100644
---- a/config/meson.build
-+++ b/config/meson.build
-@@ -55,15 +55,15 @@ elif host_os in ['linux']
-     cups_libdir = '/usr/lib'
- endif
- 
--if have_appletalk and have_cups and cups_libdir != ''
--    configure_file(
--        input: 'pap.in',
--        output: 'pap',
--        configuration: cdata,
--        install: true,
--        install_dir: cups_libdir / 'cups/backend',
--    )
--endif
-+#if have_appletalk and have_cups and cups_libdir != ''
-+#    configure_file(
-+#        input: 'pap.in',
-+#        output: 'pap',
-+#        configuration: cdata,
-+#        install: true,
-+#        install_dir: cups_libdir / 'cups/backend',
-+#    )
-+#endif
- 
- foreach file : static_conf_files
-     if (
diff --git a/pkgs/by-name/ne/netatalk/0001-no-install-under-var-CNID.patch b/pkgs/by-name/ne/netatalk/0001-no-install-under-var-CNID.patch
deleted file mode 100644
index 740756d89ad6..000000000000
--- a/pkgs/by-name/ne/netatalk/0001-no-install-under-var-CNID.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/config/meson.build b/config/meson.build
-index 4d750dba..111389e7 100644
---- a/config/meson.build
-+++ b/config/meson.build
-@@ -89,7 +89,7 @@ if (
-     )
- endif
- 
--install_data('README', install_dir: localstatedir / 'netatalk/CNID')
-+# install_data('README', install_dir: localstatedir / 'netatalk/CNID')
- 
- if have_pam
-     subdir('pam')
diff --git a/pkgs/by-name/ne/netatalk/package.nix b/pkgs/by-name/ne/netatalk/package.nix
index 0558aa9649af..83de57d738fb 100644
--- a/pkgs/by-name/ne/netatalk/package.nix
+++ b/pkgs/by-name/ne/netatalk/package.nix
@@ -22,25 +22,19 @@
   openldap,
   glib,
   dbus,
-  docbook-xsl-nons,
-  cmark-gfm,
   iniparser,
+  pandoc,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "netatalk";
-  version = "4.2.0";
+  version = "4.2.3";
 
   src = fetchurl {
     url = "mirror://sourceforge/netatalk/netatalk/netatalk-${finalAttrs.version}.tar.xz";
-    hash = "sha256-doqRAU4pjcHRTvKOvjMN2tSZKOPDTzBzU7i90xf1ClI=";
+    hash = "sha256-EKPDpMEazsZX35wzxppiaeMZ26dZxeHfpB7lo/G4DEM=";
   };
 
-  patches = [
-    ./0000-no-install-under-usr-cupsd.patch
-    ./0001-no-install-under-var-CNID.patch
-  ];
-
   nativeBuildInputs = [
     pkg-config
     meson
@@ -64,9 +58,8 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     perl
     dbus
-    docbook-xsl-nons
-    cmark-gfm
     iniparser
+    pandoc
   ];
 
   mesonFlags = [
@@ -79,16 +72,16 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dwith-lockfile-path=/run/lock/"
     "-Dwith-cracklib=true"
     "-Dwith-cracklib-path=${cracklib.out}"
-    "-Dwith-docbook-path=${docbook-xsl-nons.out}/share/xml/docbook-xsl-nons/"
+    "-Dwith-statedir-creation=false"
   ];
 
   enableParallelBuilding = true;
 
-  meta = with lib; {
+  meta = {
     description = "Apple Filing Protocol Server";
     homepage = "https://netatalk.io/";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ jcumming ];
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ jcumming ];
   };
 })
