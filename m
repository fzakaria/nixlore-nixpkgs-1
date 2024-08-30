From: "Matthieu Baechler" <matthieu@baechler-craftsmanship.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] libppd: init at 2.0.0
Date: Fri, 30 Aug 2024 10:20:20 +0000
Message-ID: <338374.patch.00002c5d7393@nixpkgs.nixlore.dev>
In-Reply-To: <338374@nixpkgs.nixlore.dev>
References: <338374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338374/commits/00002c5d73936bc4520262fada92bd7931d29c5a
X-GitHub-Login: mbaechler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libppd/libppd-libc-compat.patch        | 13 ++++
 pkgs/by-name/li/libppd/libppd-zlib.patch      | 25 +++++++
 pkgs/by-name/li/libppd/package.nix            | 70 +++++++++++++++++++
 3 files changed, 108 insertions(+)
 create mode 100644 pkgs/by-name/li/libppd/libppd-libc-compat.patch
 create mode 100644 pkgs/by-name/li/libppd/libppd-zlib.patch
 create mode 100644 pkgs/by-name/li/libppd/package.nix

diff --git a/pkgs/by-name/li/libppd/libppd-libc-compat.patch b/pkgs/by-name/li/libppd/libppd-libc-compat.patch
new file mode 100644
index 000000000000..fd38fda74904
--- /dev/null
+++ b/pkgs/by-name/li/libppd/libppd-libc-compat.patch
@@ -0,0 +1,13 @@
+--- result/ppd/ppd-collection.cxx	1970-01-01 01:00:01.000000000 +0100
++++ mod/ppd/ppd-collection.cxx	2023-02-11 00:16:33.057044216 +0100
+@@ -24,6 +24,10 @@
+ #include "array-private.h"
+ #include <regex.h>
+ #include <sys/wait.h>
++#include <signal.h>
++#include <libgen.h>
++
++extern char **environ;
+ 
+ 
+ //
diff --git a/pkgs/by-name/li/libppd/libppd-zlib.patch b/pkgs/by-name/li/libppd/libppd-zlib.patch
new file mode 100644
index 000000000000..104a34b8c689
--- /dev/null
+++ b/pkgs/by-name/li/libppd/libppd-zlib.patch
@@ -0,0 +1,25 @@
+--- a/Makefile.am	1970-01-01 01:00:01.000000000 +0100
++++ b/Makefile.am	2023-02-11 00:18:59.837436258 +0100
+@@ -117,9 +117,11 @@
+ 	$(pkgppdinclude_DATA) \
+ 	$(pkgppddefs_DATA)
+ libppd_la_LIBADD = \
++	$(ZLIB_LIBS) \
+ 	$(LIBCUPSFILTERS_LIBS) \
+ 	$(CUPS_LIBS)
+ libppd_la_CFLAGS = \
++	$(ZLIB_CFLAGS) \
+ 	$(LIBCUPSFILTERS_CFLAGS) \
+ 	$(CUPS_CFLAGS)
+ libppd_la_LDFLAGS = \
+--- a/configure.ac	1970-01-01 01:00:01.000000000 +0100
++++ b/configure.ac	2023-02-11 00:19:48.327581295 +0100
+@@ -124,6 +124,8 @@
+ # ========================
+ PKG_CHECK_MODULES([LIBCUPSFILTERS], [libcupsfilters])
+ 
++PKG_CHECK_MODULES([ZLIB], [zlib])
++
+ # =======================================================
+ # Check for whether we want to install the ppdc utilities
+ # =======================================================
diff --git a/pkgs/by-name/li/libppd/package.nix b/pkgs/by-name/li/libppd/package.nix
new file mode 100644
index 000000000000..b78f39e50e47
--- /dev/null
+++ b/pkgs/by-name/li/libppd/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  cups,
+  libcupsfilters,
+  ghostscript,
+  pkg-config,
+  poppler_utils,
+  mupdf,
+  zlib,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libppd";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "OpenPrinting";
+    repo = "libppd";
+    rev = version;
+    hash = "sha256-Pg64zBHZ7vDxMRpJB+JPrj2DwoRPYKF35oE20ipgTjU=";
+  };
+
+  patches = lib.optionals (stdenv.hostPlatform.libc != "glibc") [
+    # Fix missing includes on darwin
+    ./libppd-libc-compat.patch
+    ./libppd-zlib.patch
+  ];
+
+  configureFlags = [
+    "--with-mutool-path=${lib.getBin mupdf}/bin/mutool"
+    "--with-pdftops=pdftops"
+    "--with-pdftops-path=${lib.getBin poppler_utils}/bin/pdftops"
+    "--with-gs-path=${lib.getExe ghostscript}"
+    "--with-pdftocairo-path=${lib.getBin poppler_utils}/bin/pdftocairo"
+    "--with-ippfind-path=${lib.getBin cups}/bin/ippfind"
+    "--disable-acroread"
+    "--localstatedir=/var"
+    "--sysconfdir=/etc"
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    cups
+    ghostscript
+    poppler_utils
+    mupdf
+    libcupsfilters
+    zlib
+  ];
+
+  postInstall = ''
+    rmdir $out/bin
+  '';
+
+  meta = {
+    description = "Legacy support library for PPD files";
+    homepage = "https://github.com/OpenPrinting/libppd";
+    changelog = "https://github.com/OpenPrinting/libppd/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ tmarkus ];
+    platforms = lib.platforms.unix;
+  };
+}
