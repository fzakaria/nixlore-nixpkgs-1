From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] mkDerivation2: add POC
Date: Tue, 07 Jan 2025 00:17:52 +0000
Message-ID: <371613.patch.24f111701f66@nixpkgs.nixlore.dev>
In-Reply-To: <371613@nixpkgs.nixlore.dev>
References: <371613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371613/commits/24f111701f6638297efa5e6cddfa5fad5b2abcd8
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix |   6 ++
 poc/foo-ext/package.nix         |  28 +++++++
 poc/foo/package.nix             |  28 +++++++
 poc/keypunch/package.nix        |  88 ++++++++++++++++++++
 poc/mk-derivation-2.nix         | 143 ++++++++++++++++++++++++++++++++
 5 files changed, 293 insertions(+)
 create mode 100644 poc/foo-ext/package.nix
 create mode 100644 poc/foo/package.nix
 create mode 100644 poc/keypunch/package.nix
 create mode 100644 poc/mk-derivation-2.nix

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e9c20f5904ff..ae1f955ec45e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -109,6 +109,12 @@ with pkgs;
 
   tests = callPackages ../test { };
 
+  mkDerivation2 = import ../../poc/mk-derivation-2.nix pkgs;
+
+  poc-foo = import ../../poc/foo/package.nix pkgs;
+  poc-foo-ext = import ../../poc/foo-ext/package.nix pkgs;
+  poc-keypunch = import ../../poc/keypunch/package.nix pkgs;
+
   defaultPkgConfigPackages =
     # We don't want nix-env -q to enter this, because all of these are aliases.
     dontRecurseIntoAttrs (
diff --git a/poc/foo-ext/package.nix b/poc/foo-ext/package.nix
new file mode 100644
index 000000000000..d4e471a45141
--- /dev/null
+++ b/poc/foo-ext/package.nix
@@ -0,0 +1,28 @@
+{ poc-foo, ... }:
+
+poc-foo.overrideAttrs (
+  finalAttrs: prevAttrs: {
+    installPhase = ''
+      ${prevAttrs.installPhase or ""}
+      echo hello world $someVal
+    '';
+
+    someVal = "123";
+
+    sayer = finalAttrs.__pkgs.buildPackages.kittysay;
+
+    depsInPath = prevAttrs.depsInPath // {
+      jdk = finalAttrs.__pkgs.jdk17;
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
diff --git a/poc/foo/package.nix b/poc/foo/package.nix
new file mode 100644
index 000000000000..c8f3b63063d7
--- /dev/null
+++ b/poc/foo/package.nix
@@ -0,0 +1,28 @@
+{ lib, mkDerivation2, ... }:
+
+(mkDerivation2 (finalAttrs: {
+  name = "foooooo";
+
+  src = finalAttrs.__pkgs.balls.src;
+
+  sayer = finalAttrs.__pkgs.buildPackages.cowsay;
+
+  installPhase = ''
+    ${lib.getExe finalAttrs.sayer} "My javac version is: $(javac -version 2>&1)"
+
+    touch $out
+  '';
+
+  depsInPath = {
+    jdk = finalAttrs.__pkgs.pkgsBuildHost.jdk8;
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
diff --git a/poc/keypunch/package.nix b/poc/keypunch/package.nix
new file mode 100644
index 000000000000..73e2d3fa937b
--- /dev/null
+++ b/poc/keypunch/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  mkDerivation2,
+  fetchFromGitHub,
+  nix-update-script,
+  ...
+}:
+
+mkDerivation2 (finalAttrs: {
+  name = "${finalAttrs.pname}-${finalAttrs.version}"; # TODO: construct automatically
+  pname = "keypunch";
+  version = "5.1";
+
+  src = fetchFromGitHub {
+    owner = "bragefuglseth";
+    repo = "keypunch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-C0WD8vBPlKvCJHVJHSfEbMIxNARoRrCn7PNebJ0rkoI=";
+  };
+
+  inherit (finalAttrs.__pkgs.pkgsBuildHost.rustPlatform) fetchCargoTarball cargoSetupHook; # do we care that it's pkgsBuildHost?
+  inherit (finalAttrs.__pkgs.pkgsBuildHost)
+    cargo
+    rustc
+    meson
+    ninja
+    pkg-config
+    appstream
+    blueprint-compiler
+    desktop-file-utils
+    gettext
+    wrapGAppsHook4
+    ;
+  inherit (finalAttrs.__pkgs.pkgsHostTarget) libadwaita;
+
+  cargoDeps = finalAttrs.fetchCargoTarball {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-RufJy5mHuirAO056p5/w63jw5h00E41t+H4VQP3kPks=";
+  };
+
+  # new syntax for this would be useful
+  nativeBuildInputs = with finalAttrs; [
+    # getDev should be used
+
+    cargoSetupHook
+    cargo
+    rustc
+
+    meson
+    ninja
+
+    pkg-config
+    appstream
+    blueprint-compiler
+    desktop-file-utils
+    gettext
+
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    (lib.getDev finalAttrs.libadwaita)
+  ];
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
+  updateScript = nix-update-script { };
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
diff --git a/poc/mk-derivation-2.nix b/poc/mk-derivation-2.nix
new file mode 100644
index 000000000000..0ec952ead1b6
--- /dev/null
+++ b/poc/mk-derivation-2.nix
@@ -0,0 +1,143 @@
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
+      # NOTE: The following is a hint that will be printed by the Nix cli when
+      # encountering an infinite recursion. It must not be formatted into
+      # separate lines, because Nix would only show the last line of the comment.
+
+      # An infinite recursion here can be caused by having the attribute names of expression `e` in `.overrideAttrs(finalAttrs: previousAttrs: e)` depend on `finalAttrs`. Only the attribute values of `e` can depend on `finalAttrs`.
+      args = rattrs (args // { inherit finalPackage; });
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
+          builder
+          args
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
+              (attrs.builder or ../pkgs/stdenv/generic/default-builder.sh)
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
+      __pkgs = defaultPkgs;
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
