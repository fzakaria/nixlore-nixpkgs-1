From: "rczb" <rc-zb@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] racket-minimal: fix docs failure for lack of SQLite
Date: Thu, 23 Jan 2025 03:15:53 +0000
Message-ID: <375992.patch.9f953c133d4b@nixpkgs.nixlore.dev>
In-Reply-To: <375992@nixpkgs.nixlore.dev>
References: <375992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375992/commits/9f953c133d4ba0608f9b0bee2b5b1aa66a67d258
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../racket/configure-installation.rkt         | 27 +++++++++
 .../interpreters/racket/default.nix           | 55 +++++--------------
 .../interpreters/racket/minimal.nix           | 29 +++++-----
 3 files changed, 53 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/development/interpreters/racket/configure-installation.rkt

diff --git a/pkgs/development/interpreters/racket/configure-installation.rkt b/pkgs/development/interpreters/racket/configure-installation.rkt
new file mode 100644
index 000000000000..ffc72b14d243
--- /dev/null
+++ b/pkgs/development/interpreters/racket/configure-installation.rkt
@@ -0,0 +1,27 @@
+#lang racket/base
+(require
+ racket/function
+ racket/list
+ racket/pretty
+ racket/string
+ setup/dirs
+ )
+
+(define config-file (build-path (find-config-dir) "config.rktd"))
+
+(define lib-paths
+  ((compose remove-duplicates
+            (curry map (curryr string-trim "-L" #:right? #f))
+            (curry filter (curryr string-prefix? "-L"))
+            string-split)
+   (getenv "NIX_LDFLAGS")))
+
+(define config
+  (let* ([prev-config (read-installation-configuration-table)]
+         [prev-lib-search-dirs (hash-ref prev-config 'lib-search-dirs '(#f))]
+         [lib-search-dirs (remove-duplicates (append lib-paths prev-lib-search-dirs))])
+    (hash-set prev-config 'lib-search-dirs lib-search-dirs)))
+
+(call-with-output-file config-file
+  #:exists 'replace
+  (curry pretty-write config))
diff --git a/pkgs/development/interpreters/racket/default.nix b/pkgs/development/interpreters/racket/default.nix
index adefea1dd036..2f624f400611 100644
--- a/pkgs/development/interpreters/racket/default.nix
+++ b/pkgs/development/interpreters/racket/default.nix
@@ -4,8 +4,6 @@
   fetchurl,
   racket-minimal,
 
-  openssl,
-
   cairo,
   fontconfig,
   glib,
@@ -17,7 +15,6 @@
   libpng,
   makeFontsConf,
   pango,
-  sqlite,
   unixODBC,
   wrapGAppsHook3,
 
@@ -38,23 +35,6 @@ let
 
   manifest = lib.importJSON ./manifest.json;
   inherit (stdenv.hostPlatform) isDarwin;
-
-  runtimeDeps = [
-    openssl
-  ];
-
-  mainDistDeps = [
-    (if isDarwin then libiodbc else unixODBC)
-    cairo
-    fontconfig
-    glib
-    gtk3
-    libGL
-    libjpeg
-    libpng
-    pango
-    sqlite
-  ];
 in
 
 minimal.overrideAttrs (
@@ -64,13 +44,25 @@ minimal.overrideAttrs (
       inherit (manifest.full) sha256;
     };
 
+    buildInputs = prevAttrs.buildInputs ++ [
+      (if isDarwin then libiodbc else unixODBC)
+      cairo
+      fontconfig.lib
+      glib
+      gtk3
+      libGL
+      libjpeg
+      libpng
+      pango
+    ];
+
     nativeBuildInputs = [
       wrapGAppsHook3
     ];
 
     preBuild =
       let
-        libPaths = makeLibPaths mainDistDeps;
+        libPaths = makeLibPaths finalAttrs.buildInputs;
         libPathsVar = if isDarwin then "DYLD_FALLBACK_LIBRARY_PATH" else "LD_LIBRARY_PATH";
       in
       /*
@@ -92,27 +84,6 @@ minimal.overrideAttrs (
       gappsWrapperArgs+=("--set" "LOCALE_ARCHIVE" "${glibcLocales}/lib/locale/locale-archive")
     '';
 
-    postFixup =
-      let
-        libPaths = makeLibPaths (runtimeDeps ++ mainDistDeps);
-      in
-      ''
-        $out/bin/racket -f - <<EOF
-        (require setup/dirs)
-
-        (define config-path (build-path (find-config-dir) "config.rktd"))
-
-        (define prev-config (with-input-from-file config-path read))
-        (define prev-lib-search-dirs (hash-ref prev-config 'lib-search-dirs '(#f)))
-
-        (define lib-search-dirs (append '(${libPaths}) prev-lib-search-dirs))
-        (define config (hash-set prev-config 'lib-search-dirs lib-search-dirs))
-
-        (with-output-to-file config-path (thunk (pretty-write config))
-          #:exists 'replace)
-        EOF
-      '';
-
     passthru =
       let
         notUpdated = x: !builtins.isAttrs x || lib.isDerivation x;
diff --git a/pkgs/development/interpreters/racket/minimal.nix b/pkgs/development/interpreters/racket/minimal.nix
index c1abd3f983b1..60e33859afee 100644
--- a/pkgs/development/interpreters/racket/minimal.nix
+++ b/pkgs/development/interpreters/racket/minimal.nix
@@ -8,6 +8,7 @@
   lz4,
   ncurses,
   openssl,
+  sqlite,
 
   disableDocs ? false,
 
@@ -35,6 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
     libz
     lz4
     ncurses
+    openssl
+    sqlite.out
   ];
 
   patches = lib.optionals isDarwin [
@@ -86,22 +89,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontStrip = isDarwin;
 
-  postFixup = ''
-    $out/bin/racket -f - <<EOF
-    (require setup/dirs)
-
-    (define config-path (build-path (find-config-dir) "config.rktd"))
-
-    (define prev-config (with-input-from-file config-path read))
-    (define prev-lib-search-dirs (hash-ref prev-config 'lib-search-dirs '(#f)))
-
-    (define lib-search-dirs (append '("${lib.getLib openssl}/lib") prev-lib-search-dirs))
-    (define config (hash-set prev-config 'lib-search-dirs lib-search-dirs))
-
-    (with-output-to-file config-path (thunk (pretty-write config))
-      #:exists 'replace)
-    EOF
-  '';
+  postFixup =
+    let
+      configureInstallation = builtins.path {
+        name = "configure-installation.rkt";
+        path = ./configure-installation.rkt;
+      };
+    in
+    ''
+      $out/bin/racket -U -u ${configureInstallation}
+    '';
 
   passthru = {
     # Functionalities #
