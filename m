From: "rczb" <rc-zb@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] racket, racket-minimal: move to pkgs/by-name
Date: Sun, 18 May 2025 04:14:28 +0000
Message-ID: <408242.patch.84047a3142a9@nixpkgs.nixlore.dev>
In-Reply-To: <408242@nixpkgs.nixlore.dev>
References: <408242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408242/commits/84047a3142a9ac2f17957aec8e35a5d97a80decb
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ra/racket/configure-installation.rkt      |  27 +++
 pkgs/by-name/ra/racket/manifest.json          |  11 ++
 pkgs/by-name/ra/racket/minimal.nix            | 180 ++++++++++++++++++
 pkgs/by-name/ra/racket/package.nix            | 125 ++++++++++++
 .../ra/racket/patches/force-cs-variant.patch  |  12 ++
 .../force-remove-codesign-then-add.patch      |  10 +
 .../by-name/ra/racket/tests/draw-crossing.nix |  18 ++
 .../racket/tests/get-version-and-variant.nix  |  45 +++++
 pkgs/by-name/ra/racket/tests/load-openssl.nix |  15 ++
 .../ra/racket/tests/nix-write-script.nix      |  26 +++
 .../ra/racket/tests/write-greeting.nix        |  23 +++
 pkgs/by-name/ra/racket/update.py              |  73 +++++++
 .../racket/configure-installation.rkt         |  27 ---
 .../interpreters/racket/default.nix           | 125 ------------
 .../interpreters/racket/manifest.json         |  11 --
 .../interpreters/racket/minimal.nix           | 180 ------------------
 .../racket/patches/force-cs-variant.patch     |  12 --
 .../force-remove-codesign-then-add.patch      |  10 -
 .../racket/tests/draw-crossing.nix            |  18 --
 .../racket/tests/get-version-and-variant.nix  |  45 -----
 .../racket/tests/load-openssl.nix             |  15 --
 .../racket/tests/nix-write-script.nix         |  26 ---
 .../racket/tests/write-greeting.nix           |  23 ---
 .../development/interpreters/racket/update.py |  73 -------
 pkgs/top-level/all-packages.nix               |   3 +-
 25 files changed, 566 insertions(+), 567 deletions(-)
 create mode 100644 pkgs/by-name/ra/racket/configure-installation.rkt
 create mode 100644 pkgs/by-name/ra/racket/manifest.json
 create mode 100644 pkgs/by-name/ra/racket/minimal.nix
 create mode 100644 pkgs/by-name/ra/racket/package.nix
 create mode 100644 pkgs/by-name/ra/racket/patches/force-cs-variant.patch
 create mode 100644 pkgs/by-name/ra/racket/patches/force-remove-codesign-then-add.patch
 create mode 100644 pkgs/by-name/ra/racket/tests/draw-crossing.nix
 create mode 100644 pkgs/by-name/ra/racket/tests/get-version-and-variant.nix
 create mode 100644 pkgs/by-name/ra/racket/tests/load-openssl.nix
 create mode 100644 pkgs/by-name/ra/racket/tests/nix-write-script.nix
 create mode 100644 pkgs/by-name/ra/racket/tests/write-greeting.nix
 create mode 100755 pkgs/by-name/ra/racket/update.py
 delete mode 100644 pkgs/development/interpreters/racket/configure-installation.rkt
 delete mode 100644 pkgs/development/interpreters/racket/default.nix
 delete mode 100644 pkgs/development/interpreters/racket/manifest.json
 delete mode 100644 pkgs/development/interpreters/racket/minimal.nix
 delete mode 100644 pkgs/development/interpreters/racket/patches/force-cs-variant.patch
 delete mode 100644 pkgs/development/interpreters/racket/patches/force-remove-codesign-then-add.patch
 delete mode 100644 pkgs/development/interpreters/racket/tests/draw-crossing.nix
 delete mode 100644 pkgs/development/interpreters/racket/tests/get-version-and-variant.nix
 delete mode 100644 pkgs/development/interpreters/racket/tests/load-openssl.nix
 delete mode 100644 pkgs/development/interpreters/racket/tests/nix-write-script.nix
 delete mode 100644 pkgs/development/interpreters/racket/tests/write-greeting.nix
 delete mode 100755 pkgs/development/interpreters/racket/update.py

diff --git a/pkgs/by-name/ra/racket/configure-installation.rkt b/pkgs/by-name/ra/racket/configure-installation.rkt
new file mode 100644
index 000000000000..ffc72b14d243
--- /dev/null
+++ b/pkgs/by-name/ra/racket/configure-installation.rkt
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
diff --git a/pkgs/by-name/ra/racket/manifest.json b/pkgs/by-name/ra/racket/manifest.json
new file mode 100644
index 000000000000..e7250d32f99d
--- /dev/null
+++ b/pkgs/by-name/ra/racket/manifest.json
@@ -0,0 +1,11 @@
+{
+  "version": "8.17",
+  "full": {
+    "filename": "racket-8.17-src.tgz",
+    "sha256": "44431395138f7b8c5e67d416ff063b8fb6ce056f4c4f0fda27b7b1ec58bfa33b"
+  },
+  "minimal": {
+    "filename": "racket-minimal-8.17-src.tgz",
+    "sha256": "4acb365869290881fa07c69588cfa8b2dc1000bdc69955d70964b0b1e76b71ba"
+  }
+}
diff --git a/pkgs/by-name/ra/racket/minimal.nix b/pkgs/by-name/ra/racket/minimal.nix
new file mode 100644
index 000000000000..8d85729c2a58
--- /dev/null
+++ b/pkgs/by-name/ra/racket/minimal.nix
@@ -0,0 +1,180 @@
+{
+  lib,
+  stdenv,
+  fetchpatch,
+  fetchurl,
+
+  libiconvReal,
+  libz,
+  lz4,
+  ncurses,
+  openssl,
+  sqlite,
+
+  disableDocs ? false,
+
+  callPackage,
+  writers,
+}:
+
+let
+  manifest = lib.importJSON ./manifest.json;
+
+  inherit (stdenv.hostPlatform) isDarwin;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "racket";
+  inherit (manifest) version;
+
+  src = fetchurl {
+    url = "https://mirror.racket-lang.org/installers/${manifest.version}/${manifest.minimal.filename}";
+    inherit (manifest.minimal) sha256;
+  };
+
+  buildInputs = [
+    libiconvReal
+    libz
+    lz4
+    ncurses
+    openssl
+    sqlite.out
+  ];
+
+  patches = lib.optionals isDarwin [
+    /*
+      The entry point binary $out/bin/racket is codesigned at least once. The
+      following error is triggered as a result.
+      (error 'add-ad-hoc-signature "file already has a signature")
+      We always remove the existing signature then call add-ad-hoc-signature to
+      circumvent this error.
+    */
+    ./patches/force-remove-codesign-then-add.patch
+
+    (fetchpatch {
+      name = "darwin-cs-preprocess.patch";
+      url = "https://github.com/racket/racket/commit/ee9fb20a10a1a8e36650681afcafe99f0b044423.patch";
+      hash = "sha256-9aTRzfd3dwznfJg0fwsjhN4SYgXncrGyBCbcmKlxlio=";
+      stripLen = 1;
+    })
+  ];
+
+  preConfigure =
+    /*
+      The configure script forces using `libtool -o` as AR on Darwin. But, the
+      `-o` option is only available from Apple libtool. GNU ar works here.
+    */
+    lib.optionalString isDarwin ''
+      substituteInPlace src/ChezScheme/zlib/configure \
+          --replace-fail 'ARFLAGS="-o"' 'AR=ar; ARFLAGS="rc"'
+    ''
+    + ''
+      mkdir src/build
+      cd src/build
+    '';
+
+  configureScript = "../configure";
+
+  configureFlags =
+    [
+      # > docs failure: ftype-ref: ftype mismatch for #<ftype-pointer>
+      # "--enable-check"
+      "--enable-csonly"
+      "--enable-liblz4"
+      "--enable-libz"
+    ]
+    ++ lib.optional disableDocs "--disable-docs"
+    ++ lib.optionals (!(finalAttrs.dontDisableStatic or false)) [
+      # instead of `--disable-static` that `stdenv` assumes
+      "--disable-libs"
+      # "not currently supported" in `configure --help-cs` but still emphasized in README
+      "--enable-shared"
+    ]
+    ++ lib.optionals isDarwin [
+      "--disable-strip"
+      # "use Unix style (e.g., use Gtk) for Mac OS", which eliminates many problems
+      "--enable-xonx"
+    ];
+
+  # The upstream script builds static libraries by default.
+  dontAddStaticConfigureFlags = true;
+
+  dontStrip = isDarwin;
+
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
+
+  passthru = {
+    # Functionalities #
+    updateScript = {
+      command = ./update.py;
+      attrPath = "racket";
+      supportedFeatures = [ "commit" ];
+    };
+    writeScript =
+      nameOrPath:
+      {
+        libraries ? [ ],
+        ...
+      }@config:
+      assert lib.assertMsg (libraries == [ ]) "library integration for Racket has not been implemented";
+      writers.makeScriptWriter (
+        builtins.removeAttrs config [ "libraries" ]
+        // {
+          interpreter = "${lib.getExe finalAttrs.finalPackage}";
+        }
+      ) nameOrPath;
+    writeScriptBin = name: finalAttrs.passthru.writeScript "/bin/${name}";
+
+    # Tests #
+    tests = builtins.mapAttrs (name: path: callPackage path { racket = finalAttrs.finalPackage; }) {
+      ## Basic ##
+      write-greeting = ./tests/write-greeting.nix;
+      get-version-and-variant = ./tests/get-version-and-variant.nix;
+      load-openssl = ./tests/load-openssl.nix;
+
+      ## Nixpkgs supports ##
+      nix-write-script = ./tests/nix-write-script.nix;
+    };
+  };
+
+  meta = {
+    description = "Programmable programming language (minimal distribution)";
+    longDescription = ''
+      Racket is a full-spectrum programming language. It goes beyond
+      Lisp and Scheme with dialects that support objects, types,
+      laziness, and more. Racket enables programmers to link
+      components written in different dialects, and it empowers
+      programmers to create new, project-specific dialects. Racket's
+      libraries support applications from web servers and databases to
+      GUIs and charts.
+
+      This minimal distribution includes just enough of Racket that you can
+      use `raco pkg` to install more.
+    '';
+    homepage = "https://racket-lang.org/";
+    changelog = "https://github.com/racket/racket/releases/tag/v${finalAttrs.version}";
+    /*
+      > Racket is distributed under the MIT license and the Apache version 2.0
+      > license, at your option.
+
+      > The Racket runtime system embeds Chez Scheme, which is distributed
+      > under the Apache version 2.0 license.
+    */
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ rc-zb ];
+    mainProgram = "racket";
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/ra/racket/package.nix b/pkgs/by-name/ra/racket/package.nix
new file mode 100644
index 000000000000..45ee63f0ec7e
--- /dev/null
+++ b/pkgs/by-name/ra/racket/package.nix
@@ -0,0 +1,125 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  racket-minimal,
+
+  cairo,
+  fontconfig,
+  glib,
+  glibcLocales,
+  gtk3,
+  libGL,
+  libiodbc,
+  libjpeg,
+  libpng,
+  makeFontsConf,
+  pango,
+  unixODBC,
+  wrapGAppsHook3,
+
+  disableDocs ? false,
+
+  callPackage,
+}:
+
+let
+  minimal = racket-minimal.override { inherit disableDocs; };
+
+  makeLibPaths = lib.concatMapStringsSep " " (
+    lib.flip lib.pipe [
+      lib.getLib
+      (x: ''"${x}/lib"'')
+    ]
+  );
+
+  manifest = lib.importJSON ./manifest.json;
+  inherit (stdenv.hostPlatform) isDarwin;
+in
+
+minimal.overrideAttrs (
+  finalAttrs: prevAttrs: {
+    src = fetchurl {
+      url = "https://mirror.racket-lang.org/installers/${manifest.version}/${manifest.full.filename}";
+      inherit (manifest.full) sha256;
+    };
+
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
+    nativeBuildInputs = [
+      wrapGAppsHook3
+    ];
+
+    patches = prevAttrs.patches or [ ] ++ [
+      /*
+        Hardcode variant detection because nixpkgs wraps the Racket binary making it
+        fail to detect its variant at runtime.
+        https://github.com/NixOS/nixpkgs/issues/114993#issuecomment-812951247
+      */
+      ./patches/force-cs-variant.patch
+    ];
+
+    preBuild =
+      let
+        libPaths = makeLibPaths finalAttrs.buildInputs;
+        libPathsVar = if isDarwin then "DYLD_FALLBACK_LIBRARY_PATH" else "LD_LIBRARY_PATH";
+      in
+      /*
+        Makes FFIs available for setting up `main-distribution` and its
+        dependencies, which is integrated into the build process of Racket
+      */
+      ''
+        for lib_path in ${libPaths}; do
+            addToSearchPath ${libPathsVar} $lib_path
+        done
+      ''
+      # Fixes Fontconfig errors
+      + ''
+        export FONTCONFIG_FILE=${makeFontsConf { fontDirectories = [ ]; }}
+        export XDG_CACHE_HOME=$(mktemp -d)
+      '';
+
+    preFixup = lib.optionalString (!isDarwin) ''
+      gappsWrapperArgs+=("--set" "LOCALE_ARCHIVE" "${glibcLocales}/lib/locale/locale-archive")
+    '';
+
+    passthru =
+      let
+        notUpdated = x: !builtins.isAttrs x || lib.isDerivation x;
+        stopPred =
+          _: lhs: rhs:
+          notUpdated lhs || notUpdated rhs;
+      in
+      lib.recursiveUpdateUntil stopPred prevAttrs.passthru {
+        tests = builtins.mapAttrs (name: path: callPackage path { racket = finalAttrs.finalPackage; }) {
+          ## `main-distribution` ##
+          draw-crossing = ./tests/draw-crossing.nix;
+        };
+      };
+
+    meta = prevAttrs.meta // {
+      description = "Programmable programming language";
+      longDescription = ''
+        Racket is a full-spectrum programming language. It goes beyond
+        Lisp and Scheme with dialects that support objects, types,
+        laziness, and more. Racket enables programmers to link
+        components written in different dialects, and it empowers
+        programmers to create new, project-specific dialects. Racket's
+        libraries support applications from web servers and databases to
+        GUIs and charts.
+      '';
+      platforms = lib.platforms.unix;
+      badPlatforms = lib.platforms.darwin;
+    };
+  }
+)
diff --git a/pkgs/by-name/ra/racket/patches/force-cs-variant.patch b/pkgs/by-name/ra/racket/patches/force-cs-variant.patch
new file mode 100644
index 000000000000..52bb537a1f06
--- /dev/null
+++ b/pkgs/by-name/ra/racket/patches/force-cs-variant.patch
@@ -0,0 +1,12 @@
+--- old/collects/setup/variant.rkt
++++ new/collects/setup/variant.rkt
+@@ -7,7 +7,8 @@
+ (provide variant-suffix
+          script-variant?)
+
+-(define plain-variant
++(define plain-variant 'cs)
++#;(define plain-variant
+   (delay/sync
+    (cond
+      [(cross-installation?)
diff --git a/pkgs/by-name/ra/racket/patches/force-remove-codesign-then-add.patch b/pkgs/by-name/ra/racket/patches/force-remove-codesign-then-add.patch
new file mode 100644
index 000000000000..98e2cb102db9
--- /dev/null
+++ b/pkgs/by-name/ra/racket/patches/force-remove-codesign-then-add.patch
@@ -0,0 +1,10 @@
+--- old/src/mac/codesign.rkt
++++ new/src/mac/codesign.rkt
+@@ -18,6 +18,6 @@
+    file))
+ 
+ (void
+- (if remove?
++ (begin
+      (remove-signature file)
+      (add-ad-hoc-signature file)))
diff --git a/pkgs/by-name/ra/racket/tests/draw-crossing.nix b/pkgs/by-name/ra/racket/tests/draw-crossing.nix
new file mode 100644
index 000000000000..a4f0fabfe685
--- /dev/null
+++ b/pkgs/by-name/ra/racket/tests/draw-crossing.nix
@@ -0,0 +1,18 @@
+{ runCommandLocal, racket }:
+
+runCommandLocal "racket-test-draw-crossing"
+  {
+    nativeBuildInputs = [ racket ];
+  }
+  ''
+    racket -f - <<EOF
+    (require racket/draw)
+
+    (define target (make-bitmap 64 64))
+    (define dc (new bitmap-dc% [bitmap target]))
+    (send dc draw-line 0 0 64 64)
+    (send dc draw-line 0 64 64 0)
+
+    (send target save-file (getenv "out") 'png)
+    EOF
+  ''
diff --git a/pkgs/by-name/ra/racket/tests/get-version-and-variant.nix b/pkgs/by-name/ra/racket/tests/get-version-and-variant.nix
new file mode 100644
index 000000000000..870542f8f6c0
--- /dev/null
+++ b/pkgs/by-name/ra/racket/tests/get-version-and-variant.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  runCommandLocal,
+  racket,
+}:
+
+runCommandLocal "racket-test-get-version-and-variant"
+  {
+    nativeBuildInputs = [ racket ];
+  }
+  (
+    lib.concatLines (
+      builtins.map
+        (
+          { expectation, output }:
+          ''
+            expectation="${expectation}"
+
+            output="${output}"
+
+            if test "$output" != "$expectation"; then
+                echo "output mismatch: expected ''${expectation}, but got ''${output}"
+                exit 1
+            fi
+          ''
+        )
+        [
+          {
+            expectation = racket.version;
+            output = "$(racket -e '(display (version))')";
+          }
+          {
+            expectation = "cs";
+            output = "$(racket -e '(require launcher/launcher) (display (current-launcher-variant))')";
+          }
+          {
+            expectation = "${lib.getExe racket}";
+            output = "$(racket -e '(require compiler/find-exe) (display (find-exe))')";
+          }
+        ]
+    )
+    + ''
+      touch $out
+    ''
+  )
diff --git a/pkgs/by-name/ra/racket/tests/load-openssl.nix b/pkgs/by-name/ra/racket/tests/load-openssl.nix
new file mode 100644
index 000000000000..1306f2179586
--- /dev/null
+++ b/pkgs/by-name/ra/racket/tests/load-openssl.nix
@@ -0,0 +1,15 @@
+{ runCommandLocal, racket }:
+
+runCommandLocal "racket-test-load-openssl"
+  {
+    nativeBuildInputs = [ racket ];
+  }
+  ''
+    racket -f - <<EOF
+    (require openssl)
+    (unless ssl-available?
+      (raise ssl-load-fail-reason))
+    EOF
+
+    touch $out
+  ''
diff --git a/pkgs/by-name/ra/racket/tests/nix-write-script.nix b/pkgs/by-name/ra/racket/tests/nix-write-script.nix
new file mode 100644
index 000000000000..5fa50ea19587
--- /dev/null
+++ b/pkgs/by-name/ra/racket/tests/nix-write-script.nix
@@ -0,0 +1,26 @@
+{ runCommandLocal, racket }:
+
+let
+  script = racket.writeScript "racket-test-nix-write-script-the-script" { } ''
+    #lang racket/base
+    (display "success")
+    (newline)
+  '';
+in
+
+runCommandLocal "racket-test-nix-write-script"
+  {
+    nativeBuildInputs = [ racket ];
+  }
+  ''
+    expectation="success"
+
+    output="$(${script})"
+
+    if test "$output" != "$expectation"; then
+        echo "output mismatch: expected ''${expectation}, but got ''${output}"
+        exit 1
+    fi
+
+    touch $out
+  ''
diff --git a/pkgs/by-name/ra/racket/tests/write-greeting.nix b/pkgs/by-name/ra/racket/tests/write-greeting.nix
new file mode 100644
index 000000000000..33ccdc924d6b
--- /dev/null
+++ b/pkgs/by-name/ra/racket/tests/write-greeting.nix
@@ -0,0 +1,23 @@
+{ runCommandLocal, racket }:
+
+runCommandLocal "racket-test-write-greeting"
+  {
+    nativeBuildInputs = [ racket ];
+  }
+  ''
+    expectation="Hello, world!"
+
+    racket -f - <<EOF
+    (with-output-to-file (getenv "out")
+      (lambda ()
+        (display "Hello, world!")
+        (newline)))
+    EOF
+
+    output="$(cat $out)"
+
+    if test "$output" != "$expectation"; then
+        echo "output mismatch: expected ''${expectation}, but got ''${output}"
+        exit 1
+    fi
+  ''
diff --git a/pkgs/by-name/ra/racket/update.py b/pkgs/by-name/ra/racket/update.py
new file mode 100755
index 000000000000..284c77bce1d6
--- /dev/null
+++ b/pkgs/by-name/ra/racket/update.py
@@ -0,0 +1,73 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i python3 --packages 'python3.withPackages (ps: with ps; [ requests beautifulsoup4 ])'
+import os
+import re
+import json
+import requests
+from bs4 import BeautifulSoup
+
+SITE = "https://download.racket-lang.org"
+MANIFEST_FILENAME = "manifest.json"
+
+def find_info(table, group_name, subgroup_name):
+    group = table.find(
+        string=re.compile("^{}\\s*".format(group_name))
+       ).find_parent("tr", class_="group")
+    subgroup = group.find_next(
+        string=re.compile("^{}\\s*".format(subgroup_name))
+       ).find_parent(class_="subgroup")
+    link = subgroup.find_next(
+        "a",
+        class_="installer",
+        string="Source"
+       )
+    filename = link["href"].split("/")[1]
+    sha256 = link.find_next(class_="checksum").string
+
+    return {
+        "filename": filename,
+        "sha256": sha256,
+    }
+
+os.chdir(os.path.dirname(os.path.abspath(__file__)))
+
+prev_version = os.environ["UPDATE_NIX_OLD_VERSION"]
+
+homepage = BeautifulSoup(requests.get(SITE).text, "html.parser")
+
+version = homepage.find(
+    "h3",
+    string=re.compile("^Version \\d+\\.\\d+")
+).string.split()[1]
+if version == prev_version:
+    raise Exception("no newer version available")
+
+down_page_path = homepage.find(
+    "a",
+    string="More Installers and Checksums"
+)["href"]
+down_page = BeautifulSoup(requests.get(SITE + "/" + down_page_path).text, "html.parser")
+down_table = down_page.find(class_="download-table")
+
+full = find_info(down_table, "Racket", "Unix")
+minimal = find_info(down_table, "Minimal Racket", "All Platforms")
+
+with open(MANIFEST_FILENAME, "w", encoding="utf-8") as f:
+    json.dump({
+        "version": version,
+        "full": full,
+        "minimal": minimal,
+    }, f, indent=2, ensure_ascii=False)
+    f.write("\n")
+
+print(json.dumps(
+    [
+        {
+            "attrPath": os.environ["UPDATE_NIX_ATTR_PATH"],
+            "oldVersion": prev_version,
+            "newVersion": version,
+            "files": [ os.path.abspath(MANIFEST_FILENAME) ],
+        },
+    ],
+    indent=2, ensure_ascii=False
+))
diff --git a/pkgs/development/interpreters/racket/configure-installation.rkt b/pkgs/development/interpreters/racket/configure-installation.rkt
deleted file mode 100644
index ffc72b14d243..000000000000
--- a/pkgs/development/interpreters/racket/configure-installation.rkt
+++ /dev/null
@@ -1,27 +0,0 @@
-#lang racket/base
-(require
- racket/function
- racket/list
- racket/pretty
- racket/string
- setup/dirs
- )
-
-(define config-file (build-path (find-config-dir) "config.rktd"))
-
-(define lib-paths
-  ((compose remove-duplicates
-            (curry map (curryr string-trim "-L" #:right? #f))
-            (curry filter (curryr string-prefix? "-L"))
-            string-split)
-   (getenv "NIX_LDFLAGS")))
-
-(define config
-  (let* ([prev-config (read-installation-configuration-table)]
-         [prev-lib-search-dirs (hash-ref prev-config 'lib-search-dirs '(#f))]
-         [lib-search-dirs (remove-duplicates (append lib-paths prev-lib-search-dirs))])
-    (hash-set prev-config 'lib-search-dirs lib-search-dirs)))
-
-(call-with-output-file config-file
-  #:exists 'replace
-  (curry pretty-write config))
diff --git a/pkgs/development/interpreters/racket/default.nix b/pkgs/development/interpreters/racket/default.nix
deleted file mode 100644
index 45ee63f0ec7e..000000000000
--- a/pkgs/development/interpreters/racket/default.nix
+++ /dev/null
@@ -1,125 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  racket-minimal,
-
-  cairo,
-  fontconfig,
-  glib,
-  glibcLocales,
-  gtk3,
-  libGL,
-  libiodbc,
-  libjpeg,
-  libpng,
-  makeFontsConf,
-  pango,
-  unixODBC,
-  wrapGAppsHook3,
-
-  disableDocs ? false,
-
-  callPackage,
-}:
-
-let
-  minimal = racket-minimal.override { inherit disableDocs; };
-
-  makeLibPaths = lib.concatMapStringsSep " " (
-    lib.flip lib.pipe [
-      lib.getLib
-      (x: ''"${x}/lib"'')
-    ]
-  );
-
-  manifest = lib.importJSON ./manifest.json;
-  inherit (stdenv.hostPlatform) isDarwin;
-in
-
-minimal.overrideAttrs (
-  finalAttrs: prevAttrs: {
-    src = fetchurl {
-      url = "https://mirror.racket-lang.org/installers/${manifest.version}/${manifest.full.filename}";
-      inherit (manifest.full) sha256;
-    };
-
-    buildInputs = prevAttrs.buildInputs ++ [
-      (if isDarwin then libiodbc else unixODBC)
-      cairo
-      fontconfig.lib
-      glib
-      gtk3
-      libGL
-      libjpeg
-      libpng
-      pango
-    ];
-
-    nativeBuildInputs = [
-      wrapGAppsHook3
-    ];
-
-    patches = prevAttrs.patches or [ ] ++ [
-      /*
-        Hardcode variant detection because nixpkgs wraps the Racket binary making it
-        fail to detect its variant at runtime.
-        https://github.com/NixOS/nixpkgs/issues/114993#issuecomment-812951247
-      */
-      ./patches/force-cs-variant.patch
-    ];
-
-    preBuild =
-      let
-        libPaths = makeLibPaths finalAttrs.buildInputs;
-        libPathsVar = if isDarwin then "DYLD_FALLBACK_LIBRARY_PATH" else "LD_LIBRARY_PATH";
-      in
-      /*
-        Makes FFIs available for setting up `main-distribution` and its
-        dependencies, which is integrated into the build process of Racket
-      */
-      ''
-        for lib_path in ${libPaths}; do
-            addToSearchPath ${libPathsVar} $lib_path
-        done
-      ''
-      # Fixes Fontconfig errors
-      + ''
-        export FONTCONFIG_FILE=${makeFontsConf { fontDirectories = [ ]; }}
-        export XDG_CACHE_HOME=$(mktemp -d)
-      '';
-
-    preFixup = lib.optionalString (!isDarwin) ''
-      gappsWrapperArgs+=("--set" "LOCALE_ARCHIVE" "${glibcLocales}/lib/locale/locale-archive")
-    '';
-
-    passthru =
-      let
-        notUpdated = x: !builtins.isAttrs x || lib.isDerivation x;
-        stopPred =
-          _: lhs: rhs:
-          notUpdated lhs || notUpdated rhs;
-      in
-      lib.recursiveUpdateUntil stopPred prevAttrs.passthru {
-        tests = builtins.mapAttrs (name: path: callPackage path { racket = finalAttrs.finalPackage; }) {
-          ## `main-distribution` ##
-          draw-crossing = ./tests/draw-crossing.nix;
-        };
-      };
-
-    meta = prevAttrs.meta // {
-      description = "Programmable programming language";
-      longDescription = ''
-        Racket is a full-spectrum programming language. It goes beyond
-        Lisp and Scheme with dialects that support objects, types,
-        laziness, and more. Racket enables programmers to link
-        components written in different dialects, and it empowers
-        programmers to create new, project-specific dialects. Racket's
-        libraries support applications from web servers and databases to
-        GUIs and charts.
-      '';
-      platforms = lib.platforms.unix;
-      badPlatforms = lib.platforms.darwin;
-    };
-  }
-)
diff --git a/pkgs/development/interpreters/racket/manifest.json b/pkgs/development/interpreters/racket/manifest.json
deleted file mode 100644
index e7250d32f99d..000000000000
--- a/pkgs/development/interpreters/racket/manifest.json
+++ /dev/null
@@ -1,11 +0,0 @@
-{
-  "version": "8.17",
-  "full": {
-    "filename": "racket-8.17-src.tgz",
-    "sha256": "44431395138f7b8c5e67d416ff063b8fb6ce056f4c4f0fda27b7b1ec58bfa33b"
-  },
-  "minimal": {
-    "filename": "racket-minimal-8.17-src.tgz",
-    "sha256": "4acb365869290881fa07c69588cfa8b2dc1000bdc69955d70964b0b1e76b71ba"
-  }
-}
diff --git a/pkgs/development/interpreters/racket/minimal.nix b/pkgs/development/interpreters/racket/minimal.nix
deleted file mode 100644
index 8d85729c2a58..000000000000
--- a/pkgs/development/interpreters/racket/minimal.nix
+++ /dev/null
@@ -1,180 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchpatch,
-  fetchurl,
-
-  libiconvReal,
-  libz,
-  lz4,
-  ncurses,
-  openssl,
-  sqlite,
-
-  disableDocs ? false,
-
-  callPackage,
-  writers,
-}:
-
-let
-  manifest = lib.importJSON ./manifest.json;
-
-  inherit (stdenv.hostPlatform) isDarwin;
-in
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "racket";
-  inherit (manifest) version;
-
-  src = fetchurl {
-    url = "https://mirror.racket-lang.org/installers/${manifest.version}/${manifest.minimal.filename}";
-    inherit (manifest.minimal) sha256;
-  };
-
-  buildInputs = [
-    libiconvReal
-    libz
-    lz4
-    ncurses
-    openssl
-    sqlite.out
-  ];
-
-  patches = lib.optionals isDarwin [
-    /*
-      The entry point binary $out/bin/racket is codesigned at least once. The
-      following error is triggered as a result.
-      (error 'add-ad-hoc-signature "file already has a signature")
-      We always remove the existing signature then call add-ad-hoc-signature to
-      circumvent this error.
-    */
-    ./patches/force-remove-codesign-then-add.patch
-
-    (fetchpatch {
-      name = "darwin-cs-preprocess.patch";
-      url = "https://github.com/racket/racket/commit/ee9fb20a10a1a8e36650681afcafe99f0b044423.patch";
-      hash = "sha256-9aTRzfd3dwznfJg0fwsjhN4SYgXncrGyBCbcmKlxlio=";
-      stripLen = 1;
-    })
-  ];
-
-  preConfigure =
-    /*
-      The configure script forces using `libtool -o` as AR on Darwin. But, the
-      `-o` option is only available from Apple libtool. GNU ar works here.
-    */
-    lib.optionalString isDarwin ''
-      substituteInPlace src/ChezScheme/zlib/configure \
-          --replace-fail 'ARFLAGS="-o"' 'AR=ar; ARFLAGS="rc"'
-    ''
-    + ''
-      mkdir src/build
-      cd src/build
-    '';
-
-  configureScript = "../configure";
-
-  configureFlags =
-    [
-      # > docs failure: ftype-ref: ftype mismatch for #<ftype-pointer>
-      # "--enable-check"
-      "--enable-csonly"
-      "--enable-liblz4"
-      "--enable-libz"
-    ]
-    ++ lib.optional disableDocs "--disable-docs"
-    ++ lib.optionals (!(finalAttrs.dontDisableStatic or false)) [
-      # instead of `--disable-static` that `stdenv` assumes
-      "--disable-libs"
-      # "not currently supported" in `configure --help-cs` but still emphasized in README
-      "--enable-shared"
-    ]
-    ++ lib.optionals isDarwin [
-      "--disable-strip"
-      # "use Unix style (e.g., use Gtk) for Mac OS", which eliminates many problems
-      "--enable-xonx"
-    ];
-
-  # The upstream script builds static libraries by default.
-  dontAddStaticConfigureFlags = true;
-
-  dontStrip = isDarwin;
-
-  postFixup =
-    let
-      configureInstallation = builtins.path {
-        name = "configure-installation.rkt";
-        path = ./configure-installation.rkt;
-      };
-    in
-    ''
-      $out/bin/racket -U -u ${configureInstallation}
-    '';
-
-  passthru = {
-    # Functionalities #
-    updateScript = {
-      command = ./update.py;
-      attrPath = "racket";
-      supportedFeatures = [ "commit" ];
-    };
-    writeScript =
-      nameOrPath:
-      {
-        libraries ? [ ],
-        ...
-      }@config:
-      assert lib.assertMsg (libraries == [ ]) "library integration for Racket has not been implemented";
-      writers.makeScriptWriter (
-        builtins.removeAttrs config [ "libraries" ]
-        // {
-          interpreter = "${lib.getExe finalAttrs.finalPackage}";
-        }
-      ) nameOrPath;
-    writeScriptBin = name: finalAttrs.passthru.writeScript "/bin/${name}";
-
-    # Tests #
-    tests = builtins.mapAttrs (name: path: callPackage path { racket = finalAttrs.finalPackage; }) {
-      ## Basic ##
-      write-greeting = ./tests/write-greeting.nix;
-      get-version-and-variant = ./tests/get-version-and-variant.nix;
-      load-openssl = ./tests/load-openssl.nix;
-
-      ## Nixpkgs supports ##
-      nix-write-script = ./tests/nix-write-script.nix;
-    };
-  };
-
-  meta = {
-    description = "Programmable programming language (minimal distribution)";
-    longDescription = ''
-      Racket is a full-spectrum programming language. It goes beyond
-      Lisp and Scheme with dialects that support objects, types,
-      laziness, and more. Racket enables programmers to link
-      components written in different dialects, and it empowers
-      programmers to create new, project-specific dialects. Racket's
-      libraries support applications from web servers and databases to
-      GUIs and charts.
-
-      This minimal distribution includes just enough of Racket that you can
-      use `raco pkg` to install more.
-    '';
-    homepage = "https://racket-lang.org/";
-    changelog = "https://github.com/racket/racket/releases/tag/v${finalAttrs.version}";
-    /*
-      > Racket is distributed under the MIT license and the Apache version 2.0
-      > license, at your option.
-
-      > The Racket runtime system embeds Chez Scheme, which is distributed
-      > under the Apache version 2.0 license.
-    */
-    license = with lib.licenses; [
-      asl20
-      mit
-    ];
-    maintainers = with lib.maintainers; [ rc-zb ];
-    mainProgram = "racket";
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/development/interpreters/racket/patches/force-cs-variant.patch b/pkgs/development/interpreters/racket/patches/force-cs-variant.patch
deleted file mode 100644
index 52bb537a1f06..000000000000
--- a/pkgs/development/interpreters/racket/patches/force-cs-variant.patch
+++ /dev/null
@@ -1,12 +0,0 @@
---- old/collects/setup/variant.rkt
-+++ new/collects/setup/variant.rkt
-@@ -7,7 +7,8 @@
- (provide variant-suffix
-          script-variant?)
-
--(define plain-variant
-+(define plain-variant 'cs)
-+#;(define plain-variant
-   (delay/sync
-    (cond
-      [(cross-installation?)
diff --git a/pkgs/development/interpreters/racket/patches/force-remove-codesign-then-add.patch b/pkgs/development/interpreters/racket/patches/force-remove-codesign-then-add.patch
deleted file mode 100644
index 98e2cb102db9..000000000000
--- a/pkgs/development/interpreters/racket/patches/force-remove-codesign-then-add.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- old/src/mac/codesign.rkt
-+++ new/src/mac/codesign.rkt
-@@ -18,6 +18,6 @@
-    file))
- 
- (void
-- (if remove?
-+ (begin
-      (remove-signature file)
-      (add-ad-hoc-signature file)))
diff --git a/pkgs/development/interpreters/racket/tests/draw-crossing.nix b/pkgs/development/interpreters/racket/tests/draw-crossing.nix
deleted file mode 100644
index a4f0fabfe685..000000000000
--- a/pkgs/development/interpreters/racket/tests/draw-crossing.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{ runCommandLocal, racket }:
-
-runCommandLocal "racket-test-draw-crossing"
-  {
-    nativeBuildInputs = [ racket ];
-  }
-  ''
-    racket -f - <<EOF
-    (require racket/draw)
-
-    (define target (make-bitmap 64 64))
-    (define dc (new bitmap-dc% [bitmap target]))
-    (send dc draw-line 0 0 64 64)
-    (send dc draw-line 0 64 64 0)
-
-    (send target save-file (getenv "out") 'png)
-    EOF
-  ''
diff --git a/pkgs/development/interpreters/racket/tests/get-version-and-variant.nix b/pkgs/development/interpreters/racket/tests/get-version-and-variant.nix
deleted file mode 100644
index 870542f8f6c0..000000000000
--- a/pkgs/development/interpreters/racket/tests/get-version-and-variant.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  runCommandLocal,
-  racket,
-}:
-
-runCommandLocal "racket-test-get-version-and-variant"
-  {
-    nativeBuildInputs = [ racket ];
-  }
-  (
-    lib.concatLines (
-      builtins.map
-        (
-          { expectation, output }:
-          ''
-            expectation="${expectation}"
-
-            output="${output}"
-
-            if test "$output" != "$expectation"; then
-                echo "output mismatch: expected ''${expectation}, but got ''${output}"
-                exit 1
-            fi
-          ''
-        )
-        [
-          {
-            expectation = racket.version;
-            output = "$(racket -e '(display (version))')";
-          }
-          {
-            expectation = "cs";
-            output = "$(racket -e '(require launcher/launcher) (display (current-launcher-variant))')";
-          }
-          {
-            expectation = "${lib.getExe racket}";
-            output = "$(racket -e '(require compiler/find-exe) (display (find-exe))')";
-          }
-        ]
-    )
-    + ''
-      touch $out
-    ''
-  )
diff --git a/pkgs/development/interpreters/racket/tests/load-openssl.nix b/pkgs/development/interpreters/racket/tests/load-openssl.nix
deleted file mode 100644
index 1306f2179586..000000000000
--- a/pkgs/development/interpreters/racket/tests/load-openssl.nix
+++ /dev/null
@@ -1,15 +0,0 @@
-{ runCommandLocal, racket }:
-
-runCommandLocal "racket-test-load-openssl"
-  {
-    nativeBuildInputs = [ racket ];
-  }
-  ''
-    racket -f - <<EOF
-    (require openssl)
-    (unless ssl-available?
-      (raise ssl-load-fail-reason))
-    EOF
-
-    touch $out
-  ''
diff --git a/pkgs/development/interpreters/racket/tests/nix-write-script.nix b/pkgs/development/interpreters/racket/tests/nix-write-script.nix
deleted file mode 100644
index 5fa50ea19587..000000000000
--- a/pkgs/development/interpreters/racket/tests/nix-write-script.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ runCommandLocal, racket }:
-
-let
-  script = racket.writeScript "racket-test-nix-write-script-the-script" { } ''
-    #lang racket/base
-    (display "success")
-    (newline)
-  '';
-in
-
-runCommandLocal "racket-test-nix-write-script"
-  {
-    nativeBuildInputs = [ racket ];
-  }
-  ''
-    expectation="success"
-
-    output="$(${script})"
-
-    if test "$output" != "$expectation"; then
-        echo "output mismatch: expected ''${expectation}, but got ''${output}"
-        exit 1
-    fi
-
-    touch $out
-  ''
diff --git a/pkgs/development/interpreters/racket/tests/write-greeting.nix b/pkgs/development/interpreters/racket/tests/write-greeting.nix
deleted file mode 100644
index 33ccdc924d6b..000000000000
--- a/pkgs/development/interpreters/racket/tests/write-greeting.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ runCommandLocal, racket }:
-
-runCommandLocal "racket-test-write-greeting"
-  {
-    nativeBuildInputs = [ racket ];
-  }
-  ''
-    expectation="Hello, world!"
-
-    racket -f - <<EOF
-    (with-output-to-file (getenv "out")
-      (lambda ()
-        (display "Hello, world!")
-        (newline)))
-    EOF
-
-    output="$(cat $out)"
-
-    if test "$output" != "$expectation"; then
-        echo "output mismatch: expected ''${expectation}, but got ''${output}"
-        exit 1
-    fi
-  ''
diff --git a/pkgs/development/interpreters/racket/update.py b/pkgs/development/interpreters/racket/update.py
deleted file mode 100755
index 284c77bce1d6..000000000000
--- a/pkgs/development/interpreters/racket/update.py
+++ /dev/null
@@ -1,73 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i python3 --packages 'python3.withPackages (ps: with ps; [ requests beautifulsoup4 ])'
-import os
-import re
-import json
-import requests
-from bs4 import BeautifulSoup
-
-SITE = "https://download.racket-lang.org"
-MANIFEST_FILENAME = "manifest.json"
-
-def find_info(table, group_name, subgroup_name):
-    group = table.find(
-        string=re.compile("^{}\\s*".format(group_name))
-       ).find_parent("tr", class_="group")
-    subgroup = group.find_next(
-        string=re.compile("^{}\\s*".format(subgroup_name))
-       ).find_parent(class_="subgroup")
-    link = subgroup.find_next(
-        "a",
-        class_="installer",
-        string="Source"
-       )
-    filename = link["href"].split("/")[1]
-    sha256 = link.find_next(class_="checksum").string
-
-    return {
-        "filename": filename,
-        "sha256": sha256,
-    }
-
-os.chdir(os.path.dirname(os.path.abspath(__file__)))
-
-prev_version = os.environ["UPDATE_NIX_OLD_VERSION"]
-
-homepage = BeautifulSoup(requests.get(SITE).text, "html.parser")
-
-version = homepage.find(
-    "h3",
-    string=re.compile("^Version \\d+\\.\\d+")
-).string.split()[1]
-if version == prev_version:
-    raise Exception("no newer version available")
-
-down_page_path = homepage.find(
-    "a",
-    string="More Installers and Checksums"
-)["href"]
-down_page = BeautifulSoup(requests.get(SITE + "/" + down_page_path).text, "html.parser")
-down_table = down_page.find(class_="download-table")
-
-full = find_info(down_table, "Racket", "Unix")
-minimal = find_info(down_table, "Minimal Racket", "All Platforms")
-
-with open(MANIFEST_FILENAME, "w", encoding="utf-8") as f:
-    json.dump({
-        "version": version,
-        "full": full,
-        "minimal": minimal,
-    }, f, indent=2, ensure_ascii=False)
-    f.write("\n")
-
-print(json.dumps(
-    [
-        {
-            "attrPath": os.environ["UPDATE_NIX_ATTR_PATH"],
-            "oldVersion": prev_version,
-            "newVersion": version,
-            "files": [ os.path.abspath(MANIFEST_FILENAME) ],
-        },
-    ],
-    indent=2, ensure_ascii=False
-))
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 21affad468e6..27781fc6e79b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6696,8 +6696,7 @@ with pkgs;
 
   wireplumber = callPackage ../development/libraries/pipewire/wireplumber.nix { };
 
-  racket = callPackage ../development/interpreters/racket { };
-  racket-minimal = callPackage ../development/interpreters/racket/minimal.nix {
+  racket-minimal = callPackage ../by-name/ra/racket/minimal.nix {
     stdenv = stdenvAdapters.makeStaticLibraries stdenv;
   };
 
