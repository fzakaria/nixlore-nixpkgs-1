From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] Add mkPackageWithDeps
Date: Sun, 17 Mar 2024 21:58:23 +0000
Message-ID: <296769.patch.8526b44e9995@nixpkgs.nixlore.dev>
In-Reply-To: <296769@nixpkgs.nixlore.dev>
References: <296769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296769/commits/8526b44e999587d00723b281f291445e37126747
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This shows the `deps` pattern, merging the following into a
single fixpoint, from https://github.com/NixOS/nixpkgs/issues/273815

 - package function args (`this.deps`)
 - mkDerivation args (`this.setup`)
 - derivation args (`this.drvAttrs`)
 - package attributes (`this.public`)
---
 lib/customisation.nix                       |  12 +-
 pkgs/build-support/package/make-package.nix | 181 ++++++++++++++++++++
 pkgs/by-name/he/hello/package.nix           | 110 ++++++------
 pkgs/stdenv/generic/default.nix             |   6 +
 pkgs/stdenv/generic/make-derivation.nix     |   1 +
 pkgs/top-level/all-packages.nix             |   6 +
 6 files changed, 263 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/build-support/package/make-package.nix

diff --git a/lib/customisation.nix b/lib/customisation.nix
index be6585d5fa6e..ac9dfb1b9d31 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -170,7 +170,17 @@ rec {
       in
       if isAttrs result then
         result
-        // {
+        # Overriding `overrideDerivation` and `overrideAttrs` is a hack:
+        # `callPackage` shouldn't have to be aware of those functions and then
+        # fix them up, but it has to because the package arguments aren't part of
+        # the package fixpoint in `mkDerivation`.
+        #
+        # If the original package defines its own `override` method, but not
+        # `overrideDerivation`, we can assume it's a callPackage-aware `mkPackage`
+        # call.
+        # Otherwise, it is a legacy package, for which we still need to perform
+        # the hacky fixup.
+        // optionalAttrs (!(result ? override) || (result ? overrideDerivation)) {
           override = overrideArgs;
           overrideDerivation = fdrv: overrideResult (x: overrideDerivation x fdrv);
           ${if result ? overrideAttrs then "overrideAttrs" else null} =
diff --git a/pkgs/build-support/package/make-package.nix b/pkgs/build-support/package/make-package.nix
new file mode 100644
index 000000000000..1122d89779c6
--- /dev/null
+++ b/pkgs/build-support/package/make-package.nix
@@ -0,0 +1,181 @@
+{
+  lib,
+  callPackage,
+  stdenv,
+  config,
+  ...
+}:
+let
+  checkMeta = import ../../stdenv/generic/check-meta.nix {
+    inherit lib config;
+    # Nix itself uses the `system` field of a derivation to decide where
+    # to build it. This is a bit confusing for cross compilation.
+    inherit (stdenv) hostPlatform;
+  };
+
+  baseLayer = this: {
+    pos = builtins.unsafeGetAttrPos "name" this;
+    # TODO: drvAttrs won't be available in RFC 92 dynamic derivations or multi-derivation packages.
+    validity = checkMeta.assertValidity {
+      inherit (this.public) meta;
+      attrs = this.drvAttrs // {
+        inherit (this) meta;
+      };
+    };
+
+    # In the repl, use :p pkg.help
+    # Since https://github.com/NixOS/nix/pull/10208
+    help =
+      if this.deps == { } then
+        ''
+          # Overriding dependencies
+
+          This package does not have overridable dependencies using the .override attribute.
+
+        ''
+      else
+        ''
+          # Overriding dependencies
+
+          This package allows its dependencies to be overridden, using the .override
+          attribute. For example:
+
+              pkg.override (old: { dep = f old.dep; })
+
+          Instead of dep, you may set the following attributes:
+
+              ${lib.concatMapStringsSep ", " lib.strings.escapeNixIdentifier (lib.attrNames this.deps)}
+        '';
+
+    deps = { };
+
+    public =
+      builtins.intersectAttrs {
+        tests = null;
+        version = null;
+      } this
+      // {
+        /*
+          The marker for a [package attribute set](https://nixos.org/manual/nix/stable/glossary.html#package-attribute-set).
+          The value is "derivation" for historical reasons.
+        */
+        type = "derivation";
+
+        # FIXME: this assumes this.drvAttrs, which is a bad dependency on the
+        #        derivation layer
+        meta = checkMeta.commonMeta {
+          inherit (this) validity pos;
+          attrs = this.drvAttrs // {
+            inherit (this) meta;
+          };
+          references =
+            this.drvAttrs.nativeBuildInputs or [ ]
+            ++ this.drvAttrs.buildInputs or [ ]
+            ++ this.drvAttrs.propagatedNativeBuildInputs or [ ]
+            ++ this.drvAttrs.propagatedBuildInputs or [ ];
+        };
+
+        inherit (this) help name;
+
+        override =
+          f:
+          this.extend (
+            this: old: {
+              deps = old.deps // f old.deps;
+            }
+          );
+
+        overrideAttrs =
+          f:
+          this.extend (
+            this: old: {
+              setup =
+                old.setup
+                // (lib.toExtension f) (
+                  this.setup or { }
+                  // {
+                    finalPackage = this.public;
+                  }
+                ) old.setup or { };
+            }
+          );
+      };
+  };
+
+  layers.derivation =
+    { stdenv, ... }:
+    this: old:
+    let
+      outputs = lib.genAttrs (this.drvAttrs.outputs) (
+        outputName:
+        this.public
+        // {
+          outPath =
+            assert this.validity.handled;
+            this.drvOutAttrs.${outputName};
+          inherit outputName;
+          outputSpecified = true;
+        }
+      );
+    in
+    {
+      drvAttrs = stdenv.makeDerivationArgument (
+        (
+          if this ? version then
+            {
+              pname = this.name;
+              inherit (this) version;
+            }
+          else
+            {
+              inherit (this) name;
+            }
+        )
+        // this.setup
+      );
+      drvOutAttrs = builtins.derivationStrict this.drvAttrs;
+      public =
+        old.public
+        // rec {
+          outPath =
+            assert this.validity.handled;
+            this.drvOutAttrs.${outputName};
+          outputName = lib.head this.drvAttrs.outputs;
+          # legacy attribute for single-drv packages
+          drvPath =
+            assert this.validity.handled;
+            this.drvOutAttrs.drvPath;
+        }
+        // outputs;
+    };
+
+  layers.withDeps =
+    f: this: old:
+    let
+      spy = lib.setFunctionArgs (args: { inherit args; }) (lib.functionArgs f);
+      # TODO: make callPackage a parameter?
+      values = (callPackage spy { }).args;
+      old2 = old // {
+        deps = old.deps or { } // values;
+      };
+      r = f (lib.mapAttrs (name: value: this.deps.${name}) values);
+      r' = if lib.isList r then lib.composeManyExtensions r else r;
+    in
+    old2 // r' this old2;
+  # lib.composeExtensions f ({ })
+
+  # TODO: layers.meson
+  # TODO: layers.cmake
+  # TODO: layers.pkg-config
+  # TODO: layers.<some language>
+
+  mkPackage = f: lib.encapsulate (lib.extends f baseLayer);
+  mkPackageWithDeps = f: mkPackage (layers.withDeps f);
+in
+{
+  inherit
+    layers
+    mkPackage
+    mkPackageWithDeps
+    ;
+}
diff --git a/pkgs/by-name/he/hello/package.nix b/pkgs/by-name/he/hello/package.nix
index 0590131913f4..1074a37c53d3 100644
--- a/pkgs/by-name/he/hello/package.nix
+++ b/pkgs/by-name/he/hello/package.nix
@@ -1,59 +1,65 @@
-{
-  callPackage,
-  lib,
-  stdenv,
-  fetchurl,
-  nixos,
-  testers,
-  versionCheckHook,
-  hello,
-}:
+{ mkPackageWithDeps, layers }:
+mkPackageWithDeps (
+  {
+    stdenv,
+    fetchurl,
+    testers,
+    lib,
+    callPackage,
+    versionCheckHook,
+  }:
+  [
+    (layers.derivation { inherit stdenv; })
+    (this: old: {
+      name = "hello";
+      version = "2.12.1";
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "hello";
-  version = "2.12.1";
+      setup = old.setup or { } // {
+        src = fetchurl {
+          url = "mirror://gnu/hello/hello-${this.version}.tar.gz";
+          hash = "sha256-jZkUKv2SV28wsM18tCqNxoCZmLxdYH2Idh9RLibH2yA=";
+        };
 
-  src = fetchurl {
-    url = "mirror://gnu/hello/hello-${finalAttrs.version}.tar.gz";
-    hash = "sha256-jZkUKv2SV28wsM18tCqNxoCZmLxdYH2Idh9RLibH2yA=";
-  };
+        doCheck = true;
+        doInstallCheck = true;
+        nativeInstallCheckInputs = [
+          versionCheckHook
+        ];
 
-  # The GNU Hello `configure` script detects how to link libiconv but fails to actually make use of that.
-  # Unfortunately, this cannot be a patch to `Makefile.am` because `autoreconfHook` causes a gettext
-  # infrastructure mismatch error when trying to build `hello`.
-  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
-    NIX_LDFLAGS = "-liconv";
-  };
+        # Give hello some install checks for testing purpose.
+        postInstallCheck = ''
+          stat "''${!outputBin}/bin/${this.meta.mainProgram}"
+        '';
+      };
 
-  doCheck = true;
+      # The GNU Hello `configure` script detects how to link libiconv but fails to actually make use of that.
+      # Unfortunately, this cannot be a patch to `Makefile.am` because `autoreconfHook` causes a gettext
+      # infrastructure mismatch error when trying to build `hello`.
+      env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+        NIX_LDFLAGS = "-liconv";
+      };
 
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
+      public = old.public // {
+        tests = {
+          version = testers.testVersion { package = this.public; };
 
-  # Give hello some install checks for testing purpose.
-  postInstallCheck = ''
-    stat "''${!outputBin}/bin/${finalAttrs.meta.mainProgram}"
-  '';
+          run = callPackage ./test.nix { hello = this.public; };
+        };
+      };
 
-  passthru.tests = {
-    version = testers.testVersion { package = hello; };
-  };
-
-  passthru.tests.run = callPackage ./test.nix { hello = finalAttrs.finalPackage; };
-
-  meta = {
-    description = "Program that produces a familiar, friendly greeting";
-    longDescription = ''
-      GNU Hello is a program that prints "Hello, world!" when you run it.
-      It is fully customizable.
-    '';
-    homepage = "https://www.gnu.org/software/hello/manual/";
-    changelog = "https://git.savannah.gnu.org/cgit/hello.git/plain/NEWS?h=v${finalAttrs.version}";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ stv0g ];
-    mainProgram = "hello";
-    platforms = lib.platforms.all;
-  };
-})
+      meta = {
+        description = "Program that produces a familiar, friendly greeting";
+        longDescription = ''
+          GNU Hello is a program that prints "Hello, world!" when you run it.
+          It is fully customizable.
+        '';
+        homepage = "https://www.gnu.org/software/hello/manual/";
+        changelog = "https://git.savannah.gnu.org/cgit/hello.git/plain/NEWS?h=v${this.version}";
+        license = lib.licenses.gpl3Plus;
+        maintainers = with lib.maintainers; [ stv0g ];
+        mainProgram = "hello";
+        platforms = lib.platforms.all;
+      };
+    })
+  ]
+)
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index fe9843c6b120..ca78932ecbc6 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -63,6 +63,10 @@ let
       # This is convient to have as a parameter so the stdenv "adapters" work better
       mkDerivationFromStdenv ?
         stdenv: (import ./make-derivation.nix { inherit lib config; } stdenv).mkDerivation,
+
+      # TODO: unify with the above
+      makeDerivationArgumentFromStdenv ?
+        stdenv: (import ./make-derivation.nix { inherit lib config; } stdenv).makeDerivationArgument,
     }:
 
     let
@@ -201,6 +205,8 @@ let
 
       mkDerivation = mkDerivationFromStdenv stdenv;
 
+      makeDerivationArgument = makeDerivationArgumentFromStdenv stdenv;
+
       inherit fetchurlBoot;
 
       inherit overrides;
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index d88ba53fbb47..0de4d494f586 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -677,4 +677,5 @@ extendDerivation
 in
 {
   inherit mkDerivation;
+  inherit makeDerivationArgument;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2a9a047d7768..d0efff0227c9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -115,6 +115,12 @@ with pkgs;
       import ./pkg-config/defaultPkgConfigPackages.nix pkgs
     ) // { __attrsFailEvaluation = true; };
 
+  inherit (import ../build-support/package/make-package.nix { inherit callPackage config lib stdenv; })
+    layers
+    mkPackage
+    mkPackageWithDeps
+    ;
+
   ### Nixpkgs maintainer tools
 
   nix-generate-from-cpan = callPackage ../../maintainers/scripts/nix-generate-from-cpan.nix { };
