From: "Matthieu Baechler" <matthieu@baechler-craftsmanship.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] libcupsfilters: init at 2.0.0
Date: Fri, 30 Aug 2024 10:20:19 +0000
Message-ID: <338374.patch.09cfe983c20a@nixpkgs.nixlore.dev>
In-Reply-To: <338374@nixpkgs.nixlore.dev>
References: <338374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338374/commits/09cfe983c20a84b044c979f70ab1542487ce5c2c
X-GitHub-Login: mbaechler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libcupsfilters-darwin-execvpe.patch       |  13 +++
 .../libcupsfilters-syntax-error.patch         |  19 ++++
 pkgs/by-name/li/libcupsfilters/package.nix    | 101 ++++++++++++++++++
 3 files changed, 133 insertions(+)
 create mode 100644 pkgs/by-name/li/libcupsfilters/libcupsfilters-darwin-execvpe.patch
 create mode 100644 pkgs/by-name/li/libcupsfilters/libcupsfilters-syntax-error.patch
 create mode 100644 pkgs/by-name/li/libcupsfilters/package.nix

diff --git a/pkgs/by-name/li/libcupsfilters/libcupsfilters-darwin-execvpe.patch b/pkgs/by-name/li/libcupsfilters/libcupsfilters-darwin-execvpe.patch
new file mode 100644
index 000000000000..306f12cd4218
--- /dev/null
+++ b/pkgs/by-name/li/libcupsfilters/libcupsfilters-darwin-execvpe.patch
@@ -0,0 +1,13 @@
+--- a/cupsfilters/ghostscript.c	1970-01-01 01:00:01.000000000 +0100
++++ b/cupsfilters/ghostscript.c	2023-02-11 00:28:19.849126731 +0100
+@@ -613,7 +613,9 @@
+     }
+ 
+     // Execute Ghostscript command line ...
+-    execvpe(filename, gsargv, envp);
++    extern char **environ;
++    environ = envp;
++    execvp(filename, gsargv);
+     if (log) log(ld, CF_LOGLEVEL_ERROR,
+ 		 "cfFilterGhostscript: Unable to launch Ghostscript: %s: %s",
+ 		 filename, strerror(errno));
diff --git a/pkgs/by-name/li/libcupsfilters/libcupsfilters-syntax-error.patch b/pkgs/by-name/li/libcupsfilters/libcupsfilters-syntax-error.patch
new file mode 100644
index 000000000000..3a5c298a5e7c
--- /dev/null
+++ b/pkgs/by-name/li/libcupsfilters/libcupsfilters-syntax-error.patch
@@ -0,0 +1,19 @@
+--- a/cupsfilters/bannertopdf.c	1970-01-01 01:00:01.000000000 +0100
++++ b/cupsfilters/bannertopdf.c	2023-02-11 00:27:27.238967776 +0100
+@@ -797,14 +797,14 @@
+   if (fstat(fileno(s), &st) < 0)
+   {
+     if (log)
+-      log(ld, CF_LOGLEVEL_ERROR, "cfFilterBannerToPDF: Cannot fstat(): %s\n", , strerror(errno));
++      log(ld, CF_LOGLEVEL_ERROR, "cfFilterBannerToPDF: Cannot fstat(): %s\n", strerror(errno));
+     return (1);
+   }
+   fseek(s, 0L, SEEK_SET);
+   if ((buf = malloc(st.st_size + 1)) == NULL)
+   {
+     if (log)
+-      log(ld, CF_LOGLEVEL_ERROR, "cfFilterBannerToPDF: Cannot malloc(): %s\n", , strerror(errno));
++      log(ld, CF_LOGLEVEL_ERROR, "cfFilterBannerToPDF: Cannot malloc(): %s\n", strerror(errno));
+     return (1);
+   }
+   size_t nbytes = fread(buf, 1, st.st_size, s);
diff --git a/pkgs/by-name/li/libcupsfilters/package.nix b/pkgs/by-name/li/libcupsfilters/package.nix
new file mode 100644
index 000000000000..127a06aae2a8
--- /dev/null
+++ b/pkgs/by-name/li/libcupsfilters/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  cups,
+  dejavu_fonts,
+  dbus,
+  freetype,
+  fontconfig,
+  ghostscript,
+  lcms2,
+  libexif,
+  libjpeg,
+  libpng,
+  libtiff,
+  pkg-config,
+  poppler_utils,
+  mupdf,
+  poppler,
+  qpdf,
+  withAvahi ? true,
+  avahi,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libcupsfilters";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "OpenPrinting";
+    repo = "libcupsfilters";
+    rev = version;
+    hash = "sha256-yUhVwEOEsTGV/zFES1fhNUWX5AQDIDNJE2BvlWFK4QU=";
+  };
+
+  patches =
+    [
+      # Patch upstream syntax error when !HAVE_OPEN_MEMSTREAM (on darwin)
+      ./libcupsfilters-syntax-error.patch
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.libc != "glibc") [
+      # execvpe is a GNU extension
+      ./libcupsfilters-darwin-execvpe.patch
+    ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    cups
+    libexif
+    libjpeg
+    libpng
+    libtiff
+    lcms2
+    freetype
+    fontconfig
+    qpdf
+    poppler
+    dbus
+    ghostscript
+    mupdf # used for mutool
+  ] ++ lib.optionals withAvahi [ avahi ];
+
+  configureFlags = [
+    "--with-mutool-path=${lib.getBin mupdf}/bin/mutool"
+    "--with-gs-path=${lib.getExe ghostscript}"
+    "--with-ippfind-path=${lib.getBin cups}/bin/ippfind"
+    "--with-shell=${stdenv.shell}"
+    "--with-test-font-path=${dejavu_fonts}/share/fonts/truetype/DejaVuSans.ttf"
+    "--localstatedir=/var"
+    "--sysconfdir=/etc"
+  ] ++ lib.optionals (!withAvahi) [ "--disable-avahi" ];
+
+  makeFlags = [
+    "CUPS_SERVERBIN=$(out)/lib/cups"
+    "CUPS_DATADIR=$(out)/share/cups"
+    "CUPS_SERVERROOT=$(out)/etc/cups"
+  ];
+
+  postConfigure = ''
+    # Ensure that bannertopdf can find the PDF templates in $out.
+    # By default, it assumes that cups and cups-filters are installed in the same prefix.
+    substituteInPlace config.h \
+      --replace-fail ${cups.out}/share/cups/data $out/share/cups/data
+  '';
+
+  doCheck = true;
+
+  meta = {
+    description = "Support library for filter functions";
+    homepage = "https://github.com/OpenPrinting/libcupsfilters";
+    changelog = "https://github.com/OpenPrinting/libcupsfilters/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ tmarkus ];
+    platforms = lib.platforms.unix;
+  };
+}
