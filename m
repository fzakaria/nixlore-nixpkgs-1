From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] move poc
Date: Tue, 07 Jan 2025 00:17:54 +0000
Message-ID: <371613.patch.f56e64a7b2a3@nixpkgs.nixlore.dev>
In-Reply-To: <371613@nixpkgs.nixlore.dev>
References: <371613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371613/commits/f56e64a7b2a3309d471c3cd97a802c3e6298fd24
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ui/uiua/package.nix |   2 +
 pkgs/poc/foo-ext/package.nix     |  32 +++++++
 pkgs/poc/foo/package.nix         |  33 +++++++
 pkgs/poc/keypunch/package.nix    |  72 +++++++++++++++
 pkgs/poc/mk-derivation-2.nix     | 147 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |   8 +-
 poc/foo-ext/package.nix          |  32 -------
 poc/foo/package.nix              |  33 -------
 poc/keypunch/package.nix         |  72 ---------------
 poc/mk-derivation-2.nix          | 147 -------------------------------
 10 files changed, 290 insertions(+), 288 deletions(-)
 create mode 100644 pkgs/poc/foo-ext/package.nix
 create mode 100644 pkgs/poc/foo/package.nix
 create mode 100644 pkgs/poc/keypunch/package.nix
 create mode 100644 pkgs/poc/mk-derivation-2.nix
 delete mode 100644 poc/foo-ext/package.nix
 delete mode 100644 poc/foo/package.nix
 delete mode 100644 poc/keypunch/package.nix
 delete mode 100644 poc/mk-derivation-2.nix

diff --git a/pkgs/by-name/ui/uiua/package.nix b/pkgs/by-name/ui/uiua/package.nix
index b0a59ab2cab7..19c3e0716d9e 100644
--- a/pkgs/by-name/ui/uiua/package.nix
+++ b/pkgs/by-name/ui/uiua/package.nix
@@ -57,6 +57,8 @@ lib.fix (
       touch $out
     '';
 
+    asd = libffi;
+
     meta = {
       changelog = "https://github.com/uiua-lang/uiua/blob/${src.rev}/changelog.md";
       description = "Stack-oriented array programming language with a focus on simplicity, beauty, and tacit code";
diff --git a/pkgs/poc/foo-ext/package.nix b/pkgs/poc/foo-ext/package.nix
new file mode 100644
index 000000000000..7098f9fd9d51
--- /dev/null
+++ b/pkgs/poc/foo-ext/package.nix
@@ -0,0 +1,32 @@
+{ poc-foo, ... }:
+
+poc-foo.overrideAttrs (
+  finalAttrs:
+  let
+    inherit (finalAttrs.__pkgs) pkgsBuildHost pkgsHostTarget;
+  in
+  prevAttrs: {
+    installPhase = ''
+      ${prevAttrs.installPhase or ""}
+      echo hello world $someVal
+    '';
+
+    someVal = "123";
+
+    sayer = pkgsBuildHost.kittysay;
+
+    depsInPath = prevAttrs.depsInPath // {
+      jdk = pkgsHostTarget.jdk17;
+    };
+
+    shellVars = prevAttrs.shellVars or { } // {
+      inherit (finalAttrs) someVal;
+    };
+
+    myself = finalAttrs.finalPackage;
+
+    bruv = finalAttrs.__pkgs;
+
+    outputz = finalAttrs.outputs; # outputs is actually set to [ "out" ] by default, even inside finalAttrs
+  }
+)
diff --git a/pkgs/poc/foo/package.nix b/pkgs/poc/foo/package.nix
new file mode 100644
index 000000000000..5bee226ab07d
--- /dev/null
+++ b/pkgs/poc/foo/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  mkDerivation2,
+  pkgsHostTarget, # we could also do finalAttrs.__pkgs.pkgsHostTarget, or use packages straight from the { ... }:
+  pkgsBuildHost,
+  ...
+}:
+
+(mkDerivation2 (finalAttrs: {
+  name = "foooooo";
+
+  src = pkgsHostTarget.balls.src;
+
+  sayer = pkgsBuildHost.cowsay;
+
+  installPhase = ''
+    ${lib.getExe finalAttrs.sayer} "My javac version is: $(javac -version 2>&1)"
+    touch $out
+  '';
+
+  depsInPath = {
+    jdk = pkgsBuildHost.jdk8;
+  };
+
+  ## this should probably go in mkDerivation2's definition
+  nativeBuildInputs = lib.attrValues finalAttrs.depsInPath;
+
+  shellVars = {
+    inherit (finalAttrs) src installPhase nativeBuildInputs;
+  };
+
+  justTheAttrs = finalAttrs;
+}))
diff --git a/pkgs/poc/keypunch/package.nix b/pkgs/poc/keypunch/package.nix
new file mode 100644
index 000000000000..b8c9614c28a6
--- /dev/null
+++ b/pkgs/poc/keypunch/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  mkDerivation2,
+  ...
+}:
+
+mkDerivation2 (finalAttrs: {
+  name = "${finalAttrs.pname}-${finalAttrs.version}"; # TODO: construct automatically
+  pname = "keypunch";
+  version = "5.1";
+
+  src = finalAttrs.__pkgs.fetchFromGitHub {
+    owner = "bragefuglseth";
+    repo = "keypunch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-C0WD8vBPlKvCJHVJHSfEbMIxNARoRrCn7PNebJ0rkoI=";
+  };
+
+  depsInPath = {
+    inherit (finalAttrs.__pkgs.pkgsBuildHost.rustPlatform) cargoSetupHook; # do we care that it's pkgsBuildHost?
+    inherit (finalAttrs.__pkgs.pkgsBuildHost)
+      cargo
+      rustc
+      meson
+      ninja
+      pkg-config
+      appstream
+      blueprint-compiler
+      desktop-file-utils
+      gettext
+      wrapGAppsHook4
+      ;
+  };
+
+  deps = {
+    inherit (finalAttrs.__pkgs.pkgsHostTarget) libadwaita;
+  };
+
+  # we use the value directly, so it's not overridable
+  cargoDeps = finalAttrs.__pkgs.rustPlatform.fetchCargoTarball {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-RufJy5mHuirAO056p5/w63jw5h00E41t+H4VQP3kPks=";
+  };
+
+  nativeBuildInputs = lib.attrValues finalAttrs.depsInPath;
+
+  buildInputs = map lib.getDev (lib.attrValues finalAttrs.deps);
+
+  shellVars = {
+    inherit (finalAttrs)
+      src
+      cargoDeps
+      nativeBuildInputs
+      buildInputs
+      ;
+  };
+
+  # TODO: check if this works or not
+  updateScript = finalAttrs.__pkgs.nix-update-script { };
+
+  meta = {
+    description = "Practice your typing skills";
+    homepage = "https://github.com/bragefuglseth/keypunch";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "keypunch";
+    maintainers = with lib.maintainers; [
+      tomasajt
+      getchoo
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/poc/mk-derivation-2.nix b/pkgs/poc/mk-derivation-2.nix
new file mode 100644
index 000000000000..94c5573677d3
--- /dev/null
+++ b/pkgs/poc/mk-derivation-2.nix
@@ -0,0 +1,147 @@
+{ lib, ... }@defaultPkgs: # this should be pkgs aka. pkgsHostTarget
+
+# opinion:
+# stdenv.*Platform should probably not be part of stdenv, but part of pkgs
+# perhaps something like pkgs.platforms.{build,host,target}
+
+let
+  # similar to lib.extends, but we don't `//` on top of prevAttrs
+  transforms =
+    transformation: rattrs: finalAttrs:
+    let
+      prevAttrs = rattrs finalAttrs;
+    in
+    transformation finalAttrs prevAttrs;
+
+in
+
+let
+  # Based on lib.makeExtensible, with modifications:
+  mkBaseDerivationExtensible =
+    rattrs:
+    let
+      overrideAttrs = f0: mkBaseDerivationExtensible (lib.extends (lib.toExtension f0) rattrs);
+
+      helperAttrs = {
+        inherit finalPackage;
+        __pkgs = defaultPkgs;
+      };
+
+      # NOTE: The following is a hint that will be printed by the Nix cli when
+      # encountering an infinite recursion. It must not be formatted into
+      # separate lines, because Nix would only show the last line of the comment.
+
+      # An infinite recursion here can be caused by having the attribute names of expression `e` in `.overrideAttrs(finalAttrs: previousAttrs: e)` depend on `finalAttrs`. Only the attribute values of `e` can depend on `finalAttrs`.
+      args = rattrs (args // helperAttrs);
+      #              ^^^^
+      # TODO: should overrideAttrs come before or after args?
+      finalPackage = mkBaseDerivationSimple ({ inherit overrideAttrs; } // args);
+    in
+    finalPackage;
+
+  # removes the non-essential attributes from all outputs of a plain derivation and overlays the extraAttrs attrset instead
+  populatePlainDerivation =
+    drv: extraAttrs:
+    let
+      stripDrv = drv: {
+        inherit (drv)
+          name
+          outputs
+          builder # maybe don't keep (part of drvAttrs)
+          args # maybe don't keep (part of drvAttrs)
+          system
+          drvPath
+          outPath
+          outputName
+          drvAttrs
+          type
+          ;
+      };
+
+      outputToAttrListElement = outputName: {
+        name = outputName;
+        value =
+          commonAttrs
+          // stripDrv drv.${outputName}
+          // {
+            outputSpecified = true; # used by lib.getOutput
+          }
+          //
+            # TODO: give the derivation control over the outputs.
+            #       `overrideAttrs` may not be the only attribute that needs
+            #       updating when switching outputs.
+            lib.optionalAttrs (extraAttrs ? overrideAttrs) {
+              # TODO: also add overrideAttrs when overrideAttrs is not custom, e.g. when not splicing.
+              overrideAttrs = f: (extraAttrs.overrideAttrs f).${outputName};
+            };
+      };
+
+      outputsAttrset = lib.listToAttrs (map outputToAttrListElement drv.outputs);
+      commonAttrs = outputsAttrset // { all = builtins.attrValues outputsAttrset; } // extraAttrs;
+    in
+    commonAttrs
+    // stripDrv drv
+    // {
+      outputSpecified = false; # unneeded, but maybe keep
+    };
+
+  mkBaseDerivationSimple =
+    inputAttrs':
+
+    let
+      inputAttrs =
+        assert true; # TODO: assert envVars only contains string, bool, number or derivation
+        inputAttrs';
+
+      mkAttrsForPlainDrv =
+        {
+          name,
+          outputs,
+          shellVars,
+          envVars,
+          stdenv,
+          ...
+        }@attrs:
+
+        ## TODO: don't allow special values in shellVars or envVars
+        {
+          __structuredAttrs = false; # TODO
+          inherit name outputs;
+          inherit (stdenv.buildPlatform) system;
+          builder = attrs.realBuilder or attrs.stdenv.shell;
+          args =
+            attrs.args or [
+              "-e"
+              (attrs.builder or ../stdenv/generic/default-builder.sh)
+            ];
+        }
+        // shellVars
+        // envVars # TODO: __structuredAttrs
+      ;
+
+      plainDrv = derivation (mkAttrsForPlainDrv inputAttrs);
+    in
+    populatePlainDerivation plainDrv inputAttrs;
+in
+
+let
+
+  # all builder-wrappers should implement something similar to this: transform attributes that will be passed to the builder one step below
+  transformAttrs =
+    finalAttrs: prevAttrs:
+    {
+      inherit (finalAttrs.__pkgs) stdenv;
+      outputs = [ "out" ];
+      doCheck = finalAttrs.stdenv.buildPlatform.canExecute finalAttrs.stdenv.hostPlatform;
+      envVars = { };
+    }
+    // prevAttrs
+    // {
+      shellVars = prevAttrs.shellVars // {
+        inherit (finalAttrs) name stdenv;
+      };
+    };
+
+  mkDerivation = rattrs: mkBaseDerivationExtensible (transforms transformAttrs rattrs);
+in
+mkDerivation
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ae1f955ec45e..35466aa28241 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -109,11 +109,11 @@ with pkgs;
 
   tests = callPackages ../test { };
 
-  mkDerivation2 = import ../../poc/mk-derivation-2.nix pkgs;
+  mkDerivation2 = import ../poc/mk-derivation-2.nix pkgs;
 
-  poc-foo = import ../../poc/foo/package.nix pkgs;
-  poc-foo-ext = import ../../poc/foo-ext/package.nix pkgs;
-  poc-keypunch = import ../../poc/keypunch/package.nix pkgs;
+  poc-foo = import ../poc/foo/package.nix pkgs;
+  poc-foo-ext = import ../poc/foo-ext/package.nix pkgs;
+  poc-keypunch = import ../poc/keypunch/package.nix pkgs;
 
   defaultPkgConfigPackages =
     # We don't want nix-env -q to enter this, because all of these are aliases.
diff --git a/poc/foo-ext/package.nix b/poc/foo-ext/package.nix
deleted file mode 100644
index 7098f9fd9d51..000000000000
--- a/poc/foo-ext/package.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ poc-foo, ... }:
-
-poc-foo.overrideAttrs (
-  finalAttrs:
-  let
-    inherit (finalAttrs.__pkgs) pkgsBuildHost pkgsHostTarget;
-  in
-  prevAttrs: {
-    installPhase = ''
-      ${prevAttrs.installPhase or ""}
-      echo hello world $someVal
-    '';
-
-    someVal = "123";
-
-    sayer = pkgsBuildHost.kittysay;
-
-    depsInPath = prevAttrs.depsInPath // {
-      jdk = pkgsHostTarget.jdk17;
-    };
-
-    shellVars = prevAttrs.shellVars or { } // {
-      inherit (finalAttrs) someVal;
-    };
-
-    myself = finalAttrs.finalPackage;
-
-    bruv = finalAttrs.__pkgs;
-
-    outputz = finalAttrs.outputs; # outputs is actually set to [ "out" ] by default, even inside finalAttrs
-  }
-)
diff --git a/poc/foo/package.nix b/poc/foo/package.nix
deleted file mode 100644
index 5bee226ab07d..000000000000
--- a/poc/foo/package.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  mkDerivation2,
-  pkgsHostTarget, # we could also do finalAttrs.__pkgs.pkgsHostTarget, or use packages straight from the { ... }:
-  pkgsBuildHost,
-  ...
-}:
-
-(mkDerivation2 (finalAttrs: {
-  name = "foooooo";
-
-  src = pkgsHostTarget.balls.src;
-
-  sayer = pkgsBuildHost.cowsay;
-
-  installPhase = ''
-    ${lib.getExe finalAttrs.sayer} "My javac version is: $(javac -version 2>&1)"
-    touch $out
-  '';
-
-  depsInPath = {
-    jdk = pkgsBuildHost.jdk8;
-  };
-
-  ## this should probably go in mkDerivation2's definition
-  nativeBuildInputs = lib.attrValues finalAttrs.depsInPath;
-
-  shellVars = {
-    inherit (finalAttrs) src installPhase nativeBuildInputs;
-  };
-
-  justTheAttrs = finalAttrs;
-}))
diff --git a/poc/keypunch/package.nix b/poc/keypunch/package.nix
deleted file mode 100644
index b8c9614c28a6..000000000000
--- a/poc/keypunch/package.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  mkDerivation2,
-  ...
-}:
-
-mkDerivation2 (finalAttrs: {
-  name = "${finalAttrs.pname}-${finalAttrs.version}"; # TODO: construct automatically
-  pname = "keypunch";
-  version = "5.1";
-
-  src = finalAttrs.__pkgs.fetchFromGitHub {
-    owner = "bragefuglseth";
-    repo = "keypunch";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-C0WD8vBPlKvCJHVJHSfEbMIxNARoRrCn7PNebJ0rkoI=";
-  };
-
-  depsInPath = {
-    inherit (finalAttrs.__pkgs.pkgsBuildHost.rustPlatform) cargoSetupHook; # do we care that it's pkgsBuildHost?
-    inherit (finalAttrs.__pkgs.pkgsBuildHost)
-      cargo
-      rustc
-      meson
-      ninja
-      pkg-config
-      appstream
-      blueprint-compiler
-      desktop-file-utils
-      gettext
-      wrapGAppsHook4
-      ;
-  };
-
-  deps = {
-    inherit (finalAttrs.__pkgs.pkgsHostTarget) libadwaita;
-  };
-
-  # we use the value directly, so it's not overridable
-  cargoDeps = finalAttrs.__pkgs.rustPlatform.fetchCargoTarball {
-    inherit (finalAttrs) pname version src;
-    hash = "sha256-RufJy5mHuirAO056p5/w63jw5h00E41t+H4VQP3kPks=";
-  };
-
-  nativeBuildInputs = lib.attrValues finalAttrs.depsInPath;
-
-  buildInputs = map lib.getDev (lib.attrValues finalAttrs.deps);
-
-  shellVars = {
-    inherit (finalAttrs)
-      src
-      cargoDeps
-      nativeBuildInputs
-      buildInputs
-      ;
-  };
-
-  # TODO: check if this works or not
-  updateScript = finalAttrs.__pkgs.nix-update-script { };
-
-  meta = {
-    description = "Practice your typing skills";
-    homepage = "https://github.com/bragefuglseth/keypunch";
-    license = lib.licenses.gpl3Plus;
-    mainProgram = "keypunch";
-    maintainers = with lib.maintainers; [
-      tomasajt
-      getchoo
-    ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/poc/mk-derivation-2.nix b/poc/mk-derivation-2.nix
deleted file mode 100644
index 79050f6649c2..000000000000
--- a/poc/mk-derivation-2.nix
+++ /dev/null
@@ -1,147 +0,0 @@
-{ lib, ... }@defaultPkgs: # this should be pkgs aka. pkgsHostTarget
-
-# opinion:
-# stdenv.*Platform should probably not be part of stdenv, but part of pkgs
-# perhaps something like pkgs.platforms.{build,host,target}
-
-let
-  # similar to lib.extends, but we don't `//` on top of prevAttrs
-  transforms =
-    transformation: rattrs: finalAttrs:
-    let
-      prevAttrs = rattrs finalAttrs;
-    in
-    transformation finalAttrs prevAttrs;
-
-in
-
-let
-  # Based on lib.makeExtensible, with modifications:
-  mkBaseDerivationExtensible =
-    rattrs:
-    let
-      overrideAttrs = f0: mkBaseDerivationExtensible (lib.extends (lib.toExtension f0) rattrs);
-
-      helperAttrs = {
-        inherit finalPackage;
-        __pkgs = defaultPkgs;
-      };
-
-      # NOTE: The following is a hint that will be printed by the Nix cli when
-      # encountering an infinite recursion. It must not be formatted into
-      # separate lines, because Nix would only show the last line of the comment.
-
-      # An infinite recursion here can be caused by having the attribute names of expression `e` in `.overrideAttrs(finalAttrs: previousAttrs: e)` depend on `finalAttrs`. Only the attribute values of `e` can depend on `finalAttrs`.
-      args = rattrs (args // helperAttrs);
-      #              ^^^^
-      # TODO: should overrideAttrs come before or after args?
-      finalPackage = mkBaseDerivationSimple ({ inherit overrideAttrs; } // args);
-    in
-    finalPackage;
-
-  # removes the non-essential attributes from all outputs of a plain derivation and overlays the extraAttrs attrset instead
-  populatePlainDerivation =
-    drv: extraAttrs:
-    let
-      stripDrv = drv: {
-        inherit (drv)
-          name
-          outputs
-          builder # maybe don't keep (part of drvAttrs)
-          args # maybe don't keep (part of drvAttrs)
-          system
-          drvPath
-          outPath
-          outputName
-          drvAttrs
-          type
-          ;
-      };
-
-      outputToAttrListElement = outputName: {
-        name = outputName;
-        value =
-          commonAttrs
-          // stripDrv drv.${outputName}
-          // {
-            outputSpecified = true; # used by lib.getOutput
-          }
-          //
-            # TODO: give the derivation control over the outputs.
-            #       `overrideAttrs` may not be the only attribute that needs
-            #       updating when switching outputs.
-            lib.optionalAttrs (extraAttrs ? overrideAttrs) {
-              # TODO: also add overrideAttrs when overrideAttrs is not custom, e.g. when not splicing.
-              overrideAttrs = f: (extraAttrs.overrideAttrs f).${outputName};
-            };
-      };
-
-      outputsAttrset = lib.listToAttrs (map outputToAttrListElement drv.outputs);
-      commonAttrs = outputsAttrset // { all = builtins.attrValues outputsAttrset; } // extraAttrs;
-    in
-    commonAttrs
-    // stripDrv drv
-    // {
-      outputSpecified = false; # unneeded, but maybe keep
-    };
-
-  mkBaseDerivationSimple =
-    inputAttrs':
-
-    let
-      inputAttrs =
-        assert true; # TODO: assert envVars only contains string, bool, number or derivation
-        inputAttrs';
-
-      mkAttrsForPlainDrv =
-        {
-          name,
-          outputs,
-          shellVars,
-          envVars,
-          stdenv,
-          ...
-        }@attrs:
-
-        ## TODO: don't allow special values in shellVars or envVars
-        {
-          __structuredAttrs = false; # TODO
-          inherit name outputs;
-          inherit (stdenv.buildPlatform) system;
-          builder = attrs.realBuilder or attrs.stdenv.shell;
-          args =
-            attrs.args or [
-              "-e"
-              (attrs.builder or ../pkgs/stdenv/generic/default-builder.sh)
-            ];
-        }
-        // shellVars
-        // envVars # TODO: __structuredAttrs
-      ;
-
-      plainDrv = derivation (mkAttrsForPlainDrv inputAttrs);
-    in
-    populatePlainDerivation plainDrv inputAttrs;
-in
-
-let
-
-  # all builder-wrappers should implement something similar to this: transform attributes that will be passed to the builder one step below
-  transformAttrs =
-    finalAttrs: prevAttrs:
-    {
-      inherit (finalAttrs.__pkgs) stdenv;
-      outputs = [ "out" ];
-      doCheck = finalAttrs.stdenv.buildPlatform.canExecute finalAttrs.stdenv.hostPlatform;
-      envVars = { };
-    }
-    // prevAttrs
-    // {
-      shellVars = prevAttrs.shellVars // {
-        inherit (finalAttrs) name stdenv;
-      };
-    };
-
-  mkDerivation = rattrs: mkBaseDerivationExtensible (transforms transformAttrs rattrs);
-in
-mkDerivation
