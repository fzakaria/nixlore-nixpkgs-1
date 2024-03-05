From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] darwin.installBinaryPackage: Refactor unpack-dmg-pkg hook into fetchdmg and fetchpkg
Date: Tue, 05 Mar 2024 13:05:11 +0000
Message-ID: <293498.patch.e47abdbbf6ed@nixpkgs.nixlore.dev>
In-Reply-To: <293498@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498/commits/e47abdbbf6ed8eeb1e167e596e6ab612e8acee7d
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchdmg/default.nix       | 28 +++++++++++++
 pkgs/build-support/fetchpkg/default.nix       | 27 +++++++++++++
 .../darwin/install-binary-package/default.nix | 40 ++++++-------------
 .../install-binary-package/unpack-dmg-pkg.sh  | 31 --------------
 pkgs/top-level/all-packages.nix               |  4 ++
 5 files changed, 71 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/build-support/fetchdmg/default.nix
 create mode 100644 pkgs/build-support/fetchpkg/default.nix
 delete mode 100644 pkgs/os-specific/darwin/install-binary-package/unpack-dmg-pkg.sh

diff --git a/pkgs/build-support/fetchdmg/default.nix b/pkgs/build-support/fetchdmg/default.nix
new file mode 100644
index 000000000000..4a53cdbeb7f1
--- /dev/null
+++ b/pkgs/build-support/fetchdmg/default.nix
@@ -0,0 +1,28 @@
+# This function downloads and unpacks a Darwin disk image.
+# This is primarily useful for binary applications distributed as
+# a dmg file.
+
+{
+  fetchzip,
+  _7zz,
+}:
+
+{
+  nativeBuildInputs ? [ ],
+  ...
+}@args:
+
+fetchzip (
+  args
+  // {
+    nativeBuildInputs = [ _7zz ] ++ nativeBuildInputs;
+
+    # Exclude */Applications files from extraction as they may
+    # contain a dangerous link path, causing 7zz to error.
+    # Exclude *com.apple.provenance xattr files from extraction
+    # as they may break an application's signature and notarization.
+    unpackCmd = ''
+      7zz x -bd -xr'!*/Applications' -xr'!*com.apple.provenance' "$curSrc"
+    '';
+  }
+)
diff --git a/pkgs/build-support/fetchpkg/default.nix b/pkgs/build-support/fetchpkg/default.nix
new file mode 100644
index 000000000000..2f85e0637bd8
--- /dev/null
+++ b/pkgs/build-support/fetchpkg/default.nix
@@ -0,0 +1,27 @@
+# This function downloads and unpacks a Darwin package file.
+# This is primarily useful for binary applications distributed as
+# a pkg file.
+
+{
+  fetchdmg,
+  libarchive,
+}:
+
+{
+  ...
+}@args:
+
+fetchdmg (
+  args
+  // {
+    nativeBuildInputs = [ libarchive ];
+
+    # Extract files from Payload or Payload~ file contained in given pkg if any.
+    # N.B.: Depending on how apps are packaged maxdepth might need to be adjusted
+    # or made adjustable
+    postFetch = ''
+      find . -name 'Payload*' -maxdepth 2 -print0 \
+        | xargs -0 -t -I % bsdtar -xf %
+    '';
+  }
+)
diff --git a/pkgs/os-specific/darwin/install-binary-package/default.nix b/pkgs/os-specific/darwin/install-binary-package/default.nix
index a97d25d8acad..31b307bc582c 100644
--- a/pkgs/os-specific/darwin/install-binary-package/default.nix
+++ b/pkgs/os-specific/darwin/install-binary-package/default.nix
@@ -1,9 +1,6 @@
 {
   lib,
   stdenvNoCC,
-  makeSetupHook,
-  _7zz,
-  libarchive,
 }:
 
 lib.extendMkDerivation {
@@ -11,7 +8,6 @@ lib.extendMkDerivation {
 
   excludeDrvArgNames = [
     "appName"
-    "sourceRoot"
   ];
 
   extendDrvArgs =
@@ -19,35 +15,23 @@ lib.extendMkDerivation {
     {
       appName ? ".",
       nativeBuildInputs ? [ ],
-      sourceRoot ? ".",
       ...
-    }@attrs:
+    }@args:
     let
-      unpackDmgPkg = makeSetupHook {
-        name = "unpack-dmg-pkg";
-        propagatedBuildInputs = [
-          _7zz
-          libarchive
-        ];
-      } ./unpack-dmg-pkg.sh;
       hasPhase = args: phase: if args ? "${phase}" then false else true;
     in
     {
-      dontMakeSourcesWritable = attrs.dontMakeSourcesWritable or true;
-      dontPatch = attrs.dontPatch or hasPhase attrs "patchPhase";
-      dontConfigure = attrs.dontConfigure or hasPhase attrs "configurePhase";
-      dontBuild = attrs.dontBuild or hasPhase attrs "buildPhase";
-      dontStrip = attrs.dontStrip or hasPhase attrs "stringPhase";
-      dontFixup = attrs.dontFixup or hasPhase attrs "fixupPhase";
-      dontCheck = attrs.dontCheck or hasPhase attrs "checkPhase";
-      doInstallCheck = attrs.doInstallCheck or false;
-
-      sourceRoot = if sourceRoot == "" then "" else "${attrs.pname}/${sourceRoot}";
-
-      nativeBuildInputs = [ unpackDmgPkg ] ++ nativeBuildInputs;
+      dontMakeSourcesWritable = args.dontMakeSourcesWritable or true;
+      dontPatch = args.dontPatch or hasPhase args "patchPhase";
+      dontConfigure = args.dontConfigure or hasPhase args "configurePhase";
+      dontBuild = args.dontBuild or hasPhase args "buildPhase";
+      dontStrip = args.dontStrip or hasPhase args "stringPhase";
+      dontFixup = args.dontFixup or hasPhase args "fixupPhase";
+      dontCheck = args.dontCheck or hasPhase args "checkPhase";
+      doInstallCheck = args.doInstallCheck or false;
 
       installPhase =
-        attrs.installPhase or ''
+        args.installPhase or ''
           runHook preInstall
 
           mkdir -p $out/Applications
@@ -57,12 +41,12 @@ lib.extendMkDerivation {
           runHook postInstall
         '';
 
-      installCheckPhase = attrs.installCheckPhase or null;
+      installCheckPhase = args.installCheckPhase or null;
 
       meta = {
         sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
         platforms = lib.platforms.darwin;
       }
-      // (attrs.meta or { });
+      // (args.meta or { });
     };
 }
diff --git a/pkgs/os-specific/darwin/install-binary-package/unpack-dmg-pkg.sh b/pkgs/os-specific/darwin/install-binary-package/unpack-dmg-pkg.sh
deleted file mode 100644
index 9ed3cc6ba483..000000000000
--- a/pkgs/os-specific/darwin/install-binary-package/unpack-dmg-pkg.sh
+++ /dev/null
@@ -1,31 +0,0 @@
-# shellcheck shell=bash
-unpackCmdHooks+=(unpackDmgPkg)
-unpackDmgPkg() {
-    case "$curSrc" in
-        *.dmg) unpackDmg "$curSrc";;
-        *.pkg) unpackPkg "$curSrc";;
-        *) return 1
-    esac
-}
-
-unpackDmg() {
-    _unpack "$1" "${2:-$pname}"
-}
-
-unpackPkg() {
-    # Extract files from Payload or Payload~ file contained in given pkg if any.
-    # Depending on how apps are packaged maxdepth might need to be adjusted
-    # or made adjustable
-    _unpack "$1" "${2:-$pname}"
-    ( cd "${2:-$pname}"; \
-      find . -name 'Payload*' -maxdepth 2 -print0 | xargs -0 -t -I % bsdtar -xf % \
-    )
-}
-
-_unpack() {
-    # Exclude */Applications files from extraction as they may
-    # contain a dangerous link path, causing 7zz to error.
-    # Exclude *com.apple.provenance xattr files from extraction as they
-    # break an application's signature and notarization.
-    7zz x -bd -o"$2" -xr'!*/Applications' -xr'!*com.apple.provenance' "$1"
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0aa6e787e188..f5e84af2e544 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -667,6 +667,10 @@ with pkgs;
     tests = pkgs.tests.fetchzip;
   };
 
+  fetchdmg = callPackage ../build-support/fetchdmg { };
+
+  fetchpkg = callPackage ../build-support/fetchpkg { };
+
   fetchDebianPatch = callPackage ../build-support/fetchdebianpatch { } // {
     tests = pkgs.tests.fetchDebianPatch;
   };
