From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] WIP: Build stuff
Date: Tue, 05 Dec 2023 02:21:19 +0000
Message-ID: <272179.patch.30f3c5d02afa@nixpkgs.nixlore.dev>
In-Reply-To: <272179@nixpkgs.nixlore.dev>
References: <272179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272179/commits/30f3c5d02afac975bdffdfa47ec8a4cb00bf4208
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/hooks/default.nix     |  5 +-
 pkgs/development/interpreters/python/link.py  | 82 +++++++++++++++++++
 .../python/mk-python-derivation.nix           | 28 ++++---
 .../python/python-packages-base.nix           | 68 +++++++++++----
 .../interpreters/python/with-packages.nix     |  8 +-
 5 files changed, 160 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/development/interpreters/python/link.py

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index c61cd77fc7ec..8f5b732cef0e 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -251,7 +251,10 @@ in {
   sphinxHook = callPackage ({ makePythonHook, installShellFiles }:
     makePythonHook {
       name = "python${python.pythonVersion}-sphinx-hook";
-      propagatedBuildInputs = [ pythonOnBuildForHost.pkgs.sphinx installShellFiles ];
+      propagatedBuildInputs = [
+        pythonOnBuildForHost.pkgs.sphinx
+        installShellFiles
+      ] ++ (pythonOnBuildForHost.pkgs.requiredPythonModules [ pythonOnBuildForHost.pkgs.sphinx ]);
       substitutions = {
         sphinxBuild = "${pythonOnBuildForHost.pkgs.sphinx}/bin/sphinx-build";
       };
diff --git a/pkgs/development/interpreters/python/link.py b/pkgs/development/interpreters/python/link.py
new file mode 100644
index 000000000000..c12cebce48d9
--- /dev/null
+++ b/pkgs/development/interpreters/python/link.py
@@ -0,0 +1,82 @@
+#!/usr/bin/env python3
+from functools import wraps
+from textwrap import dedent
+import os.path
+import stat
+import os
+import sys
+
+
+src = sys.argv[1]
+dst = sys.argv[2]
+
+
+def write_bin_wrapper(bin_name):
+    """Write a bin wrapper with NIX_PYTHONPATH set"""
+    src_bin = os.path.join(src, "bin", bin_name)
+    dst_bin = os.path.join(dst, "bin", bin_name)
+
+    # TODO: Non-executable files
+
+    script = "#!/usr/bin/env bash" + dedent("""
+    export NIX_PYTHONPATH="%s"
+    exec %s "$@"
+    """ % (os.environ["PYTHONPATH"], src_bin))
+
+    with open(dst_bin, "w") as fd:
+        fd.write(script)
+
+        mode = os.fstat(fd.fileno()).st_mode
+        mode |= stat.S_IXUSR | stat.S_IXGRP | stat.S_IXOTH
+        os.fchmod(fd.fileno(), stat.S_IMODE(mode))
+
+
+@wraps(os.mkdir)
+def mkdir(*args, **kwargs):
+    """Wraps os.mkdir but doesn't fail on existing file"""
+    try:
+        os.mkdir(*args, **kwargs)
+    except FileExistsError:
+        pass
+
+
+def symlink_tree(src: str, dst: str):
+    mkdir(dst)
+
+    for root, dirs, files in os.walk(src):
+        dst_dir = os.path.join(dst, root.removeprefix(src).removeprefix(os.path.sep))
+        mkdir(dst_dir)
+
+        for dir in dirs:
+            mkdir(os.path.join(dst_dir, dir))
+        for filename in files:
+            os.symlink(os.path.join(root, filename), os.path.join(dst_dir, filename))
+
+
+if __name__ == "__main__":
+    # If the store path is a simple file no special handling can be done.
+    st = os.lstat(src)
+    if not stat.S_ISDIR(st.st_mode):
+        os.symlink(src, dst)
+        exit(0)
+
+    os.mkdir(dst)
+
+    for filename in os.listdir(src):
+        src_file = os.path.join(src, filename)
+        dst_file = os.path.join(dst, filename)
+
+        # Wrap bin's in a wrapper that sets NIX_PYTHONPATH.
+        if filename == "bin":
+            os.mkdir(dst_file)
+            for bin_name in os.listdir(src_file):
+                write_bin_wrapper(bin_name)
+            continue
+
+        st = os.lstat(src_file)
+        if stat.S_ISDIR(st.st_mode):
+            symlink_tree(src_file, dst_file)
+            continue
+
+        # For all other files we place a symlink to the original Python derivation.
+        os.symlink(src_file, dst_file)
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 0d6ab2224991..fc5fa45b11dc 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -8,6 +8,7 @@
 , ensureNewerSourcesForZipFilesHook
 # Whether the derivation provides a Python module or not.
 , toPythonModule
+, requiredPythonModules
 , namePrefix
 , update-python-libraries
 , setuptools
@@ -233,6 +234,8 @@ let
       inherit build-system;
     };
 
+  nativeBuildInputs' = nativeBuildInputs ++ build-system;
+
   # Keep extra attributes from `attrs`, e.g., `patchPhase', etc.
   self = toPythonModule (stdenv.mkDerivation ((cleanAttrs attrs) // {
 
@@ -270,12 +273,14 @@ let
       else
         pypaBuildHook
     ) (
-      if isBootstrapPackage then
-        pythonRuntimeDepsCheckHook.override {
-          inherit (python.pythonOnBuildForHost.pkgs.bootstrap) packaging;
-        }
-      else
-        pythonRuntimeDepsCheckHook
+      null
+      # TODO: Reimplement as a passthru.tests once https://github.com/NixOS/nixpkgs/pull/272177 is merged
+      # if isBootstrapPackage then
+      #   pythonRuntimeDepsCheckHook.override {
+      #     inherit (python.pythonOnBuildForHost.pkgs.bootstrap) packaging;
+      #   }
+      # else
+      #   pythonRuntimeDepsCheckHook
     )] ++ optionals (format' == "wheel") [
       wheelUnpackHook
     ] ++ optionals (format' == "egg") [
@@ -287,19 +292,16 @@ let
         }
       else
         pypaInstallHook
-    )] ++ optionals (stdenv.buildPlatform == stdenv.hostPlatform) [
-      # This is a test, however, it should be ran independent of the checkPhase and checkInputs
-      pythonImportsCheckHook
-    ] ++ optionals (python.pythonAtLeast "3.3") [
+    )] ++ optionals (python.pythonAtLeast "3.3") [
       # Optionally enforce PEP420 for python3
       pythonNamespacesHook
     ] ++ optionals withDistOutput [
       pythonOutputDistHook
-    ] ++ nativeBuildInputs ++ build-system;
+    ] ++ nativeBuildInputs' ++ requiredPythonModules nativeBuildInputs';
 
     buildInputs = validatePythonMatches "buildInputs" (buildInputs ++ pythonPath);
 
-    propagatedBuildInputs = validatePythonMatches "propagatedBuildInputs" (propagatedBuildInputs ++ dependencies ++ [
+    propagatedBuildInputs = validatePythonMatches "propagatedBuildInputs" (propagatedBuildInputs ++ [
       # we propagate python even for packages transformed with 'toPythonApplication'
       # this pollutes the PATH but avoids rebuilds
       # see https://github.com/NixOS/nixpkgs/issues/170887 for more context
@@ -312,7 +314,7 @@ let
 
     # Python packages don't have a checkPhase, only an installCheckPhase
     doCheck = false;
-    doInstallCheck = attrs.doCheck or true;
+    doInstallCheck = false; #attrs.doCheck or true;
     nativeInstallCheckInputs = [
     ] ++ optionals (format' == "setuptools") [
       # Longer-term we should get rid of this and require
diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index 2306292eb8c8..d38b507443b9 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -8,6 +8,7 @@ self:
 
 let
   inherit (self) callPackage;
+  inherit (lib) concatMap;
 
   namePrefix = python.libPrefix + "-";
 
@@ -42,17 +43,14 @@ let
     inherit toPythonModule; # Libraries provide modules
   }));
 
-  buildPythonApplication = makeOverridablePythonPackage (lib.makeOverridable (callPackage mkPythonDerivation {
-    namePrefix = "";        # Python applications should not have any prefix
-    toPythonModule = x: x;  # Application does not provide modules.
-  }));
+  buildPythonApplication = args: toPythonApplication (buildPythonPackage args);
 
   # Check whether a derivation provides a Python module.
   hasPythonModule = drv: drv?pythonModule && drv.pythonModule == python;
 
   # Get list of required Python modules given a list of derivations.
   requiredPythonModules = drvs: let
-    modules = lib.filter hasPythonModule drvs;
+    modules = lib.filter hasPythonModule (if lib.isAttrs drvs then [ drvs ] else drvs);
   in lib.unique ([python] ++ modules ++ lib.concatLists (lib.catAttrs "requiredPythonModules" modules));
 
   # Create a PYTHONPATH from a list of derivations. This function recurses into the items to find derivations
@@ -63,7 +61,7 @@ let
 
   # Convert derivation to a Python module.
   toPythonModule = drv:
-    drv.overrideAttrs( oldAttrs: {
+    (drv.pythonPackage or drv).overrideAttrs( oldAttrs: {
       # Use passthru in order to prevent rebuilds when possible.
       passthru = (oldAttrs.passthru or {})// {
         pythonModule = python;
@@ -71,21 +69,59 @@ let
         requiredPythonModules =
           builtins.addErrorContext
           "while calculating requiredPythonModules for ${drv.name or drv.pname}:"
-          (requiredPythonModules drv.propagatedBuildInputs);
+          (requiredPythonModules (drv.propagatedBuildInputs ++ drv.passthru.dependencies or []));
       };
     });
 
   # Convert a Python library to an application.
-  toPythonApplication = drv:
-    drv.overrideAttrs( oldAttrs: {
-      passthru = (oldAttrs.passthru or {}) // {
-        # Remove Python prefix from name so we have a "normal" name.
-        # While the prefix shows up in the store path, it won't be
-        # used by `nix-env`.
-        name = removePythonPrefix oldAttrs.name;
-        pythonModule = false;
+  toPythonApplication = drv':
+    lib.makeOverridable ({
+      optional-dependencies ? [ ],
+    }:
+    let
+      drv = drv'.overrideAttrs( oldAttrs: {
+        passthru = (oldAttrs.passthru or {}) // {
+          # Remove Python prefix from name so we have a "normal" name.
+          # While the prefix shows up in the store path, it won't be
+          # used by `nix-env`.
+          name = removePythonPrefix oldAttrs.name;
+          pythonModule = false;
+        };
+      });
+
+      outputs = drv.outputs or [ "out" ];
+    in stdenv.mkDerivation {
+      inherit (drv) name version;
+      inherit outputs;
+
+      nativeBuildInputs = [ python ];
+      buildInputs = requiredPythonModules (
+        [ drv' ]
+        ++ concatMap (group: drv.passthru.optional-dependencies.${group}) optional-dependencies
+      );
+
+      dontUnpack = true;
+      dontConfigure = true;
+      dontBuild = true;
+
+      installPhase = ''
+        runHook preInstall
+        ${lib.concatStringsSep "\n" (map (output: "python3 ${./link.py} ${drv.${output}} \$${output}") outputs)}
+        runHook postInstall
+       '';
+
+      passthru = drv.passthru // {
+        pythonPackage = drv';
+      } // lib.optionalAttrs (drv ? src) {
+        inherit (drv) src;
       };
-    });
+
+      inherit (drv) meta;
+    } // lib.optionalAttrs (drv ? pname) {
+      inherit (drv) pname;
+    } // lib.optionalAttrs (drv ? version) {
+      inherit (drv) version;
+    }) { };
 
   disabled = drv: throw "${removePythonPrefix (drv.pname or drv.name)} not supported for interpreter ${python.executable}";
 
diff --git a/pkgs/development/interpreters/python/with-packages.nix b/pkgs/development/interpreters/python/with-packages.nix
index e1de0b2ee4ca..92ed5a22345c 100644
--- a/pkgs/development/interpreters/python/with-packages.nix
+++ b/pkgs/development/interpreters/python/with-packages.nix
@@ -1,3 +1,9 @@
 { buildEnv, pythonPackages }:
 
-f: let packages = f pythonPackages; in buildEnv.override { extraLibs = packages; }
+f: let
+  packages = f pythonPackages;
+in
+buildEnv.override {
+  # Compute required dependencies recursively.
+  extraLibs = packages ++ pythonPackages.requiredPythonModules packages;
+}
