From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netatalk: 3.1.19 -> 4.1.0
Date: Fri, 24 Jan 2025 17:33:35 +0000
Message-ID: <376450.patch.6d15ef3a2a1a@nixpkgs.nixlore.dev>
In-Reply-To: <376450@nixpkgs.nixlore.dev>
References: <376450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376450/commits/6d15ef3a2a1a2385c73f2f3b66acac437bb8a609
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netatalk/000-no-suid.patch    | 11 ---
 .../001-omit-localstatedir-creation.patch     | 19 ----
 pkgs/by-name/ne/netatalk/package.nix          | 91 ++++++++++++-------
 3 files changed, 57 insertions(+), 64 deletions(-)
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
index b181486b9e49..5e87a8cc9575 100644
--- a/pkgs/by-name/ne/netatalk/package.nix
+++ b/pkgs/by-name/ne/netatalk/package.nix
@@ -1,74 +1,97 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  symlinkJoin,
   acl,
-  autoreconfHook,
   avahi,
-  db,
+  bison,
+  cmark-gfm,
+  db53,
+  dbus,
+  glib,
+  docbook-xsl-nons,
+  docbook_xml_dtd_412,
+  file,
+  flex,
   libevent,
   libgcrypt,
-  libiconv,
+  localsearch,
+  meson,
+  ninja,
+  perl,
   openssl,
   pam,
-  perl,
   pkg-config,
-  python3,
+  tinysparql,
+  libxslt,
+  talloc,
+  cups,
+  libkrb5,
 }:
 
+let db53Combined = 
+    symlinkJoin {name = "db53Combined"; paths = [ db53.out db53.dev ];};
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "netatalk";
-  version = "3.1.19";
+  version = "4.1.0";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/netatalk/netatalk/netatalk-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-p0pzHwnjNNWPsWRBflgaZB+ijMP5bF99TEdLs4mVKsI=";
+  src = fetchFromGitHub {
+    owner = "Netatalk";
+    repo = "netatalk";
+    rev = "netatalk-${builtins.replaceStrings ["."] ["-"] finalAttrs.version}";
+    # tags are 'netatalk-4-1-0'
+    hash = "sha256-+ger7c2ixkTI6i0qn/KiWDZA4kYrhkaL7Wr79ctgkH4=";
   };
 
-  patches = [
-    ./000-no-suid.patch
-    ./001-omit-localstatedir-creation.patch
-  ];
+  postPatch = ''
+    substituteInPlace meson.build --replace /usr/bin/file ${file}/bin/file
+  '';
 
   nativeBuildInputs = [
-    autoreconfHook
+    meson
+    ninja
     pkg-config
-    perl
-    python3
-    python3.pkgs.wrapPython
+    bison
+    cmark-gfm
+    flex
+    libxslt
+    docbook-xsl-nons
+    docbook_xml_dtd_412
+  ];
+
+  mesonFlags = [ 
+    "-Dwith-bdb-path=${db53Combined}"
+    "-Dwith-install-hooks=false"
   ];
 
   buildInputs = [
     acl
     avahi
-    db
+    db53Combined
+    dbus
+    glib
     libevent
     libgcrypt
-    libiconv
+    localsearch
     openssl
+    tinysparql
     pam
+    talloc
+    cups
+    libkrb5
+    perl
   ];
 
-  configureFlags = [
-    "--with-bdb=${db.dev}"
-    "--with-ssl-dir=${openssl.dev}"
-    "--with-lockfile=/run/lock/netatalk"
-    "--localstatedir=/var/lib"
-  ];
-
-  postInstall = ''
-    sed -i -e "s%/usr/bin/env python%${python3}/bin/python3%" $out/bin/afpstats
-    buildPythonPath ${python3.pkgs.dbus-python}
-    patchPythonScript $out/bin/afpstats
-  '';
-
   enableParallelBuilding = true;
 
   meta = with lib; {
     description = "Apple Filing Protocol Server";
     homepage = "http://netatalk.sourceforge.net/";
     license = licenses.gpl2Plus;
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     maintainers = with maintainers; [ jcumming ];
   };
 })
