From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] darwin.installBinaryPackage: init
Date: Tue, 05 Mar 2024 13:05:08 +0000
Message-ID: <293498.patch.99ab0d38d8e6@nixpkgs.nixlore.dev>
In-Reply-To: <293498@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498/commits/99ab0d38d8e6d2b19bb9b7295bda492632b0a1da
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/install-binary-package/default.nix | 61 +++++++++++++++++++
 .../install-binary-package/unpack-dmg-pkg.sh  | 31 ++++++++++
 pkgs/top-level/darwin-packages.nix            |  2 +
 3 files changed, 94 insertions(+)
 create mode 100644 pkgs/os-specific/darwin/install-binary-package/default.nix
 create mode 100644 pkgs/os-specific/darwin/install-binary-package/unpack-dmg-pkg.sh

diff --git a/pkgs/os-specific/darwin/install-binary-package/default.nix b/pkgs/os-specific/darwin/install-binary-package/default.nix
new file mode 100644
index 000000000000..688f2f80ad5e
--- /dev/null
+++ b/pkgs/os-specific/darwin/install-binary-package/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenvNoCC,
+  makeSetupHook,
+  _7zz,
+  libarchive,
+}:
+
+{
+  appName ? ".",
+  nativeBuildInputs ? [ ],
+  sourceRoot ? ".",
+  ...
+}@args:
+
+let
+  unpackDmgPkg = makeSetupHook {
+    name = "unpack-dmg-pkg";
+    propagatedBuildInputs = [
+      _7zz
+      libarchive
+    ];
+  } ./unpack-dmg-pkg.sh;
+  hasPhase = args: phase: if args ? "${phase}" then false else true;
+in
+stdenvNoCC.mkDerivation (
+  args
+  // {
+    dontMakeSourcesWritable = args.dontMakeSourcesWritable or true;
+    dontPatch = args.dontPatch or hasPhase args "patchPhase";
+    dontConfigure = args.dontConfigure or hasPhase args "configurePhase";
+    dontBuild = args.dontBuild or hasPhase args "buildPhase";
+    dontStrip = args.dontStrip or hasPhase args "stringPhase";
+    dontFixup = args.dontFixup or hasPhase args "fixupPhase";
+    dontCheck = args.dontCheck or hasPhase args "checkPhase";
+    doInstallCheck = args.doInstallCheck or false;
+
+    sourceRoot = if sourceRoot == "" then "" else "${args.pname}/${sourceRoot}";
+
+    nativeBuildInputs = [ unpackDmgPkg ] ++ nativeBuildInputs;
+
+    installPhase =
+      args.installPhase or ''
+        runHook preInstall
+
+        mkdir -p $out/Applications
+        cp -R "${appName}" $out/Applications \
+          || (echo "ERROR: Missing ${appName} directory:"; find . -depth 2 | head -100)
+
+        runHook postInstall
+      '';
+
+    installCheckPhase = args.installCheckPhase or null;
+
+    meta = {
+      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+      platforms = lib.platforms.darwin;
+    }
+    // (args.meta or { });
+  }
+)
diff --git a/pkgs/os-specific/darwin/install-binary-package/unpack-dmg-pkg.sh b/pkgs/os-specific/darwin/install-binary-package/unpack-dmg-pkg.sh
new file mode 100644
index 000000000000..9ed3cc6ba483
--- /dev/null
+++ b/pkgs/os-specific/darwin/install-binary-package/unpack-dmg-pkg.sh
@@ -0,0 +1,31 @@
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
+    # Extract files from Payload or Payload~ file contained in given pkg if any.
+    # Depending on how apps are packaged maxdepth might need to be adjusted
+    # or made adjustable
+    _unpack "$1" "${2:-$pname}"
+    ( cd "${2:-$pname}"; \
+      find . -name 'Payload*' -maxdepth 2 -print0 | xargs -0 -t -I % bsdtar -xf % \
+    )
+}
+
+_unpack() {
+    # Exclude */Applications files from extraction as they may
+    # contain a dangerous link path, causing 7zz to error.
+    # Exclude *com.apple.provenance xattr files from extraction as they
+    # break an application's signature and notarization.
+    7zz x -bd -o"$2" -xr'!*/Applications' -xr'!*com.apple.provenance' "$1"
+}
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 0bf52553d029..76870843c9fa 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -99,6 +99,8 @@ makeScopeWithSplicing' {
 
         DarwinTools = callPackage ../os-specific/darwin/DarwinTools { };
 
+        installBinaryPackage = callPackage ../os-specific/darwin/install-binary-package { };
+
         libunwind = callPackage ../os-specific/darwin/libunwind { };
 
         sigtool = callPackage ../os-specific/darwin/sigtool { };
