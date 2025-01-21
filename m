From: "Eric Helgeson" <erichelgeson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netatalk: 3.1.19 -> 4.1.1
Date: Tue, 21 Jan 2025 00:31:46 +0000
Message-ID: <375412.patch.24652f6279e3@nixpkgs.nixlore.dev>
In-Reply-To: <375412@nixpkgs.nixlore.dev>
References: <375412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375412/commits/24652f6279e3b291351e3a71b2f6058d26e6a518
X-GitHub-Login: erichelgeson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netatalk/000-no-suid.patch    | 11 ----
 .../001-omit-localstatedir-creation.patch     | 19 -------
 pkgs/by-name/ne/netatalk/package.nix          | 57 +++++++++++--------
 3 files changed, 32 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/by-name/ne/netatalk/000-no-suid.patch
 delete mode 100644 pkgs/by-name/ne/netatalk/001-omit-localstatedir-creation.patch

diff --git a/pkgs/by-name/ne/netatalk/000-no-suid.patch b/pkgs/by-name/ne/netatalk/000-no-suid.patch
deleted file mode 100644
index 194c1f5fac9f..000000000000
--- a/pkgs/by-name/ne/netatalk/000-no-suid.patch
+++ /dev/null
@@ -1,11 +0,0 @@
-diff --git a/bin/afppasswd/Makefile.am b/bin/afppasswd/Makefile.am
-index 578eac1..d17aa22 100644
---- a/bin/afppasswd/Makefile.am
-+++ b/bin/afppasswd/Makefile.am
-@@ -16,5 +16,5 @@ AM_CFLAGS = @SSL_CFLAGS@ -I$(top_srcdir)/sys \
- 
- install-exec-hook:
- if HAVE_OPENSSL
--	chmod u+s $(DESTDIR)$(bindir)/afppasswd
-+#	chmod u+s $(DESTDIR)$(bindir)/afppasswd
- endif
diff --git a/pkgs/by-name/ne/netatalk/001-omit-localstatedir-creation.patch b/pkgs/by-name/ne/netatalk/001-omit-localstatedir-creation.patch
deleted file mode 100644
index 01c4ee9ba478..000000000000
--- a/pkgs/by-name/ne/netatalk/001-omit-localstatedir-creation.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-diff --git a/config/Makefile.am b/config/Makefile.am
-index c98a2ab..58b7f0a 100644
---- a/config/Makefile.am
-+++ b/config/Makefile.am
-@@ -36,10 +36,10 @@ endif
- #
- 
- install-data-local: install-config-files
--	mkdir -pm 0755 $(DESTDIR)$(localstatedir)/netatalk/
--	mkdir -pm 0755 $(DESTDIR)$(localstatedir)/netatalk/CNID/
--	$(INSTALL_DATA) $(srcdir)/README $(DESTDIR)$(localstatedir)/netatalk/
--	$(INSTALL_DATA) $(srcdir)/README $(DESTDIR)$(localstatedir)/netatalk/CNID/
-+#	mkdir -pm 0755 $(DESTDIR)$(localstatedir)/netatalk/
-+#	mkdir -pm 0755 $(DESTDIR)$(localstatedir)/netatalk/CNID/
-+#	$(INSTALL_DATA) $(srcdir)/README $(DESTDIR)$(localstatedir)/netatalk/
-+#	$(INSTALL_DATA) $(srcdir)/README $(DESTDIR)$(localstatedir)/netatalk/CNID/
- 
- uninstall-local:
- 	@for f in $(CONFFILES) $(GENFILES); do \
diff --git a/pkgs/by-name/ne/netatalk/package.nix b/pkgs/by-name/ne/netatalk/package.nix
index b181486b9e49..d8a06bc01513 100644
--- a/pkgs/by-name/ne/netatalk/package.nix
+++ b/pkgs/by-name/ne/netatalk/package.nix
@@ -13,29 +13,31 @@
   pam,
   perl,
   pkg-config,
-  python3,
+  meson,
+  ninja,
+  file,
+  cracklib,
+  cups,
+  libtirpc,
+  openldap,
+  glib,
+  dbus,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "netatalk";
-  version = "3.1.19";
+  version = "4.1.1";
 
   src = fetchurl {
-    url = "mirror://sourceforge/netatalk/netatalk/netatalk-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-p0pzHwnjNNWPsWRBflgaZB+ijMP5bF99TEdLs4mVKsI=";
+    url = "mirror://sourceforge/netatalk/netatalk/netatalk-${finalAttrs.version}.tar.xz";
+    hash = "sha256-LI0xIkWzmotzSsmo60URC8A94wiJKOV0MQqZDTuAAkE=";
   };
 
-  patches = [
-    ./000-no-suid.patch
-    ./001-omit-localstatedir-creation.patch
-  ];
-
   nativeBuildInputs = [
-    autoreconfHook
     pkg-config
-    perl
-    python3
-    python3.pkgs.wrapPython
+    meson
+    ninja
+    file
   ];
 
   buildInputs = [
@@ -47,26 +49,31 @@ stdenv.mkDerivation (finalAttrs: {
     libiconv
     openssl
     pam
+    cracklib
+    cups
+    libtirpc
+    openldap
+    glib
+    perl
+    dbus
   ];
 
-  configureFlags = [
-    "--with-bdb=${db.dev}"
-    "--with-ssl-dir=${openssl.dev}"
-    "--with-lockfile=/run/lock/netatalk"
-    "--localstatedir=/var/lib"
+  mesonFlags = [
+    "-Dwith-appletalk=true"
+    "-Dwith-bdb-path=${db.out}"
+    "-Dwith-bdb-include-path=${db.dev}/include"
+    "-Dwith-install-hooks=false"
+    "-Dwith-init-hooks=false"
+    "-Dwith-lockfile-path=/run/lock/"
+    "-Dwith-cracklib=true"
+    "-Dwith-cracklib-path=${cracklib.out}"
   ];
 
-  postInstall = ''
-    sed -i -e "s%/usr/bin/env python%${python3}/bin/python3%" $out/bin/afpstats
-    buildPythonPath ${python3.pkgs.dbus-python}
-    patchPythonScript $out/bin/afpstats
-  '';
-
   enableParallelBuilding = true;
 
   meta = with lib; {
     description = "Apple Filing Protocol Server";
-    homepage = "http://netatalk.sourceforge.net/";
+    homepage = "https://netatalk.io/";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
     maintainers = with maintainers; [ jcumming ];
