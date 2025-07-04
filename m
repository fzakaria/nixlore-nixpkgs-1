From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] php85: init at 8.5.1
Date: Fri, 04 Jul 2025 06:18:51 +0000
Message-ID: <422308.patch.016a54d519c9@nixpkgs.nixlore.dev>
In-Reply-To: <422308@nixpkgs.nixlore.dev>
References: <422308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422308/commits/016a54d519c929feeded8be834b9ab6f8a2cc5a5
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/8.5.nix     | 58 +++++++++++++++
 pkgs/development/interpreters/php/generic.nix |  3 +-
 pkgs/top-level/all-packages.nix               | 10 +++
 pkgs/top-level/php-packages.nix               | 72 +++++++++++++++++--
 4 files changed, 137 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/interpreters/php/8.5.nix

diff --git a/pkgs/development/interpreters/php/8.5.nix b/pkgs/development/interpreters/php/8.5.nix
new file mode 100644
index 000000000000..905706b7fdeb
--- /dev/null
+++ b/pkgs/development/interpreters/php/8.5.nix
@@ -0,0 +1,58 @@
+{ callPackage, ... }@_args:
+
+let
+  base = callPackage ./generic.nix (
+    _args
+    // {
+      version = "8.5.1";
+      hash = "sha256-VfQoxCbnJBdS6pr/8WC7ZMMqkyHL1tF9HBRbjfiCNzc=";
+    }
+  );
+in
+base.withExtensions (
+  { all, ... }:
+  with all;
+  [
+    bcmath
+    calendar
+    curl
+    ctype
+    dom
+    exif
+    fileinfo
+    filter
+    ftp
+    gd
+    gettext
+    gmp
+    iconv
+    intl
+    ldap
+    mbstring
+    mysqli
+    mysqlnd
+    opcache
+    openssl
+    pcntl
+    pdo
+    pdo_mysql
+    pdo_odbc
+    pdo_pgsql
+    pdo_sqlite
+    pgsql
+    posix
+    readline
+    session
+    simplexml
+    sockets
+    soap
+    sodium
+    sysvsem
+    sqlite3
+    tokenizer
+    xmlreader
+    xmlwriter
+    zip
+    zlib
+  ]
+)
diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index 6eb8ec596680..57a0f772257b 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -133,7 +133,8 @@ let
                   type = "${lib.optionalString (ext.zendExtension or false) "zend_"}extension";
                 in
                 lib.nameValuePair extName {
-                  text = "${type}=${ext}/lib/php/extensions/${extName}.so";
+                  text = lib.optionalString (ext.includeInPHPIniFile or true
+                  ) "${type}=${ext}/lib/php/extensions/${extName}.so";
                   deps = map getExtName phpDeps;
                 }
               ) (enabledExtensions ++ (getDepsRecursively enabledExtensions))
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1ce0720b47d2..c24c4001b14a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5573,6 +5573,16 @@ with pkgs;
   phpExtensions = recurseIntoAttrs php.extensions;
   phpPackages = recurseIntoAttrs php.packages;
 
+  # Import PHP85 interpreter, extensions and packages
+  php85 = callPackage ../development/interpreters/php/8.5.nix {
+    stdenv = if stdenv.cc.isClang then llvmPackages.stdenv else stdenv;
+    pcre2 = pcre2.override {
+      withJitSealloc = false; # See https://bugs.php.net/bug.php?id=78927 and https://bugs.php.net/bug.php?id=78630
+    };
+  };
+  php85Extensions = recurseIntoAttrs php85.extensions;
+  php85Packages = recurseIntoAttrs php85.packages;
+
   # Import PHP84 interpreter, extensions and packages
   php84 = callPackage ../development/interpreters/php/8.4.nix {
     stdenv = if stdenv.cc.isClang then llvmPackages.stdenv else stdenv;
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 793d2b49cde2..84745748eced 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -18,6 +18,7 @@
   gmp,
   html-tidy,
   icu73,
+  lexbor,
   libffi,
   libiconv,
   libkrb5,
@@ -30,7 +31,6 @@
   nix-update-script,
   oniguruma,
   openldap,
-  openssl_1_1,
   openssl,
   pam,
   pcre2,
@@ -58,6 +58,43 @@ lib.makeScope pkgs.newScope (
     builders = import ../build-support/php/builders {
       inherit callPackages callPackage buildPecl;
     };
+
+    lexborForPHP = (
+      lexbor.overrideAttrs (oldAttrs: {
+        env.NIX_CFLAGS_COMPILE =
+          (oldAttrs.NIX_CFLAGS_COMPILE or "")
+          + toString [
+            "-Wno-error=int-conversion"
+          ];
+        # TODO: Find a way to get these patches from `php` src.
+        patches = (oldAttrs.patches or [ ]) ++ [
+          (fetchpatch {
+            url = "https://raw.githubusercontent.com/php/php-src/refs/heads/PHP-8.5.0/ext/lexbor/patches/0001-Expose-line-and-column-information-for-use-in-PHP.patch";
+            hash = "sha256-xHz0JG+95D+aaUwVZRZvbibt+uMGiXLjlsZxyPnybiQ=";
+          })
+          (fetchpatch {
+            url = "https://raw.githubusercontent.com/php/php-src/refs/heads/PHP-8.5.0/ext/lexbor/patches/0002-Track-implied-added-nodes-for-options-use-in-PHP.patch";
+            hash = "sha256-8AWN46UZ0xXcUcPeO+fQ4/KZ5RfX8kGcWTYiSdRxtjE=";
+          })
+          (fetchpatch {
+            url = "https://raw.githubusercontent.com/php/php-src/refs/heads/PHP-8.5.0/ext/lexbor/patches/0003-Patch-utilities-and-data-structure-to-be-able-to-gen.patch";
+            hash = "sha256-L4b3zKRMzgeDgc6USurd0jLCQmONIpMzjBjaWbYsawI=";
+          })
+          (fetchpatch {
+            url = "https://raw.githubusercontent.com/php/php-src/refs/heads/PHP-8.5.0/ext/lexbor/patches/0004-Remove-unused-upper-case-tag-static-data.patch";
+            hash = "sha256-5SpBGUXGINhWQDdOtf/tjH8gPthL3e4mRHh7ZaophGY=";
+          })
+          (fetchpatch {
+            url = "https://raw.githubusercontent.com/php/php-src/refs/heads/PHP-8.5.0/ext/lexbor/patches/0005-Shrink-size-of-static-binary-search-tree.patch";
+            hash = "sha256-2Hhu6RGu5hBJjx+cfNsTiJQsuQy5KCcfvi3ed4Pzmv8=";
+          })
+          (fetchpatch {
+            url = "https://raw.githubusercontent.com/php/php-src/refs/heads/PHP-8.5.0/ext/lexbor/patches/0006-Patch-out-unused-CSS-style-code.patch";
+            hash = "sha256-aP6oAkw/CA+DdYlZRGhwJaKIuY6zt5IHFcxoz4x3xj8=";
+          })
+        ];
+      })
+    );
   in
   {
     buildPecl = callPackage ../build-support/php/build-pecl.nix {
@@ -113,6 +150,7 @@ lib.makeScope pkgs.newScope (
         zendExtension ? false,
         doCheck ? true,
         extName ? name,
+        includeInPHPIniFile ? true,
         ...
       }@args:
       stdenv.mkDerivation (
@@ -120,6 +158,7 @@ lib.makeScope pkgs.newScope (
         // {
           pname = "php-${name}";
           extensionName = extName;
+          inherit includeInPHPIniFile;
 
           outputs = [
             "out"
@@ -192,9 +231,13 @@ lib.makeScope pkgs.newScope (
             runHook preInstall
 
             mkdir -p $out/lib/php/extensions
+          ''
+          + lib.optionalString includeInPHPIniFile ''
             cp modules/${extName}.so $out/lib/php/extensions/${extName}.so
+          ''
+          + ''
             mkdir -p $dev/include
-            ${rsync}/bin/rsync -r --filter="+ */" \
+            ${lib.getExe rsync} -r --filter="+ */" \
                                   --filter="+ *.h" \
                                   --filter="- *" \
                                   --prune-empty-dirs \
@@ -278,8 +321,6 @@ lib.makeScope pkgs.newScope (
 
         ast = callPackage ../development/php-packages/ast { };
 
-        blackfire = callPackage ../by-name/bl/blackfire/php-probe.nix { };
-
         couchbase = callPackage ../development/php-packages/couchbase { };
 
         datadog_trace = callPackage ../development/php-packages/datadog_trace { };
@@ -406,6 +447,9 @@ lib.makeScope pkgs.newScope (
 
         zstd = callPackage ../development/php-packages/zstd { };
       }
+      // lib.optionalAttrs (lib.versionOlder php.version "8.5") {
+        blackfire = callPackage ../by-name/bl/blackfire/php-probe.nix { };
+      }
       // lib.optionalAttrs config.allowAliases {
         php-spx = throw "php-spx is deprecated, use spx instead";
         openssl-legacy = throw "openssl-legacy has been removed";
@@ -443,7 +487,11 @@ lib.makeScope pkgs.newScope (
             { name = "dba"; }
             {
               name = "dom";
-              buildInputs = [ libxml2 ];
+              internalDeps = lib.optionals (lib.versionAtLeast php.version "8.5") [ php.extensions.lexbor ];
+              buildInputs = [
+                libxml2
+                lexborForPHP
+              ];
               configureFlags = [
                 "--enable-dom"
               ];
@@ -585,6 +633,7 @@ lib.makeScope pkgs.newScope (
             }
             {
               name = "opcache";
+              includeInPHPIniFile = false;
               buildInputs = [
                 pcre2
               ]
@@ -756,6 +805,13 @@ lib.makeScope pkgs.newScope (
               name = "tokenizer";
               patches = [ ../development/interpreters/php/fix-tokenizer-php81.patch ];
             }
+            {
+              name = "uri";
+              includeInPHPIniFile = false;
+              buildInputs = [
+                lexborForPHP
+              ];
+            }
             {
               name = "xml";
               buildInputs = [ libxml2 ];
@@ -839,6 +895,12 @@ lib.makeScope pkgs.newScope (
                 "--with-kerberos"
               ];
             }
+          ]
+          ++ lib.optionals (lib.versionAtLeast php.version "8.5") [
+            {
+              name = "lexbor";
+              includeInPHPIniFile = false;
+            }
           ];
 
           # Convert the list of attrs:
