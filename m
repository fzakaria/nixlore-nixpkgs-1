From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: replace ad hoc implementation with lib.extendMkDerivation
Date: Wed, 05 Feb 2025 08:53:25 +0000
Message-ID: <379540.patch.1bde8cce944f@nixpkgs.nixlore.dev>
In-Reply-To: <379540@nixpkgs.nixlore.dev>
References: <379540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379540/commits/1bde8cce944face86f5edfe8b2810d21a91ebbb7
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes 0 rebuilds.
---
 .../editors/emacs/build-support/elpa.nix      |  51 +--
 .../editors/emacs/build-support/generic.nix   | 190 +++++------
 .../emacs/build-support/lib-build-helper.nix  |   5 -
 .../editors/emacs/build-support/melpa.nix     | 307 +++++++++---------
 .../editors/emacs/build-support/trivial.nix   |  54 ++-
 5 files changed, 301 insertions(+), 306 deletions(-)
 delete mode 100644 pkgs/applications/editors/emacs/build-support/lib-build-helper.nix

diff --git a/pkgs/applications/editors/emacs/build-support/elpa.nix b/pkgs/applications/editors/emacs/build-support/elpa.nix
index 995ed9879387..fcaef43953ef 100644
--- a/pkgs/applications/editors/emacs/build-support/elpa.nix
+++ b/pkgs/applications/editors/emacs/build-support/elpa.nix
@@ -16,40 +16,41 @@ let
       texinfo
       ;
   };
-  libBuildHelper = import ./lib-build-helper.nix;
 
 in
 
-libBuildHelper.extendMkDerivation' genericBuild (
-  finalAttrs:
+lib.extendMkDerivation {
+  constructDrv = genericBuild;
+  extendDrvArgs =
+    finalAttrs:
 
-  {
-    pname,
-    dontUnpack ? true,
-    meta ? { },
-    ...
-  }@args:
+    {
+      pname,
+      dontUnpack ? true,
+      meta ? { },
+      ...
+    }@args:
 
-  {
+    {
 
-    elpa2nix = args.elpa2nix or ./elpa2nix.el;
+      elpa2nix = args.elpa2nix or ./elpa2nix.el;
 
-    inherit dontUnpack;
+      inherit dontUnpack;
 
-    installPhase =
-      args.installPhase or ''
-        runHook preInstall
+      installPhase =
+        args.installPhase or ''
+          runHook preInstall
 
-        emacs --batch -Q -l "$elpa2nix" \
-            -f elpa2nix-install-package \
-            "$src" "$out/share/emacs/site-lisp/elpa"
+          emacs --batch -Q -l "$elpa2nix" \
+              -f elpa2nix-install-package \
+              "$src" "$out/share/emacs/site-lisp/elpa"
 
-        runHook postInstall
-      '';
+          runHook postInstall
+        '';
 
-    meta = {
-      homepage = args.src.meta.homepage or "https://elpa.gnu.org/packages/${pname}.html";
-    } // meta;
-  }
+      meta = {
+        homepage = args.src.meta.homepage or "https://elpa.gnu.org/packages/${pname}.html";
+      } // meta;
+    };
 
-)
+}
diff --git a/pkgs/applications/editors/emacs/build-support/generic.nix b/pkgs/applications/editors/emacs/build-support/generic.nix
index e61fb8bfe074..ddab4bc70a00 100644
--- a/pkgs/applications/editors/emacs/build-support/generic.nix
+++ b/pkgs/applications/editors/emacs/build-support/generic.nix
@@ -11,100 +11,100 @@
 let
   inherit (lib) optionalAttrs;
 
-  libBuildHelper = import ./lib-build-helper.nix;
-
 in
 
-libBuildHelper.extendMkDerivation' stdenv.mkDerivation (
-  finalAttrs:
-
-  {
-    buildInputs ? [ ],
-    nativeBuildInputs ? [ ],
-    packageRequires ? [ ],
-    propagatedBuildInputs ? [ ],
-    propagatedUserEnvPkgs ? [ ],
-    postInstall ? "",
-    meta ? { },
-    turnCompilationWarningToError ? false,
-    ignoreCompilationError ? false,
-    ...
-  }@args:
-
-  {
-    name = args.name or "emacs-${finalAttrs.pname}-${finalAttrs.version}";
-
-    unpackCmd =
-      args.unpackCmd or ''
-        case "$curSrc" in
-          *.el)
-            # keep original source filename without the hash
-            local filename=$(basename "$curSrc")
-            filename="''${filename:33}"
-            cp $curSrc $filename
-            chmod +w $filename
-            sourceRoot="."
-            ;;
-          *)
-            _defaultUnpack "$curSrc"
-            ;;
-        esac
-      '';
-
-    inherit packageRequires;
-    buildInputs = [ emacs ] ++ buildInputs;
-    nativeBuildInputs = [
-      emacs
-      texinfo
-    ] ++ nativeBuildInputs;
-    propagatedBuildInputs = finalAttrs.packageRequires ++ propagatedBuildInputs;
-    propagatedUserEnvPkgs = finalAttrs.packageRequires ++ propagatedUserEnvPkgs;
-
-    strictDeps = args.strictDeps or true;
-
-    inherit turnCompilationWarningToError ignoreCompilationError;
-
-    meta =
-      {
-        broken = false;
-        platforms = emacs.meta.platforms;
-      }
-      // optionalAttrs ((args.src.meta.homepage or "") != "") {
-        homepage = args.src.meta.homepage;
-      }
-      // meta;
-  }
-
-  // optionalAttrs (emacs.withNativeCompilation or false) {
-
-    addEmacsNativeLoadPath = args.addEmacsNativeLoadPath or true;
-
-    postInstall =
-      ''
-        # Besides adding the output directory to the native load path, make sure
-        # the current package's elisp files are in the load path, otherwise
-        # (require 'file-b) from file-a.el in the same package will fail.
-        mkdir -p $out/share/emacs/native-lisp
-        addEmacsVars "$out"
-
-        # package-activate-all is used to activate packages.  In other builder
-        # helpers, package-initialize is used for this purpose because
-        # package-activate-all is not available before Emacs 27.
-        find $out/share/emacs -type f -name '*.el' -not -name ".dir-locals.el" -print0 \
-          | xargs --verbose -0 -I {} -n 1 -P $NIX_BUILD_CORES sh -c \
-              "emacs \
-                 --batch \
-                 -f package-activate-all \
-                 --eval '(setq native-comp-eln-load-path (cdr native-comp-eln-load-path))' \
-                 --eval '(let ((default-directory \"$out/share/emacs/site-lisp\")) (normal-top-level-add-subdirs-to-load-path))' \
-                 --eval '(setq large-file-warning-threshold nil)' \
-                 --eval '(setq byte-compile-error-on-warn ${
-                   if finalAttrs.turnCompilationWarningToError then "t" else "nil"
-                 })' \
-                 -f batch-native-compile {} \
-               || exit ${if finalAttrs.ignoreCompilationError then "0" else "\\$?"}"
-      ''
-      + postInstall;
-  }
-
-)
+lib.extendMkDerivation {
+  constructDrv = stdenv.mkDerivation;
+  extendDrvArgs =
+    finalAttrs:
+
+    {
+      buildInputs ? [ ],
+      nativeBuildInputs ? [ ],
+      packageRequires ? [ ],
+      propagatedBuildInputs ? [ ],
+      propagatedUserEnvPkgs ? [ ],
+      postInstall ? "",
+      meta ? { },
+      turnCompilationWarningToError ? false,
+      ignoreCompilationError ? false,
+      ...
+    }@args:
+
+    {
+      name = args.name or "emacs-${finalAttrs.pname}-${finalAttrs.version}";
+
+      unpackCmd =
+        args.unpackCmd or ''
+          case "$curSrc" in
+            *.el)
+              # keep original source filename without the hash
+              local filename=$(basename "$curSrc")
+              filename="''${filename:33}"
+              cp $curSrc $filename
+              chmod +w $filename
+              sourceRoot="."
+              ;;
+            *)
+              _defaultUnpack "$curSrc"
+              ;;
+          esac
+        '';
+
+      inherit packageRequires;
+      buildInputs = [ emacs ] ++ buildInputs;
+      nativeBuildInputs = [
+        emacs
+        texinfo
+      ] ++ nativeBuildInputs;
+      propagatedBuildInputs = finalAttrs.packageRequires ++ propagatedBuildInputs;
+      propagatedUserEnvPkgs = finalAttrs.packageRequires ++ propagatedUserEnvPkgs;
+
+      strictDeps = args.strictDeps or true;
+
+      inherit turnCompilationWarningToError ignoreCompilationError;
+
+      meta =
+        {
+          broken = false;
+          platforms = emacs.meta.platforms;
+        }
+        // optionalAttrs ((args.src.meta.homepage or "") != "") {
+          homepage = args.src.meta.homepage;
+        }
+        // meta;
+    }
+
+    // optionalAttrs (emacs.withNativeCompilation or false) {
+
+      addEmacsNativeLoadPath = args.addEmacsNativeLoadPath or true;
+
+      postInstall =
+        ''
+          # Besides adding the output directory to the native load path, make sure
+          # the current package's elisp files are in the load path, otherwise
+          # (require 'file-b) from file-a.el in the same package will fail.
+          mkdir -p $out/share/emacs/native-lisp
+          addEmacsVars "$out"
+
+          # package-activate-all is used to activate packages.  In other builder
+          # helpers, package-initialize is used for this purpose because
+          # package-activate-all is not available before Emacs 27.
+          find $out/share/emacs -type f -name '*.el' -not -name ".dir-locals.el" -print0 \
+            | xargs --verbose -0 -I {} -n 1 -P $NIX_BUILD_CORES sh -c \
+                "emacs \
+                   --batch \
+                   -f package-activate-all \
+                   --eval '(setq native-comp-eln-load-path (cdr native-comp-eln-load-path))' \
+                   --eval '(let ((default-directory \"$out/share/emacs/site-lisp\")) (normal-top-level-add-subdirs-to-load-path))' \
+                   --eval '(setq large-file-warning-threshold nil)' \
+                   --eval '(setq byte-compile-error-on-warn ${
+                     if finalAttrs.turnCompilationWarningToError then "t" else "nil"
+                   })' \
+                   -f batch-native-compile {} \
+                 || exit ${if finalAttrs.ignoreCompilationError then "0" else "\\$?"}"
+        ''
+        + postInstall;
+    };
+
+}
diff --git a/pkgs/applications/editors/emacs/build-support/lib-build-helper.nix b/pkgs/applications/editors/emacs/build-support/lib-build-helper.nix
deleted file mode 100644
index 23267f592359..000000000000
--- a/pkgs/applications/editors/emacs/build-support/lib-build-helper.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  extendMkDerivation' =
-    mkDerivationBase: attrsOverlay: fpargs:
-    (mkDerivationBase fpargs).overrideAttrs attrsOverlay;
-}
diff --git a/pkgs/applications/editors/emacs/build-support/melpa.nix b/pkgs/applications/editors/emacs/build-support/melpa.nix
index df0cea7098ef..1258f8b7c26d 100644
--- a/pkgs/applications/editors/emacs/build-support/melpa.nix
+++ b/pkgs/applications/editors/emacs/build-support/melpa.nix
@@ -18,7 +18,6 @@ let
       texinfo
       ;
   };
-  libBuildHelper = import ./lib-build-helper.nix;
 
   packageBuild = stdenv.mkDerivation {
     name = "package-build";
@@ -42,156 +41,158 @@ let
 
 in
 
-libBuildHelper.extendMkDerivation' genericBuild (
-  finalAttrs:
-
-  {
-    /*
-      pname: Nix package name without special symbols and without version or
-      "emacs-" prefix.
-    */
-    pname,
-    /*
-      ename: Original Emacs package name, possibly containing special symbols.
-      Default: pname
-    */
-    ename ? pname,
-    /*
-      version: Either a stable version such as "1.2" or an unstable version.
-      An unstable version can use either Nix format (preferred) such as
-      "1.2-unstable-2024-06-01" or MELPA format such as "20240601.1230".
-    */
-    version,
-    /*
-      commit: Optional package history commit.
-      Default: src.rev or "unknown"
-      This will be written into the generated package but it is not needed during
-      the build process.
-    */
-    commit ? (finalAttrs.src.rev or "unknown"),
-    /*
-      files: Optional recipe property specifying the files used to build the package.
-      If null, do not set it in recipe, keeping the default upstream behaviour.
-      Default: null
-    */
-    files ? null,
-    /*
-      recipe: Optional MELPA recipe.
-      Default: a minimally functional recipe
-      This can be a path of a recipe file, a string of the recipe content or an empty string.
-      The default value is used if it is an empty string.
-    */
-    recipe ? "",
-    preUnpack ? "",
-    postUnpack ? "",
-    meta ? { },
-    ...
-  }@args:
-
-  {
-
-    elpa2nix = args.elpa2nix or ./elpa2nix.el;
-    melpa2nix = args.melpa2nix or ./melpa2nix.el;
-
-    inherit
-      commit
-      ename
-      files
-      recipe
-      ;
+lib.extendMkDerivation {
+  constructDrv = genericBuild;
+  extendDrvArgs =
+    finalAttrs:
+
+    {
+      /*
+        pname: Nix package name without special symbols and without version or
+        "emacs-" prefix.
+      */
+      pname,
+      /*
+        ename: Original Emacs package name, possibly containing special symbols.
+        Default: pname
+      */
+      ename ? pname,
+      /*
+        version: Either a stable version such as "1.2" or an unstable version.
+        An unstable version can use either Nix format (preferred) such as
+        "1.2-unstable-2024-06-01" or MELPA format such as "20240601.1230".
+      */
+      version,
+      /*
+        commit: Optional package history commit.
+        Default: src.rev or "unknown"
+        This will be written into the generated package but it is not needed during
+        the build process.
+      */
+      commit ? (finalAttrs.src.rev or "unknown"),
+      /*
+        files: Optional recipe property specifying the files used to build the package.
+        If null, do not set it in recipe, keeping the default upstream behaviour.
+        Default: null
+      */
+      files ? null,
+      /*
+        recipe: Optional MELPA recipe.
+        Default: a minimally functional recipe
+        This can be a path of a recipe file, a string of the recipe content or an empty string.
+        The default value is used if it is an empty string.
+      */
+      recipe ? "",
+      preUnpack ? "",
+      postUnpack ? "",
+      meta ? { },
+      ...
+    }@args:
+
+    {
+
+      elpa2nix = args.elpa2nix or ./elpa2nix.el;
+      melpa2nix = args.melpa2nix or ./melpa2nix.el;
+
+      inherit
+        commit
+        ename
+        files
+        recipe
+        ;
+
+      packageBuild = args.packageBuild or packageBuild;
+
+      melpaVersion =
+        args.melpaVersion or (
+          let
+            parsed =
+              lib.flip builtins.match version
+                # match <version>-unstable-YYYY-MM-DD format
+                "^.*-unstable-([[:digit:]]{4})-([[:digit:]]{2})-([[:digit:]]{2})$";
+            unstableVersionInNixFormat = parsed != null; # heuristics
+            date = builtins.concatStringsSep "" parsed;
+            time = "0"; # unstable version in nix format lacks this info
+          in
+          if unstableVersionInNixFormat then date + "." + time else finalAttrs.version
+        );
+
+      preUnpack =
+        ''
+              mkdir -p "$NIX_BUILD_TOP/recipes"
+              recipeFile="$NIX_BUILD_TOP/recipes/$ename"
+              if [ -r "$recipe" ]; then
+                ln -s "$recipe" "$recipeFile"
+                nixInfoLog "link recipe"
+              elif [ -n "$recipe" ]; then
+                printf "%s" "$recipe" > "$recipeFile"
+                nixInfoLog "write recipe"
+              else
+                cat > "$recipeFile" <<'EOF'
+          (${finalAttrs.ename} :fetcher git :url "" ${
+            lib.optionalString (finalAttrs.files != null) ":files ${finalAttrs.files}"
+          })
+          EOF
+                nixInfoLog "use default recipe"
+              fi
+              nixInfoLog "recipe content:" "$(< $recipeFile)"
+              unset -v recipeFile
+
+              ln -s "$packageBuild" "$NIX_BUILD_TOP/package-build"
+
+              mkdir -p "$NIX_BUILD_TOP/packages"
+        ''
+        + preUnpack;
+
+      postUnpack =
+        ''
+          mkdir -p "$NIX_BUILD_TOP/working"
+          ln -s "$NIX_BUILD_TOP/$sourceRoot" "$NIX_BUILD_TOP/working/$ename"
+        ''
+        + postUnpack;
+
+      buildPhase =
+        args.buildPhase or ''
+          runHook preBuild
+
+          # This is modified from stdenv buildPhase. foundMakefile is used in stdenv checkPhase.
+          if [[ ! ( -z "''${makeFlags-}" && -z "''${makefile:-}" && ! ( -e Makefile || -e makefile || -e GNUmakefile ) ) ]]; then
+            foundMakefile=1
+          fi
+
+          pushd "$NIX_BUILD_TOP"
+
+          emacs --batch -Q \
+              -L "$NIX_BUILD_TOP/package-build" \
+              -l "$melpa2nix" \
+              -f melpa2nix-build-package \
+              $ename $melpaVersion $commit
+
+          popd
+
+          runHook postBuild
+        '';
+
+      installPhase =
+        args.installPhase or ''
+          runHook preInstall
+
+          archive="$NIX_BUILD_TOP/packages/$ename-$melpaVersion.el"
+          if [ ! -f "$archive" ]; then
+              archive="$NIX_BUILD_TOP/packages/$ename-$melpaVersion.tar"
+          fi
+
+          emacs --batch -Q \
+              -l "$elpa2nix" \
+              -f elpa2nix-install-package \
+              "$archive" "$out/share/emacs/site-lisp/elpa"
+
+          runHook postInstall
+        '';
+
+      meta = {
+        homepage = args.src.meta.homepage or "https://melpa.org/#/${pname}";
+      } // meta;
+    };
 
-    packageBuild = args.packageBuild or packageBuild;
-
-    melpaVersion =
-      args.melpaVersion or (
-        let
-          parsed =
-            lib.flip builtins.match version
-              # match <version>-unstable-YYYY-MM-DD format
-              "^.*-unstable-([[:digit:]]{4})-([[:digit:]]{2})-([[:digit:]]{2})$";
-          unstableVersionInNixFormat = parsed != null; # heuristics
-          date = builtins.concatStringsSep "" parsed;
-          time = "0"; # unstable version in nix format lacks this info
-        in
-        if unstableVersionInNixFormat then date + "." + time else finalAttrs.version
-      );
-
-    preUnpack =
-      ''
-            mkdir -p "$NIX_BUILD_TOP/recipes"
-            recipeFile="$NIX_BUILD_TOP/recipes/$ename"
-            if [ -r "$recipe" ]; then
-              ln -s "$recipe" "$recipeFile"
-              nixInfoLog "link recipe"
-            elif [ -n "$recipe" ]; then
-              printf "%s" "$recipe" > "$recipeFile"
-              nixInfoLog "write recipe"
-            else
-              cat > "$recipeFile" <<'EOF'
-        (${finalAttrs.ename} :fetcher git :url "" ${
-          lib.optionalString (finalAttrs.files != null) ":files ${finalAttrs.files}"
-        })
-        EOF
-              nixInfoLog "use default recipe"
-            fi
-            nixInfoLog "recipe content:" "$(< $recipeFile)"
-            unset -v recipeFile
-
-            ln -s "$packageBuild" "$NIX_BUILD_TOP/package-build"
-
-            mkdir -p "$NIX_BUILD_TOP/packages"
-      ''
-      + preUnpack;
-
-    postUnpack =
-      ''
-        mkdir -p "$NIX_BUILD_TOP/working"
-        ln -s "$NIX_BUILD_TOP/$sourceRoot" "$NIX_BUILD_TOP/working/$ename"
-      ''
-      + postUnpack;
-
-    buildPhase =
-      args.buildPhase or ''
-        runHook preBuild
-
-        # This is modified from stdenv buildPhase. foundMakefile is used in stdenv checkPhase.
-        if [[ ! ( -z "''${makeFlags-}" && -z "''${makefile:-}" && ! ( -e Makefile || -e makefile || -e GNUmakefile ) ) ]]; then
-          foundMakefile=1
-        fi
-
-        pushd "$NIX_BUILD_TOP"
-
-        emacs --batch -Q \
-            -L "$NIX_BUILD_TOP/package-build" \
-            -l "$melpa2nix" \
-            -f melpa2nix-build-package \
-            $ename $melpaVersion $commit
-
-        popd
-
-        runHook postBuild
-      '';
-
-    installPhase =
-      args.installPhase or ''
-        runHook preInstall
-
-        archive="$NIX_BUILD_TOP/packages/$ename-$melpaVersion.el"
-        if [ ! -f "$archive" ]; then
-            archive="$NIX_BUILD_TOP/packages/$ename-$melpaVersion.tar"
-        fi
-
-        emacs --batch -Q \
-            -l "$elpa2nix" \
-            -f elpa2nix-install-package \
-            "$archive" "$out/share/emacs/site-lisp/elpa"
-
-        runHook postInstall
-      '';
-
-    meta = {
-      homepage = args.src.meta.homepage or "https://melpa.org/#/${pname}";
-    } // meta;
-  }
-
-)
+}
diff --git a/pkgs/applications/editors/emacs/build-support/trivial.nix b/pkgs/applications/editors/emacs/build-support/trivial.nix
index 9a3b59246497..f95b6f3cdfc3 100644
--- a/pkgs/applications/editors/emacs/build-support/trivial.nix
+++ b/pkgs/applications/editors/emacs/build-support/trivial.nix
@@ -2,40 +2,38 @@
 
 { callPackage, lib, ... }@envargs:
 
-let
-  libBuildHelper = import ./lib-build-helper.nix;
-in
+lib.extendMkDerivation {
+  constructDrv = callPackage ./generic.nix envargs;
+  extendDrvArgs =
+    finalAttrs:
 
-libBuildHelper.extendMkDerivation' (callPackage ./generic.nix envargs) (
-  finalAttrs:
+    args:
 
-  args:
+    {
+      buildPhase =
+        args.buildPhase or ''
+          runHook preBuild
 
-  {
-    buildPhase =
-      args.buildPhase or ''
-        runHook preBuild
+          # This is modified from stdenv buildPhase. foundMakefile is used in stdenv checkPhase.
+          if [[ ! ( -z "''${makeFlags-}" && -z "''${makefile:-}" && ! ( -e Makefile || -e makefile || -e GNUmakefile ) ) ]]; then
+            foundMakefile=1
+          fi
 
-        # This is modified from stdenv buildPhase. foundMakefile is used in stdenv checkPhase.
-        if [[ ! ( -z "''${makeFlags-}" && -z "''${makefile:-}" && ! ( -e Makefile || -e makefile || -e GNUmakefile ) ) ]]; then
-          foundMakefile=1
-        fi
+          emacs -l package -f package-initialize -L . --batch -f batch-byte-compile *.el
 
-        emacs -l package -f package-initialize -L . --batch -f batch-byte-compile *.el
+          runHook postBuild
+        '';
 
-        runHook postBuild
-      '';
+      installPhase =
+        args.installPhase or ''
+          runHook preInstall
 
-    installPhase =
-      args.installPhase or ''
-        runHook preInstall
+          LISPDIR=$out/share/emacs/site-lisp
+          install -d $LISPDIR
+          install *.el *.elc $LISPDIR
 
-        LISPDIR=$out/share/emacs/site-lisp
-        install -d $LISPDIR
-        install *.el *.elc $LISPDIR
+          runHook postInstall
+        '';
+    };
 
-        runHook postInstall
-      '';
-  }
-
-)
+}
