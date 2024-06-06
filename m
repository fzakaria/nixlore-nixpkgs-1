From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <galkowskikasper@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lisp-modules: Use OUTPUT-FILE arg to COMPILE-FILE instead of faslExt
Date: Thu, 06 Jun 2024 01:18:05 +0000
Message-ID: <317607.patch.fc30192a404f@nixpkgs.nixlore.dev>
In-Reply-To: <317607@nixpkgs.nixlore.dev>
References: <317607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317607/commits/fc30192a404fdad1cd1847efb5462337c06850b5
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The point of faslExt was to be able to load the pre-compiled ASDF. With
:OUTPUT-FILE there's no need to know the extension because the full path can be
specified.

It resolves the problem with Clozure where it uses different extensions
depending on the CPU architecture, and so ccl.pkgs couldn't work on arm.
---
 doc/languages-frameworks/lisp.section.md   |  2 --
 pkgs/development/lisp-modules/nix-cl.nix   | 39 ++++++++--------------
 pkgs/development/lisp-modules/packages.nix |  8 ++---
 pkgs/top-level/all-packages.nix            | 11 ------
 4 files changed, 18 insertions(+), 42 deletions(-)

diff --git a/doc/languages-frameworks/lisp.section.md b/doc/languages-frameworks/lisp.section.md
index 73f20436c76f..079517549340 100644
--- a/doc/languages-frameworks/lisp.section.md
+++ b/doc/languages-frameworks/lisp.section.md
@@ -284,7 +284,6 @@ derivation.
 `wrapLisp` takes these arguments:
 
 - `pkg`: the Lisp package
-- `faslExt`: Implementation-specific extension for FASL files
 - `program`: The name of executable file in `${pkg}/bin/` (Default: `pkg.pname`)
 - `flags`: A list of flags to always pass to `program` (Default: `[]`)
 - `asdf`: The ASDF version to use (Default: `pkgs.asdf_3_3`)
@@ -295,7 +294,6 @@ This example wraps CLISP:
 ```nix
 wrapLisp {
   pkg = clisp;
-  faslExt = "fas";
   flags = ["-E" "UTF8"];
 }
 ```
diff --git a/pkgs/development/lisp-modules/nix-cl.nix b/pkgs/development/lisp-modules/nix-cl.nix
index 6c52e9254f37..6afe70de9849 100644
--- a/pkgs/development/lisp-modules/nix-cl.nix
+++ b/pkgs/development/lisp-modules/nix-cl.nix
@@ -74,20 +74,12 @@ let
       }
       else ff;
 
-  buildAsdf = { asdf, pkg, program, flags, faslExt }:
-    stdenv.mkDerivation {
-      inherit (asdf) pname version;
-      dontUnpack = true;
-      buildPhase = ''
-        cp -v ${asdf}/lib/common-lisp/asdf/build/asdf.lisp asdf.lisp
-        ${pkg}/bin/${program} ${toString flags} < <(echo '(compile-file "asdf.lisp")')
-      '';
-      installPhase = ''
-        mkdir -p $out
-        cp -v asdf.${faslExt} $out
-      '';
-    };
-
+  buildAsdf = { asdf, pkg, program, flags }:
+    pkgs.runCommand "asdf-${pkg.name}" {} ''
+      cp ${asdf}/lib/common-lisp/asdf/build/asdf.lisp .
+      ${pkg}/bin/${program} ${toString flags} < \
+        <(echo "(compile-file \"asdf.lisp\" :output-file \"$out\")")
+    '';
 
   #
   # Wrapper around stdenv.mkDerivation for building ASDF systems.
@@ -118,9 +110,6 @@ let
       # General flags to the Lisp executable
       flags ? [],
 
-      # Extension for implementation-dependent FASL files
-      faslExt,
-
       # ASDF amalgamation file to use
       # Created in build/asdf.lisp by `make` in ASDF source tree
       asdf,
@@ -148,7 +137,7 @@ let
     (stdenv.mkDerivation (rec {
       inherit
         version nativeLibs javaLibs lispLibs systems asds
-        pkg program flags faslExt
+        pkg program flags
       ;
 
       # When src is null, we are building a lispWithPackages and only
@@ -170,11 +159,11 @@ let
       # load-system. Strange.
 
       # TODO(kasper) portable quit
-      asdfFasl = buildAsdf { inherit asdf pkg program flags faslExt; };
+      asdfFasl = buildAsdf { inherit asdf pkg program flags; };
 
       buildScript = substituteAll {
         src = ./builder.lisp;
-        asdf = "${asdfFasl}/asdf.${faslExt}";
+        asdf = "${asdfFasl}";
       };
 
       preConfigure = ''
@@ -271,7 +260,7 @@ let
   lispWithPackages = clpkgs: packages:
     let first = head (lib.attrValues clpkgs); in
     (build-asdf-system {
-      inherit (first) pkg program flags faslExt asdf;
+      inherit (first) pkg program flags asdf;
       # See dontUnpack in build-asdf-system
       src = null;
       pname = first.pkg.pname;
@@ -286,7 +275,7 @@ let
           ${o.pkg}/bin/${o.program} \
           $out/bin/${o.program} \
           --add-flags "${toString o.flags}" \
-          --set ASDF "${o.asdfFasl}/asdf.${o.faslExt}" \
+          --set ASDF "${o.asdfFasl}" \
           --prefix CL_SOURCE_REGISTRY : "$CL_SOURCE_REGISTRY" \
           --prefix ASDF_OUTPUT_TRANSLATIONS : "$(echo $CL_SOURCE_REGISTRY | sed s,//:,::,g):" \
           --prefix LD_LIBRARY_PATH : "$LD_LIBRARY_PATH" \
@@ -299,19 +288,19 @@ let
 
   wrapLisp = {
     pkg
-    , faslExt
     , program ? pkg.meta.mainProgram or pkg.pname
     , flags ? []
     , asdf ? pkgs.asdf_3_3
     , packageOverrides ? (self: super: {})
+    , ...
   }:
     let
-      spec = { inherit pkg faslExt program flags asdf; };
+      spec = { inherit pkg program flags asdf; };
       pkgs = (commonLispPackagesFor spec).overrideScope packageOverrides;
       withPackages = lispWithPackages pkgs;
       withOverrides = packageOverrides:
         wrapLisp {
-          inherit pkg faslExt program flags asdf;
+          inherit pkg program flags asdf;
           inherit packageOverrides;
         };
       buildASDFSystem = args: build-asdf-system (args // spec);
diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index c93a99e07a79..d4213a739d49 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -505,7 +505,7 @@ let
     NASDF_USE_LOGICAL_PATHS = true;
 
     buildScript = pkgs.writeText "build-nyxt.lisp" ''
-      (load "${super.alexandria.asdfFasl}/asdf.${super.alexandria.faslExt}")
+      (load "${super.alexandria.asdfFasl}")
       (require :uiop)
       (let ((pwd (uiop:ensure-directory-pathname (uiop/os:getcwd))))
         (asdf:load-asd (uiop:merge-pathnames* "libraries/nasdf/nasdf.asd" pwd))
@@ -542,7 +542,7 @@ let
       hash = "sha256-zXj17ucgyFhv7P0qEr4cYSVRPGrL1KEIofXWN2trr/M=";
     };
     buildScript = pkgs.writeText "build-stumpwm.lisp" ''
-      (load "${super.stumpwm.asdfFasl}/asdf.${super.stumpwm.faslExt}")
+      (load "${super.stumpwm.asdfFasl}")
 
       (asdf:load-system 'stumpwm)
 
@@ -575,7 +575,7 @@ let
 
   clfswm = super.clfswm.overrideAttrs (o: rec {
     buildScript = pkgs.writeText "build-clfswm.lisp" ''
-      (load "${o.asdfFasl}/asdf.${o.faslExt}")
+      (load "${o.asdfFasl}")
       (asdf:load-system 'clfswm)
       (sb-ext:save-lisp-and-die
         "clfswm"
@@ -863,7 +863,7 @@ let
     ];
 
     buildScript = pkgs.writeText "build-qlot-cli" ''
-      (load "${self.qlot-cli.asdfFasl}/asdf.${self.qlot-cli.faslExt}")
+      (load "${self.qlot-cli.asdfFasl}")
       (asdf:load-system :qlot/command)
       (asdf:load-system :qlot/subcommands)
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3e4f7407f2cb..b074757c45c8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25230,7 +25230,6 @@ with pkgs;
   # Armed Bear Common Lisp
   abcl = wrapLisp {
     pkg = callPackage ../development/compilers/abcl { };
-    faslExt = "abcl";
   };
 
   # Clozure Common Lisp
@@ -25238,19 +25237,16 @@ with pkgs;
     pkg = callPackage ../development/compilers/ccl {
       inherit (buildPackages.darwin) bootstrap_cmds;
     };
-    faslExt = "lx64fsl";
   };
 
   # Clasp Common Lisp
   clasp-common-lisp = wrapLisp {
     pkg = callPackage ../development/compilers/clasp { };
-    faslExt = "fasl";
   };
 
   # CLISP
   clisp = wrapLisp {
     pkg = callPackage ../development/interpreters/clisp { };
-    faslExt = "fas";
     flags = ["-E" "UTF-8"];
   };
 
@@ -25259,41 +25255,34 @@ with pkgs;
   # CMU Common Lisp
   cmucl_binary = wrapLispi686Linux {
     pkg = pkgsi686Linux.callPackage ../development/compilers/cmucl/binary.nix { };
-    faslExt = "sse2f";
     program = "lisp";
   };
 
   # Embeddable Common Lisp
   ecl = wrapLisp {
     pkg = callPackage ../development/compilers/ecl { };
-    faslExt = "fas";
   };
   ecl_16_1_2 = wrapLisp {
     pkg = callPackage ../development/compilers/ecl/16.1.2.nix { };
-    faslExt = "fas";
   };
 
   # GNU Common Lisp
   gcl = wrapLisp {
     pkg = callPackage ../development/compilers/gcl { };
-    faslExt = "o";
   };
 
   # ManKai Common Lisp
   mkcl = wrapLisp {
     pkg = callPackage ../development/compilers/mkcl {};
-    faslExt = "fas";
   };
 
   # Steel Bank Common Lisp
   sbcl_2_4_4 = wrapLisp {
     pkg = callPackage ../development/compilers/sbcl { version = "2.4.4"; };
-    faslExt = "fasl";
     flags = [ "--dynamic-space-size" "3000" ];
   };
   sbcl_2_4_5 = wrapLisp {
     pkg = callPackage ../development/compilers/sbcl { version = "2.4.5"; };
-    faslExt = "fasl";
     flags = [ "--dynamic-space-size" "3000" ];
   };
   sbcl = sbcl_2_4_5;
