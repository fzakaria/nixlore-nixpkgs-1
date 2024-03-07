From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] darwin.installBinaryPackage: init
Date: Thu, 07 Mar 2024 05:14:44 +0000
Message-ID: <293961.patch.2fd27b119f37@nixpkgs.nixlore.dev>
In-Reply-To: <293961@nixpkgs.nixlore.dev>
References: <293961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293961/commits/2fd27b119f37b5b2eec1c2e41024792b9ba12e4f
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/install-binary-package/default.nix | 52 +++++++++++++++++++
 .../install-binary-package/unpack-dmg-pkg.sh  | 29 +++++++++++
 pkgs/top-level/darwin-packages.nix            |  2 +
 3 files changed, 83 insertions(+)
 create mode 100644 pkgs/os-specific/darwin/install-binary-package/default.nix
 create mode 100644 pkgs/os-specific/darwin/install-binary-package/unpack-dmg-pkg.sh

diff --git a/pkgs/os-specific/darwin/install-binary-package/default.nix b/pkgs/os-specific/darwin/install-binary-package/default.nix
new file mode 100644
index 000000000000..4e8d45f5bfbc
--- /dev/null
+++ b/pkgs/os-specific/darwin/install-binary-package/default.nix
@@ -0,0 +1,52 @@
+{ lib, stdenvNoCC, makeSetupHook, _7zz, libarchive }:
+
+{ pname
+, version
+, src
+, buildInputs ? []
+, nativeBuildInputs ? []
+, propagatedBuildInputs ? []
+, postInstall ? null
+, appName ? "."
+, sourceRoot ? "."
+, ...
+}@args:
+
+let
+  unpackDmgPkg = makeSetupHook {
+    name = "unpack-dmg-pkg";
+    propagatedBuildInputs = [ _7zz libarchive ];
+  } ./unpack-dmg-pkg.sh;
+in
+stdenvNoCC.mkDerivation (args // {
+  inherit pname appName src buildInputs propagatedBuildInputs postInstall;
+
+  dontMakeSourcesWritable = args.dontMakeSourcesWritable or true;
+  dontPatch = args.dontPatch or true;
+  dontConfigure = args.dontConfigure or true;
+  dontBuild = args.dontBuild or true;
+  dontStrip = args.dontStrip or true;
+  dontFixup = args.dontFixup or true;
+  dontCheck = args.dontCheck or true;
+  doInstallCheck = args.doInstallCheck or false;
+
+  sourceRoot = "${pname}/${sourceRoot}";
+
+  nativeBuildInputs = [ unpackDmgPkg ] ++ nativeBuildInputs;
+
+  installPhase = (args.installPhase or ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -R "${appName}" $out/Applications
+
+    runHook postInstall
+  '');
+
+  installCheckPhase = args.installCheckPhase or null;
+
+  meta = {
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = lib.platforms.darwin;
+  } // ( args.meta or {} );
+})
diff --git a/pkgs/os-specific/darwin/install-binary-package/unpack-dmg-pkg.sh b/pkgs/os-specific/darwin/install-binary-package/unpack-dmg-pkg.sh
new file mode 100644
index 000000000000..4479fd6d1a2b
--- /dev/null
+++ b/pkgs/os-specific/darwin/install-binary-package/unpack-dmg-pkg.sh
@@ -0,0 +1,29 @@
+# shellcheck shell=bash
+unpackCmdHooks+=(unpackDmgPkg)
+unpackDmgPkg() {
+    case "$curSrc" in
+        *.dmg) unpackDmg "$curSrc";;
+        *.pkg) unpackPkg "$curSrc";;
+        *) return 1
+    esac
+}
+
+unpackDmg() {
+    _unpack "$1" "${2:-$pname}"
+}
+
+unpackPkg() {
+    _unpack "$1" "${2:-$pname}"
+    pushd "${2:-$pname}"
+    # Extract files from Payload or Payload~ file contained in given pkg if any
+    find . -name 'Payload*' -maxdepth 1 -print0 | xargs -0 -t -I % bsdtar -xf %
+    popd
+}
+
+_unpack() {
+    # Exclude */Applications files from extraction as they may
+    # contain a dangerous link path, causing 7zz to error.
+    # Exclude *com.apple.provenance xattr files from extraction as they
+    # break the an application's signature and notarization.
+    7zz x -bd -o"$2" -xr'!*/Applications' -xr'!*com.apple.provenance' "$1"
+}
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 78ad4434f1c3..f76dead02397 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -142,6 +142,8 @@ impure-cmds // appleSourcePackages // chooseLibs // {
     propagatedBuildInputs = [ pkgs.darwin.print-reexports ];
   } ../os-specific/darwin/print-reexports/setup-hook.sh;
 
+  installBinaryPackage = callPackage ../os-specific/darwin/install-binary-package { };
+
   sigtool = callPackage ../os-specific/darwin/sigtool { };
 
   signingUtils = callPackage ../os-specific/darwin/signing-utils { };
