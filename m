From: "rczb" <rc-zb@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] racket and racket-minimal: separate recipes
Date: Thu, 23 Jan 2025 03:15:52 +0000
Message-ID: <375992.patch.e927eba03b41@nixpkgs.nixlore.dev>
In-Reply-To: <375992@nixpkgs.nixlore.dev>
References: <375992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375992/commits/e927eba03b4161ce9ca8ec1a495ff1431daf0d64
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/racket/default.nix           | 236 +++++-------------
 .../interpreters/racket/minimal.nix           | 172 +++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +-
 3 files changed, 235 insertions(+), 175 deletions(-)
 create mode 100644 pkgs/development/interpreters/racket/minimal.nix

diff --git a/pkgs/development/interpreters/racket/default.nix b/pkgs/development/interpreters/racket/default.nix
index b5c40f363e3f..adefea1dd036 100644
--- a/pkgs/development/interpreters/racket/default.nix
+++ b/pkgs/development/interpreters/racket/default.nix
@@ -2,15 +2,10 @@
   lib,
   stdenv,
   fetchurl,
+  racket-minimal,
 
-  libiconvReal,
-  libz,
-  lz4,
-  ncurses,
   openssl,
 
-  isMinimal ? false,
-
   cairo,
   fontconfig,
   glib,
@@ -29,10 +24,11 @@
   disableDocs ? false,
 
   callPackage,
-  writers,
 }:
 
 let
+  minimal = racket-minimal.override { inherit disableDocs; };
+
   makeLibPaths = lib.concatMapStringsSep " " (
     lib.flip lib.pipe [
       lib.getLib
@@ -41,9 +37,12 @@ let
   );
 
   manifest = lib.importJSON ./manifest.json;
-  inherit (stdenv.hostPlatform) isDarwin isStatic;
+  inherit (stdenv.hostPlatform) isDarwin;
+
+  runtimeDeps = [
+    openssl
+  ];
 
-  runtimeDeps = [ openssl ];
   mainDistDeps = [
     (if isDarwin then libiodbc else unixODBC)
     cairo
@@ -58,83 +57,22 @@ let
   ];
 in
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "racket";
-  inherit (manifest) version;
-
-  src =
-    let
-      info = manifest.${if isMinimal then "minimal" else "full"};
-    in
-    fetchurl {
-      url = "https://mirror.racket-lang.org/installers/${manifest.version}/${info.filename}";
-      inherit (info) sha256;
+minimal.overrideAttrs (
+  finalAttrs: prevAttrs: {
+    src = fetchurl {
+      url = "https://mirror.racket-lang.org/installers/${manifest.version}/${manifest.full.filename}";
+      inherit (manifest.full) sha256;
     };
 
-  nativeBuildInputs = lib.optionals (!isMinimal) [
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    libiconvReal
-    libz
-    lz4
-    ncurses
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
-      "--enable-check"
-      "--enable-csonly"
-      "--enable-liblz4"
-      "--enable-libz"
-    ]
-    ++ lib.optional disableDocs "--disable-docs"
-    ++ lib.optionals (!isStatic) [
-      # instead of `--disable-static` that `stdenv` assumes
-      "--disable-libs"
-      # "not currently supported" in `configure --help-cs` but still emphasized in README
-      "--enable-shared"
-    ]
-    ++ lib.optionals isDarwin [
-      "--disable-strip"
-      # "use Unix style (e.g., use Gtk) for Mac OS", which eliminates many problems
-      "--enable-xonx"
+    nativeBuildInputs = [
+      wrapGAppsHook3
     ];
 
-  preBuild =
-    let
-      libPaths = makeLibPaths mainDistDeps;
-      libPathsVar = if isDarwin then "DYLD_FALLBACK_LIBRARY_PATH" else "LD_LIBRARY_PATH";
-    in
-    lib.optionalString (!isMinimal) (
+    preBuild =
+      let
+        libPaths = makeLibPaths mainDistDeps;
+        libPathsVar = if isDarwin then "DYLD_FALLBACK_LIBRARY_PATH" else "LD_LIBRARY_PATH";
+      in
       /*
         Makes FFIs available for setting up `main-distribution` and its
         dependencies, which is integrated into the build process of Racket
@@ -148,81 +86,50 @@ stdenv.mkDerivation (finalAttrs: {
       + ''
         export FONTCONFIG_FILE=${makeFontsConf { fontDirectories = [ ]; }}
         export XDG_CACHE_HOME=$(mktemp -d)
-      ''
-    );
-
-  dontStrip = isDarwin;
-
-  preFixup = lib.optionalString (!isMinimal && !isDarwin) ''
-    gappsWrapperArgs+=("--set" "LOCALE_ARCHIVE" "${glibcLocales}/lib/locale/locale-archive")
-  '';
-
-  postFixup =
-    let
-      libPaths = makeLibPaths (runtimeDeps ++ lib.optionals (!isMinimal) mainDistDeps);
-    in
-    ''
-      $out/bin/racket -f - <<EOF
-      (require setup/dirs)
-
-      (define config-path (build-path (find-config-dir) "config.rktd"))
+      '';
 
-      (define prev-config (with-input-from-file config-path read))
-      (define prev-lib-search-dirs (hash-ref prev-config 'lib-search-dirs '(#f)))
+    preFixup = lib.optionalString (!isDarwin) ''
+      gappsWrapperArgs+=("--set" "LOCALE_ARCHIVE" "${glibcLocales}/lib/locale/locale-archive")
+    '';
 
-      (define lib-search-dirs (append '(${libPaths}) prev-lib-search-dirs))
-      (define config (hash-set prev-config 'lib-search-dirs lib-search-dirs))
+    postFixup =
+      let
+        libPaths = makeLibPaths (runtimeDeps ++ mainDistDeps);
+      in
+      ''
+        $out/bin/racket -f - <<EOF
+        (require setup/dirs)
 
-      (with-output-to-file config-path (thunk (pretty-write config))
-        #:exists 'replace)
-      EOF
-    '';
+        (define config-path (build-path (find-config-dir) "config.rktd"))
 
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
+        (define prev-config (with-input-from-file config-path read))
+        (define prev-lib-search-dirs (hash-ref prev-config 'lib-search-dirs '(#f)))
 
-    # Tests #
-    tests = builtins.mapAttrs (name: path: callPackage path { racket = finalAttrs.finalPackage; }) (
-      {
-        ## Basic ##
-        write-greeting = ./tests/write-greeting.nix;
-        get-version-and-variant = ./tests/get-version-and-variant.nix;
-        load-openssl = ./tests/load-openssl.nix;
+        (define lib-search-dirs (append '(${libPaths}) prev-lib-search-dirs))
+        (define config (hash-set prev-config 'lib-search-dirs lib-search-dirs))
 
-        ## Nixpkgs supports ##
-        nix-write-script = ./tests/nix-write-script.nix;
-      }
-      // lib.optionalAttrs (!isMinimal) {
-        ## `main-distribution` ##
-        draw-crossing = ./tests/draw-crossing.nix;
-      }
-    );
-  };
+        (with-output-to-file config-path (thunk (pretty-write config))
+          #:exists 'replace)
+        EOF
+      '';
 
-  meta = {
-    description =
-      "Programmable programming language" + lib.optionalString isMinimal " (minimal distribution)";
-    longDescription =
-      ''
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
         Racket is a full-spectrum programming language. It goes beyond
         Lisp and Scheme with dialects that support objects, types,
         laziness, and more. Racket enables programmers to link
@@ -230,28 +137,9 @@ stdenv.mkDerivation (finalAttrs: {
         programmers to create new, project-specific dialects. Racket's
         libraries support applications from web servers and databases to
         GUIs and charts.
-      ''
-      + lib.optionalString isMinimal ''
-
-        This minimal distribution includes just enough of Racket that you can
-        use `raco pkg` to install more.
       '';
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
-    platforms = lib.platforms.${if isMinimal then "all" else "unix"};
-    badPlatforms = lib.platforms.darwin;
-  };
-})
+      platforms = lib.platforms.unix;
+      badPlatforms = lib.platforms.darwin;
+    };
+  }
+)
diff --git a/pkgs/development/interpreters/racket/minimal.nix b/pkgs/development/interpreters/racket/minimal.nix
new file mode 100644
index 000000000000..c1abd3f983b1
--- /dev/null
+++ b/pkgs/development/interpreters/racket/minimal.nix
@@ -0,0 +1,172 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+
+  libiconvReal,
+  libz,
+  lz4,
+  ncurses,
+  openssl,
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
+  inherit (stdenv.hostPlatform) isDarwin isStatic;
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
+      "--enable-check"
+      "--enable-csonly"
+      "--enable-liblz4"
+      "--enable-libz"
+    ]
+    ++ lib.optional disableDocs "--disable-docs"
+    ++ lib.optionals (!isStatic) [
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
+  dontStrip = isDarwin;
+
+  postFixup = ''
+    $out/bin/racket -f - <<EOF
+    (require setup/dirs)
+
+    (define config-path (build-path (find-config-dir) "config.rktd"))
+
+    (define prev-config (with-input-from-file config-path read))
+    (define prev-lib-search-dirs (hash-ref prev-config 'lib-search-dirs '(#f)))
+
+    (define lib-search-dirs (append '("${lib.getLib openssl}/lib") prev-lib-search-dirs))
+    (define config (hash-set prev-config 'lib-search-dirs lib-search-dirs))
+
+    (with-output-to-file config-path (thunk (pretty-write config))
+      #:exists 'replace)
+    EOF
+  '';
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
+    badPlatforms = lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aa6cdc64dc4f..ab1b2c3e64f4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7285,7 +7285,7 @@ with pkgs;
   wireplumber = callPackage ../development/libraries/pipewire/wireplumber.nix { };
 
   racket = callPackage ../development/interpreters/racket { };
-  racket-minimal = racket.override { isMinimal = true; };
+  racket-minimal = callPackage ../development/interpreters/racket/minimal.nix { };
 
   rakudo = callPackage ../development/interpreters/rakudo { };
   moarvm = darwin.apple_sdk_11_0.callPackage ../development/interpreters/rakudo/moarvm.nix {
