From: "Patrick Steinhardt" <ps@pks.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] opensmtpd: migrate to by-name
Date: Sun, 26 Jan 2025 08:10:33 +0000
Message-ID: <376913.patch.d27fc8088c79@nixpkgs.nixlore.dev>
In-Reply-To: <376913@nixpkgs.nixlore.dev>
References: <376913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376913/commits/d27fc8088c797102734180f7f262db765df67617
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensmtpd/package.nix      | 92 ++++++++++++++++++++++
 pkgs/by-name/op/opensmtpd/proc_path.diff   | 59 ++++++++++++++
 pkgs/servers/mail/opensmtpd/default.nix    | 92 ----------------------
 pkgs/servers/mail/opensmtpd/proc_path.diff | 59 --------------
 pkgs/top-level/all-packages.nix            |  2 -
 5 files changed, 151 insertions(+), 153 deletions(-)
 create mode 100644 pkgs/by-name/op/opensmtpd/package.nix
 create mode 100644 pkgs/by-name/op/opensmtpd/proc_path.diff
 delete mode 100644 pkgs/servers/mail/opensmtpd/default.nix
 delete mode 100644 pkgs/servers/mail/opensmtpd/proc_path.diff

diff --git a/pkgs/by-name/op/opensmtpd/package.nix b/pkgs/by-name/op/opensmtpd/package.nix
new file mode 100644
index 000000000000..09fc62fb47d8
--- /dev/null
+++ b/pkgs/by-name/op/opensmtpd/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoreconfHook,
+  autoconf-archive,
+  pkgconf,
+  libtool,
+  bison,
+  libevent,
+  zlib,
+  libressl,
+  db,
+  pam,
+  libxcrypt,
+  nixosTests,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "opensmtpd";
+  version = "7.6.0p1";
+
+  nativeBuildInputs = [
+    autoreconfHook
+    autoconf-archive
+    pkgconf
+    libtool
+    bison
+  ];
+  buildInputs = [
+    libevent
+    zlib
+    libressl
+    db
+    pam
+    libxcrypt
+  ];
+
+  src = fetchurl {
+    url = "https://www.opensmtpd.org/archives/${pname}-${version}.tar.gz";
+    hash = "sha256-snyAaYKmZTomN/gQrnpFNyuaf/mTUO4QA3RlA/8OSpc=";
+  };
+
+  patches = [
+    ./proc_path.diff # TODO: upstream to OpenSMTPD, see https://github.com/NixOS/nixpkgs/issues/54045
+  ];
+
+  postPatch = ''
+    substituteInPlace mk/smtpctl/Makefile.am --replace "chgrp" "true"
+    substituteInPlace mk/smtpctl/Makefile.am --replace "chmod 2555" "chmod 0555"
+  '';
+
+  configureFlags = [
+    "--sysconfdir=/etc"
+    "--localstatedir=/var"
+    "--with-mantype=doc"
+    "--with-auth-pam"
+    "--without-auth-bsdauth"
+    "--with-path-socket=/run"
+    "--with-path-pidfile=/run"
+    "--with-user-smtpd=smtpd"
+    "--with-user-queue=smtpq"
+    "--with-group-queue=smtpq"
+    "--with-path-CAfile=/etc/ssl/certs/ca-certificates.crt"
+    "--with-libevent=${libevent.dev}"
+    "--with-table-db"
+  ];
+
+  installFlags = [
+    "sysconfdir=\${out}/etc"
+    "localstatedir=\${TMPDIR}"
+  ];
+
+  meta = with lib; {
+    homepage = "https://www.opensmtpd.org/";
+    description = ''
+      A free implementation of the server-side SMTP protocol as defined by
+      RFC 5321, with some additional standard extensions
+    '';
+    license = licenses.isc;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [
+      obadz
+      ekleog
+      vifino
+    ];
+  };
+  passthru.tests = {
+    basic-functionality-and-dovecot-interaction = nixosTests.opensmtpd;
+    rspamd-integration = nixosTests.opensmtpd-rspamd;
+  };
+}
diff --git a/pkgs/by-name/op/opensmtpd/proc_path.diff b/pkgs/by-name/op/opensmtpd/proc_path.diff
new file mode 100644
index 000000000000..a60bb603aacf
--- /dev/null
+++ b/pkgs/by-name/op/opensmtpd/proc_path.diff
@@ -0,0 +1,59 @@
+diff --git a/usr.sbin/smtpd/smtpd.c b/usr.sbin/smtpd/smtpd.c
+index e049f07c..a1bd03a0 100644
+--- a/usr.sbin/smtpd/smtpd.c
++++ b/usr.sbin/smtpd/smtpd.c
+@@ -1157,6 +1157,7 @@ fork_proc_backend(const char *key, const char *conf, const char *procname)
+ 	char		path[PATH_MAX];
+ 	char		name[PATH_MAX];
+ 	char		*arg;
++	char		*proc_path;
+ 
+ 	if (strlcpy(name, conf, sizeof(name)) >= sizeof(name)) {
+ 		log_warnx("warn: %s-proc: conf too long", key);
+@@ -1167,7 +1168,12 @@ fork_proc_backend(const char *key, const char *conf, const char *procname)
+ 	if (arg)
+ 		*arg++ = '\0';
+ 
+-	if (snprintf(path, sizeof(path), PATH_LIBEXEC "/%s-%s", key, name) >=
++	proc_path = getenv("OPENSMTPD_PROC_PATH");
++	if (proc_path == NULL) {
++		proc_path = PATH_LIBEXEC;
++	}
++
++	if (snprintf(path, sizeof(path), "%s/%s-%s", proc_path, key, name) >=
+ 	    (ssize_t)sizeof(path)) {
+ 		log_warn("warn: %s-proc: exec path too long", key);
+ 		return (-1);
+diff --git a/usr.sbin/smtpd/table.c b/usr.sbin/smtpd/table.c
+index 9cfdfb99..24dfcca4 100644
+--- a/usr.sbin/smtpd/table.c
++++ b/usr.sbin/smtpd/table.c
+@@ -201,6 +201,7 @@ table_create(const char *backend, const char *name, const char *tag,
+ 	struct table_backend	*tb;
+ 	char			 buf[LINE_MAX];
+ 	char			 path[LINE_MAX];
++	const char		*proc_path;
+ 	size_t			 n;
+ 	struct stat		 sb;
+ 
+@@ -215,11 +216,16 @@ table_create(const char *backend, const char *name, const char *tag,
+ 	if (name && table_find(name, NULL))
+ 		fatalx("table_create: table \"%s\" already defined", name);
+ 
++	proc_path = getenv("OPENSMTPD_PROC_PATH");
++	if (proc_path == NULL) {
++		proc_path = PATH_LIBEXEC;
++	}
++
+ 	if ((tb = table_backend_lookup(backend)) == NULL) {
+-		if ((size_t)snprintf(path, sizeof(path), PATH_LIBEXEC"/table-%s",
+-			backend) >= sizeof(path)) {
+-			fatalx("table_create: path too long \""
+-			    PATH_LIBEXEC"/table-%s\"", backend);
++		if ((size_t)snprintf(path, sizeof(path), "%s/table-%s",
++			proc_path, backend) >= sizeof(path)) {
++			fatalx("table_create: path too long \"%s/table-%s\"",
++				proc_path, backend);
+ 		}
+ 		if (stat(path, &sb) == 0) {
+ 			tb = table_backend_lookup("proc");
diff --git a/pkgs/servers/mail/opensmtpd/default.nix b/pkgs/servers/mail/opensmtpd/default.nix
deleted file mode 100644
index 09fc62fb47d8..000000000000
--- a/pkgs/servers/mail/opensmtpd/default.nix
+++ /dev/null
@@ -1,92 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  autoreconfHook,
-  autoconf-archive,
-  pkgconf,
-  libtool,
-  bison,
-  libevent,
-  zlib,
-  libressl,
-  db,
-  pam,
-  libxcrypt,
-  nixosTests,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "opensmtpd";
-  version = "7.6.0p1";
-
-  nativeBuildInputs = [
-    autoreconfHook
-    autoconf-archive
-    pkgconf
-    libtool
-    bison
-  ];
-  buildInputs = [
-    libevent
-    zlib
-    libressl
-    db
-    pam
-    libxcrypt
-  ];
-
-  src = fetchurl {
-    url = "https://www.opensmtpd.org/archives/${pname}-${version}.tar.gz";
-    hash = "sha256-snyAaYKmZTomN/gQrnpFNyuaf/mTUO4QA3RlA/8OSpc=";
-  };
-
-  patches = [
-    ./proc_path.diff # TODO: upstream to OpenSMTPD, see https://github.com/NixOS/nixpkgs/issues/54045
-  ];
-
-  postPatch = ''
-    substituteInPlace mk/smtpctl/Makefile.am --replace "chgrp" "true"
-    substituteInPlace mk/smtpctl/Makefile.am --replace "chmod 2555" "chmod 0555"
-  '';
-
-  configureFlags = [
-    "--sysconfdir=/etc"
-    "--localstatedir=/var"
-    "--with-mantype=doc"
-    "--with-auth-pam"
-    "--without-auth-bsdauth"
-    "--with-path-socket=/run"
-    "--with-path-pidfile=/run"
-    "--with-user-smtpd=smtpd"
-    "--with-user-queue=smtpq"
-    "--with-group-queue=smtpq"
-    "--with-path-CAfile=/etc/ssl/certs/ca-certificates.crt"
-    "--with-libevent=${libevent.dev}"
-    "--with-table-db"
-  ];
-
-  installFlags = [
-    "sysconfdir=\${out}/etc"
-    "localstatedir=\${TMPDIR}"
-  ];
-
-  meta = with lib; {
-    homepage = "https://www.opensmtpd.org/";
-    description = ''
-      A free implementation of the server-side SMTP protocol as defined by
-      RFC 5321, with some additional standard extensions
-    '';
-    license = licenses.isc;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
-      obadz
-      ekleog
-      vifino
-    ];
-  };
-  passthru.tests = {
-    basic-functionality-and-dovecot-interaction = nixosTests.opensmtpd;
-    rspamd-integration = nixosTests.opensmtpd-rspamd;
-  };
-}
diff --git a/pkgs/servers/mail/opensmtpd/proc_path.diff b/pkgs/servers/mail/opensmtpd/proc_path.diff
deleted file mode 100644
index a60bb603aacf..000000000000
--- a/pkgs/servers/mail/opensmtpd/proc_path.diff
+++ /dev/null
@@ -1,59 +0,0 @@
-diff --git a/usr.sbin/smtpd/smtpd.c b/usr.sbin/smtpd/smtpd.c
-index e049f07c..a1bd03a0 100644
---- a/usr.sbin/smtpd/smtpd.c
-+++ b/usr.sbin/smtpd/smtpd.c
-@@ -1157,6 +1157,7 @@ fork_proc_backend(const char *key, const char *conf, const char *procname)
- 	char		path[PATH_MAX];
- 	char		name[PATH_MAX];
- 	char		*arg;
-+	char		*proc_path;
- 
- 	if (strlcpy(name, conf, sizeof(name)) >= sizeof(name)) {
- 		log_warnx("warn: %s-proc: conf too long", key);
-@@ -1167,7 +1168,12 @@ fork_proc_backend(const char *key, const char *conf, const char *procname)
- 	if (arg)
- 		*arg++ = '\0';
- 
--	if (snprintf(path, sizeof(path), PATH_LIBEXEC "/%s-%s", key, name) >=
-+	proc_path = getenv("OPENSMTPD_PROC_PATH");
-+	if (proc_path == NULL) {
-+		proc_path = PATH_LIBEXEC;
-+	}
-+
-+	if (snprintf(path, sizeof(path), "%s/%s-%s", proc_path, key, name) >=
- 	    (ssize_t)sizeof(path)) {
- 		log_warn("warn: %s-proc: exec path too long", key);
- 		return (-1);
-diff --git a/usr.sbin/smtpd/table.c b/usr.sbin/smtpd/table.c
-index 9cfdfb99..24dfcca4 100644
---- a/usr.sbin/smtpd/table.c
-+++ b/usr.sbin/smtpd/table.c
-@@ -201,6 +201,7 @@ table_create(const char *backend, const char *name, const char *tag,
- 	struct table_backend	*tb;
- 	char			 buf[LINE_MAX];
- 	char			 path[LINE_MAX];
-+	const char		*proc_path;
- 	size_t			 n;
- 	struct stat		 sb;
- 
-@@ -215,11 +216,16 @@ table_create(const char *backend, const char *name, const char *tag,
- 	if (name && table_find(name, NULL))
- 		fatalx("table_create: table \"%s\" already defined", name);
- 
-+	proc_path = getenv("OPENSMTPD_PROC_PATH");
-+	if (proc_path == NULL) {
-+		proc_path = PATH_LIBEXEC;
-+	}
-+
- 	if ((tb = table_backend_lookup(backend)) == NULL) {
--		if ((size_t)snprintf(path, sizeof(path), PATH_LIBEXEC"/table-%s",
--			backend) >= sizeof(path)) {
--			fatalx("table_create: path too long \""
--			    PATH_LIBEXEC"/table-%s\"", backend);
-+		if ((size_t)snprintf(path, sizeof(path), "%s/table-%s",
-+			proc_path, backend) >= sizeof(path)) {
-+			fatalx("table_create: path too long \"%s/table-%s\"",
-+				proc_path, backend);
- 		}
- 		if (stat(path, &sb) == 0) {
- 			tb = table_backend_lookup("proc");
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3b39004e6779..d4e8914fa241 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12100,8 +12100,6 @@ with pkgs;
     modules = [ ];
   };
 
-  opensmtpd = callPackage ../servers/mail/opensmtpd { };
-
   system-sendmail = lowPrio (callPackage ../servers/mail/system-sendmail { });
 
   # PulseAudio daemons
