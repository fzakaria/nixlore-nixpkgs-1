From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldmud: move to pkgs/by-name
Date: Sat, 26 Apr 2025 23:40:01 +0000
Message-ID: <402169.patch.6153656eedea@nixpkgs.nixlore.dev>
In-Reply-To: <402169@nixpkgs.nixlore.dev>
References: <402169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402169/commits/6153656eedead131d147387f7719c8f59c38f480
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ld/ldmud/libxml2-2.12.0-compat.patch      |  18 +++
 pkgs/by-name/ld/ldmud/mysql-compat.patch      |  13 ++
 pkgs/by-name/ld/ldmud/package.nix             | 123 +++++++++++++++++
 pkgs/games/ldmud/default.nix                  | 124 ------------------
 pkgs/games/ldmud/libxml2-2.12.0-compat.patch  |  18 ---
 pkgs/games/ldmud/mysql-compat.patch           |  13 --
 pkgs/top-level/all-packages.nix               |   4 +-
 7 files changed, 155 insertions(+), 158 deletions(-)
 create mode 100644 pkgs/by-name/ld/ldmud/libxml2-2.12.0-compat.patch
 create mode 100644 pkgs/by-name/ld/ldmud/mysql-compat.patch
 create mode 100644 pkgs/by-name/ld/ldmud/package.nix
 delete mode 100644 pkgs/games/ldmud/default.nix
 delete mode 100644 pkgs/games/ldmud/libxml2-2.12.0-compat.patch
 delete mode 100644 pkgs/games/ldmud/mysql-compat.patch

diff --git a/pkgs/by-name/ld/ldmud/libxml2-2.12.0-compat.patch b/pkgs/by-name/ld/ldmud/libxml2-2.12.0-compat.patch
new file mode 100644
index 000000000000..372bdc8cafbd
--- /dev/null
+++ b/pkgs/by-name/ld/ldmud/libxml2-2.12.0-compat.patch
@@ -0,0 +1,18 @@
+diff --git src/pkg-xml2.c src/pkg-xml2.c
+index 048ca38c..9ea4de35 100644
+--- src/pkg-xml2.c
++++ src/pkg-xml2.c
+@@ -507,8 +507,13 @@ f_xml_generate (svalue_t *sp)
+     return sp;
+ }
+ 
++#if LIBXML_VERSION >= 21200
++static void
++xml_pkg_error_handler(void * userData, const xmlError *error)
++#else
+ static void
+ xml_pkg_error_handler(void * userData, xmlErrorPtr error)
++#endif
+ {
+     if (error)
+     {
diff --git a/pkgs/by-name/ld/ldmud/mysql-compat.patch b/pkgs/by-name/ld/ldmud/mysql-compat.patch
new file mode 100644
index 000000000000..36aabfc08cef
--- /dev/null
+++ b/pkgs/by-name/ld/ldmud/mysql-compat.patch
@@ -0,0 +1,13 @@
+diff --git src/autoconf/configure.ac src/autoconf/configure.ac
+index 156e97f4..6d70bf33 100644
+--- src/autoconf/configure.ac
++++ src/autoconf/configure.ac
+@@ -1410,7 +1410,7 @@ AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[
+ #include <mysql.h>
+ #include <errmsg.h>
+ 
+-struct MYSQL * foo(void)
++struct st_mysql * foo(void)
+ {
+     static MYSQL var;
+     
diff --git a/pkgs/by-name/ld/ldmud/package.nix b/pkgs/by-name/ld/ldmud/package.nix
new file mode 100644
index 000000000000..e024c7822a89
--- /dev/null
+++ b/pkgs/by-name/ld/ldmud/package.nix
@@ -0,0 +1,123 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  autoreconfHook,
+  pkg-config,
+  bison,
+  libiconv,
+  pcre,
+  libgcrypt,
+  libxcrypt-legacy,
+  json_c,
+  libxml2,
+  ipv6Support ? false,
+  mccpSupport ? false,
+  zlib,
+  mysqlSupport ? false,
+  libmysqlclient,
+  postgresSupport ? false,
+  libpq,
+  sqliteSupport ? false,
+  sqlite,
+  tlsSupport ? false,
+  openssl,
+  pythonSupport ? false,
+  python310,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ldmud";
+  version = "3.6.7";
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-PkrjP7tSZMaj61Hsn++7+CumhqFPLbf0+eAI6afP9HA=";
+  };
+
+  patches = [
+    ./libxml2-2.12.0-compat.patch
+    ./mysql-compat.patch
+  ];
+
+  sourceRoot = "${src.name}/src";
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    bison
+  ];
+  buildInputs =
+    [
+      libgcrypt
+      libxcrypt-legacy
+      pcre
+      json_c
+      libxml2
+    ]
+    ++ lib.optional mccpSupport zlib
+    ++ lib.optional mysqlSupport libmysqlclient
+    ++ lib.optional postgresSupport libpq
+    ++ lib.optional sqliteSupport sqlite
+    ++ lib.optional tlsSupport openssl
+    ++ lib.optional pythonSupport python310
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
+
+  # To support systems without autoconf LD puts its configure.ac in a non-default
+  # location and uses a helper script. We skip that script and symlink the .ac
+  # file to where the autoreconfHook find it.
+  preAutoreconf = ''
+    ln -fs ./autoconf/configure.ac ./
+  '';
+
+  configureFlags = [
+    "--enable-erq=xerq"
+    "--enable-filename-spaces"
+    "--enable-use-json"
+    "--enable-use-xml=xml2"
+    (lib.enableFeature ipv6Support "use-ipv6")
+    (lib.enableFeature mccpSupport "use-mccp")
+    (lib.enableFeature mysqlSupport "use-mysql")
+    (lib.enableFeature postgresSupport "use-pgsql")
+    (lib.enableFeature sqliteSupport "use-sqlite")
+    (lib.enableFeatureAs tlsSupport "use-tls" "ssl")
+    (lib.enableFeature pythonSupport "use-python")
+  ];
+
+  preConfigure = lib.optionalString mysqlSupport ''
+    export CPPFLAGS="-I${lib.getDev libmysqlclient}/include/mysql"
+    export LDFLAGS="-L${libmysqlclient}/lib/mysql"
+  '';
+
+  installTargets = [
+    "install-driver"
+    "install-utils"
+    "install-headers"
+  ];
+
+  postInstall = ''
+    mkdir -p "$out/share/"
+    cp -v ../COPYRIGHT $out/share/
+  '';
+
+  meta = with lib; {
+    description = "Gamedriver for LPMuds including a LPC compiler, interpreter and runtime";
+    homepage = "https://ldmud.eu";
+    changelog = "https://github.com/ldmud/ldmud/blob/${version}/HISTORY";
+    longDescription = ''
+      LDMud started as a project to clean up and modernize Amylaar's LPMud
+      gamedriver. Primary goals are full documentation, a commented source body
+      and out-of-the-box support for the major mudlibs, of which the commented
+      source body has been pretty much completed. During the course of work
+      a lot of bug fixes and improvements found their way into the driver - much
+      more than originally expected, and definitely enough to make LDMud
+      a driver in its own right.
+    '';
+    # See https://github.com/ldmud/ldmud/blob/master/COPYRIGHT
+    license = licenses.unfreeRedistributable;
+    platforms = with platforms; linux ++ darwin;
+    maintainers = with maintainers; [ cpu ];
+  };
+}
diff --git a/pkgs/games/ldmud/default.nix b/pkgs/games/ldmud/default.nix
deleted file mode 100644
index bdfff52c3e74..000000000000
--- a/pkgs/games/ldmud/default.nix
+++ /dev/null
@@ -1,124 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  stdenv,
-  autoreconfHook,
-  pkg-config,
-  bison,
-  libiconv,
-  pcre,
-  libgcrypt,
-  libxcrypt-legacy,
-  json_c,
-  libxml2,
-  ipv6Support ? false,
-  mccpSupport ? false,
-  zlib,
-  mysqlSupport ? false,
-  libmysqlclient,
-  postgresSupport ? false,
-  libpq,
-  sqliteSupport ? false,
-  sqlite,
-  tlsSupport ? false,
-  openssl,
-  pythonSupport ? false,
-  python310,
-  ...
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ldmud";
-  version = "3.6.7";
-
-  src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-PkrjP7tSZMaj61Hsn++7+CumhqFPLbf0+eAI6afP9HA=";
-  };
-
-  patches = [
-    ./libxml2-2.12.0-compat.patch
-    ./mysql-compat.patch
-  ];
-
-  sourceRoot = "${src.name}/src";
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    bison
-  ];
-  buildInputs =
-    [
-      libgcrypt
-      libxcrypt-legacy
-      pcre
-      json_c
-      libxml2
-    ]
-    ++ lib.optional mccpSupport zlib
-    ++ lib.optional mysqlSupport libmysqlclient
-    ++ lib.optional postgresSupport libpq
-    ++ lib.optional sqliteSupport sqlite
-    ++ lib.optional tlsSupport openssl
-    ++ lib.optional pythonSupport python310
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
-
-  # To support systems without autoconf LD puts its configure.ac in a non-default
-  # location and uses a helper script. We skip that script and symlink the .ac
-  # file to where the autoreconfHook find it.
-  preAutoreconf = ''
-    ln -fs ./autoconf/configure.ac ./
-  '';
-
-  configureFlags = [
-    "--enable-erq=xerq"
-    "--enable-filename-spaces"
-    "--enable-use-json"
-    "--enable-use-xml=xml2"
-    (lib.enableFeature ipv6Support "use-ipv6")
-    (lib.enableFeature mccpSupport "use-mccp")
-    (lib.enableFeature mysqlSupport "use-mysql")
-    (lib.enableFeature postgresSupport "use-pgsql")
-    (lib.enableFeature sqliteSupport "use-sqlite")
-    (lib.enableFeatureAs tlsSupport "use-tls" "ssl")
-    (lib.enableFeature pythonSupport "use-python")
-  ];
-
-  preConfigure = lib.optionalString mysqlSupport ''
-    export CPPFLAGS="-I${lib.getDev libmysqlclient}/include/mysql"
-    export LDFLAGS="-L${libmysqlclient}/lib/mysql"
-  '';
-
-  installTargets = [
-    "install-driver"
-    "install-utils"
-    "install-headers"
-  ];
-
-  postInstall = ''
-    mkdir -p "$out/share/"
-    cp -v ../COPYRIGHT $out/share/
-  '';
-
-  meta = with lib; {
-    description = "Gamedriver for LPMuds including a LPC compiler, interpreter and runtime";
-    homepage = "https://ldmud.eu";
-    changelog = "https://github.com/ldmud/ldmud/blob/${version}/HISTORY";
-    longDescription = ''
-      LDMud started as a project to clean up and modernize Amylaar's LPMud
-      gamedriver. Primary goals are full documentation, a commented source body
-      and out-of-the-box support for the major mudlibs, of which the commented
-      source body has been pretty much completed. During the course of work
-      a lot of bug fixes and improvements found their way into the driver - much
-      more than originally expected, and definitely enough to make LDMud
-      a driver in its own right.
-    '';
-    # See https://github.com/ldmud/ldmud/blob/master/COPYRIGHT
-    license = licenses.unfreeRedistributable;
-    platforms = with platforms; linux ++ darwin;
-    maintainers = with maintainers; [ cpu ];
-  };
-}
diff --git a/pkgs/games/ldmud/libxml2-2.12.0-compat.patch b/pkgs/games/ldmud/libxml2-2.12.0-compat.patch
deleted file mode 100644
index 372bdc8cafbd..000000000000
--- a/pkgs/games/ldmud/libxml2-2.12.0-compat.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git src/pkg-xml2.c src/pkg-xml2.c
-index 048ca38c..9ea4de35 100644
---- src/pkg-xml2.c
-+++ src/pkg-xml2.c
-@@ -507,8 +507,13 @@ f_xml_generate (svalue_t *sp)
-     return sp;
- }
- 
-+#if LIBXML_VERSION >= 21200
-+static void
-+xml_pkg_error_handler(void * userData, const xmlError *error)
-+#else
- static void
- xml_pkg_error_handler(void * userData, xmlErrorPtr error)
-+#endif
- {
-     if (error)
-     {
diff --git a/pkgs/games/ldmud/mysql-compat.patch b/pkgs/games/ldmud/mysql-compat.patch
deleted file mode 100644
index 36aabfc08cef..000000000000
--- a/pkgs/games/ldmud/mysql-compat.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git src/autoconf/configure.ac src/autoconf/configure.ac
-index 156e97f4..6d70bf33 100644
---- src/autoconf/configure.ac
-+++ src/autoconf/configure.ac
-@@ -1410,7 +1410,7 @@ AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[
- #include <mysql.h>
- #include <errmsg.h>
- 
--struct MYSQL * foo(void)
-+struct st_mysql * foo(void)
- {
-     static MYSQL var;
-     
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a19045092b6e..0625161fa7f1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17151,9 +17151,7 @@ with pkgs;
     useProprietaryAssets = false;
   };
 
-  ldmud = callPackage ../games/ldmud { };
-
-  ldmud-full = callPackage ../games/ldmud {
+  ldmud-full = callPackage ../by-name/ld/ldmud/package.nix {
     ipv6Support = true;
     mccpSupport = true;
     mysqlSupport = true;
