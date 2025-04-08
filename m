From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chafa: Migrate to by-name and use new darwin sdk pattern
Date: Tue, 08 Apr 2025 14:37:04 +0000
Message-ID: <397117.patch.ccc36a941ccf@nixpkgs.nixlore.dev>
In-Reply-To: <397117@nixpkgs.nixlore.dev>
References: <397117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397117/commits/ccc36a941ccf33243ce6725723c83224f475d3c9
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chafa/package.nix            | 83 +++++++++++++++++++
 pkgs/by-name/ch/chafa/xmlcatalog_patch.patch | 23 ++++++
 pkgs/tools/misc/chafa/default.nix            | 84 --------------------
 pkgs/tools/misc/chafa/xmlcatalog_patch.patch | 23 ------
 pkgs/top-level/all-packages.nix              |  4 -
 5 files changed, 106 insertions(+), 111 deletions(-)
 create mode 100644 pkgs/by-name/ch/chafa/package.nix
 create mode 100644 pkgs/by-name/ch/chafa/xmlcatalog_patch.patch
 delete mode 100644 pkgs/tools/misc/chafa/default.nix
 delete mode 100644 pkgs/tools/misc/chafa/xmlcatalog_patch.patch

diff --git a/pkgs/by-name/ch/chafa/package.nix b/pkgs/by-name/ch/chafa/package.nix
new file mode 100644
index 000000000000..ef46ea903727
--- /dev/null
+++ b/pkgs/by-name/ch/chafa/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  installShellFiles,
+  autoconf,
+  automake,
+  libtool,
+  pkg-config,
+  which,
+  libavif,
+  libjxl,
+  librsvg,
+  libxslt,
+  libxml2,
+  docbook_xml_dtd_412,
+  docbook_xsl,
+  glib,
+}:
+
+stdenv.mkDerivation rec {
+  version = "1.14.5";
+  pname = "chafa";
+
+  src = fetchFromGitHub {
+    owner = "hpjansson";
+    repo = "chafa";
+    rev = version;
+    sha256 = "sha256-9RkN0yZnHf5cx6tsp3P6jsi0/xtplWxMm3hYCPjWj0M=";
+  };
+
+  outputs = [
+    "bin"
+    "dev"
+    "man"
+    "out"
+  ];
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    libtool
+    pkg-config
+    which
+    libxslt
+    libxml2
+    docbook_xml_dtd_412
+    docbook_xsl
+    installShellFiles
+  ];
+
+  buildInputs = [
+    glib
+    libavif
+    libjxl
+    librsvg
+  ];
+
+  patches = [ ./xmlcatalog_patch.patch ];
+
+  preConfigure = ''
+    substituteInPlace ./autogen.sh --replace pkg-config '$PKG_CONFIG'
+    NOCONFIGURE=1 ./autogen.sh
+  '';
+
+  configureFlags = [
+    "--enable-man"
+    "--with-xml-catalog=${docbook_xml_dtd_412}/xml/dtd/docbook/catalog.xml"
+  ];
+
+  postInstall = ''
+    installShellCompletion --cmd chafa tools/completions/zsh-completion.zsh
+  '';
+
+  meta = with lib; {
+    description = "Terminal graphics for the 21st century";
+    homepage = "https://hpjansson.org/chafa/";
+    license = licenses.lgpl3Plus;
+    platforms = platforms.all;
+    maintainers = [ maintainers.mog ];
+    mainProgram = "chafa";
+  };
+}
diff --git a/pkgs/by-name/ch/chafa/xmlcatalog_patch.patch b/pkgs/by-name/ch/chafa/xmlcatalog_patch.patch
new file mode 100644
index 000000000000..6bf988d6117f
--- /dev/null
+++ b/pkgs/by-name/ch/chafa/xmlcatalog_patch.patch
@@ -0,0 +1,23 @@
+diff --git a/configure.ac b/configure.ac
+index 0055a70..fd4a905 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -111,18 +111,6 @@ AS_IF([ test "$enable_man" != no ], [
+   ])
+ ])
+ 
+-AS_IF([test "$enable_man" != no], [
+-  dnl check for DocBook XSL stylesheets in the local catalog
+-  JH_CHECK_XML_CATALOG([http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl],
+-     [DocBook XSL Stylesheets], [have_docbook_style=yes],[have_docbook_style=no])
+-  AS_IF([ test "$have_docbook_style" != yes ], [
+-    AS_IF([ test "$enable_man" = yes ], [
+-      AC_MSG_ERROR([DocBook XSL Stylesheets are required for --enable-man])
+-    ])
+-    enable_man=no
+-  ])
+-])
+-
+ AM_CONDITIONAL(ENABLE_MAN, test "$enable_man" != no)
+ 
+ AC_MSG_CHECKING([whether to generate man pages])
diff --git a/pkgs/tools/misc/chafa/default.nix b/pkgs/tools/misc/chafa/default.nix
deleted file mode 100644
index 490d1a7049d9..000000000000
--- a/pkgs/tools/misc/chafa/default.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  installShellFiles,
-  autoconf,
-  automake,
-  libtool,
-  pkg-config,
-  which,
-  libavif,
-  libjxl,
-  librsvg,
-  libxslt,
-  libxml2,
-  docbook_xml_dtd_412,
-  docbook_xsl,
-  glib,
-  Foundation,
-}:
-
-stdenv.mkDerivation rec {
-  version = "1.14.5";
-  pname = "chafa";
-
-  src = fetchFromGitHub {
-    owner = "hpjansson";
-    repo = "chafa";
-    rev = version;
-    sha256 = "sha256-9RkN0yZnHf5cx6tsp3P6jsi0/xtplWxMm3hYCPjWj0M=";
-  };
-
-  outputs = [
-    "bin"
-    "dev"
-    "man"
-    "out"
-  ];
-
-  nativeBuildInputs = [
-    autoconf
-    automake
-    libtool
-    pkg-config
-    which
-    libxslt
-    libxml2
-    docbook_xml_dtd_412
-    docbook_xsl
-    installShellFiles
-  ];
-
-  buildInputs = [
-    glib
-    libavif
-    libjxl
-    librsvg
-  ];
-
-  patches = [ ./xmlcatalog_patch.patch ];
-
-  preConfigure = ''
-    substituteInPlace ./autogen.sh --replace pkg-config '$PKG_CONFIG'
-    NOCONFIGURE=1 ./autogen.sh
-  '';
-
-  configureFlags = [
-    "--enable-man"
-    "--with-xml-catalog=${docbook_xml_dtd_412}/xml/dtd/docbook/catalog.xml"
-  ];
-
-  postInstall = ''
-    installShellCompletion --cmd chafa tools/completions/zsh-completion.zsh
-  '';
-
-  meta = with lib; {
-    description = "Terminal graphics for the 21st century";
-    homepage = "https://hpjansson.org/chafa/";
-    license = licenses.lgpl3Plus;
-    platforms = platforms.all;
-    maintainers = [ maintainers.mog ];
-    mainProgram = "chafa";
-  };
-}
diff --git a/pkgs/tools/misc/chafa/xmlcatalog_patch.patch b/pkgs/tools/misc/chafa/xmlcatalog_patch.patch
deleted file mode 100644
index 6bf988d6117f..000000000000
--- a/pkgs/tools/misc/chafa/xmlcatalog_patch.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-diff --git a/configure.ac b/configure.ac
-index 0055a70..fd4a905 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -111,18 +111,6 @@ AS_IF([ test "$enable_man" != no ], [
-   ])
- ])
- 
--AS_IF([test "$enable_man" != no], [
--  dnl check for DocBook XSL stylesheets in the local catalog
--  JH_CHECK_XML_CATALOG([http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl],
--     [DocBook XSL Stylesheets], [have_docbook_style=yes],[have_docbook_style=no])
--  AS_IF([ test "$have_docbook_style" != yes ], [
--    AS_IF([ test "$enable_man" = yes ], [
--      AC_MSG_ERROR([DocBook XSL Stylesheets are required for --enable-man])
--    ])
--    enable_man=no
--  ])
--])
--
- AM_CONDITIONAL(ENABLE_MAN, test "$enable_man" != no)
- 
- AC_MSG_CHECKING([whether to generate man pages])
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f113b9da842e..5f4800846b36 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3070,10 +3070,6 @@ with pkgs;
 
   cffconvert = python3Packages.toPythonApplication python3Packages.cffconvert;
 
-  chafa = callPackage ../tools/misc/chafa {
-    inherit (darwin.apple_sdk.frameworks) Foundation;
-  };
-
   ckb-next = libsForQt5.callPackage ../tools/misc/ckb-next { };
 
   clamav = callPackage ../tools/security/clamav {
