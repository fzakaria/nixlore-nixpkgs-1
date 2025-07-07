From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: builtins.fromJSON (builtins.readFile X) -> lib.importJSON
Date: Mon, 07 Jul 2025 17:42:07 +0000
Message-ID: <423270.patch.c79c94eca575@nixpkgs.nixlore.dev>
In-Reply-To: <423270@nixpkgs.nixlore.dev>
References: <423270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423270/commits/c79c94eca57502d952db23163730d13a9e043a31
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/eval/compare/default.nix                        |  2 +-
 ci/eval/compare/maintainers.nix                    |  2 +-
 ci/eval/default.nix                                |  2 +-
 .../emacs/elisp-packages/melpa-packages.nix        |  8 +++-----
 pkgs/applications/editors/jetbrains/default.nix    | 12 +++++-------
 .../editors/jetbrains/plugins/default.nix          |  2 +-
 .../editors/jetbrains/plugins/tests.nix            |  4 ++--
 .../editors/jetbrains/source/default.nix           |  7 ++++---
 pkgs/build-support/build-nim-package.nix           |  2 +-
 pkgs/build-support/build-nim-sbom.nix              |  2 +-
 pkgs/by-name/_1/_1password-gui/package.nix         |  2 +-
 .../common/passthru-source-release-files.nix       |  5 +----
 .../common/remove-disallowed-packages.nix          |  7 +++----
 pkgs/by-name/ap/apple-sdk/package.nix              |  5 +----
 pkgs/by-name/au/audiobookshelf/package.nix         |  2 +-
 pkgs/by-name/az/azure-cli/package.nix              |  2 +-
 pkgs/by-name/ba/balls/package.nix                  |  2 +-
 pkgs/by-name/bu/buck2/package.nix                  |  2 +-
 pkgs/by-name/dr/draupnir/package.nix               |  2 +-
 pkgs/by-name/os/osquery/package.nix                |  2 +-
 pkgs/by-name/pu/purescm/package.nix                |  2 +-
 pkgs/by-name/st/standardnotes/package.nix          |  2 +-
 pkgs/by-name/st/stubby/package.nix                 |  2 +-
 pkgs/by-name/ya/yandex-music/package.nix           |  2 +-
 pkgs/development/compilers/smlnj/default.nix       |  2 +-
 pkgs/development/r-modules/default.nix             | 14 +++++---------
 pkgs/development/tools/electron/binary/default.nix |  5 +----
 .../tools/electron/chromedriver/default.nix        |  5 +----
 pkgs/development/tools/infisical/default.nix       |  2 +-
 pkgs/games/papermc/default.nix                     |  4 +---
 pkgs/misc/translatelocally-models/default.nix      |  5 +----
 .../apple-source-releases/mkAppleDerivation.nix    |  5 +----
 pkgs/os-specific/linux/kernel/mainline.nix         |  5 +----
 pkgs/servers/nextcloud/packages/default.nix        |  2 +-
 .../web-apps/wordpress/packages/default.nix        |  6 +++---
 pkgs/tools/networking/maubot/plugins/generated.nix |  2 +-
 36 files changed, 54 insertions(+), 85 deletions(-)

diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
index 46507a492a59..945bcf109bce 100644
--- a/ci/eval/compare/default.nix
+++ b/ci/eval/compare/default.nix
@@ -75,7 +75,7 @@ let
   # Attrs
   # - keys: "added", "changed" and "removed"
   # - values: lists of `packagePlatformPath`s
-  diffAttrs = builtins.fromJSON (builtins.readFile "${combinedDir}/combined-diff.json");
+  diffAttrs = lib.importJSON "${combinedDir}/combined-diff.json";
 
   rebuilds = diffAttrs.added ++ diffAttrs.changed;
   rebuildsPackagePlatformAttrs = convertToPackagePlatformAttrs rebuilds;
diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
index 43ae050acba4..effbde4b8910 100644
--- a/ci/eval/compare/maintainers.nix
+++ b/ci/eval/compare/maintainers.nix
@@ -14,7 +14,7 @@ let
     overlays = [ ];
   };
 
-  changedpaths = builtins.fromJSON (builtins.readFile changedpathsjson);
+  changedpaths = lib.importJSON changedpathsjson;
 
   anyMatchingFile =
     filename: builtins.any (changed: lib.strings.hasSuffix changed filename) changedpaths;
diff --git a/ci/eval/default.nix b/ci/eval/default.nix
index efe216c98f5c..ae35e8934286 100644
--- a/ci/eval/default.nix
+++ b/ci/eval/default.nix
@@ -39,7 +39,7 @@ let
       );
     };
 
-  supportedSystems = builtins.fromJSON (builtins.readFile ../supportedSystems.json);
+  supportedSystems = lib.importJSON ../supportedSystems.json;
 
   attrpathsSuperset =
     {
diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 7f21dac10a18..e6ab709ba4b9 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -21,14 +21,12 @@
   formats commits for you.
 */
 
-let
-  # Read ./recipes-archive-melpa.json in an outer let to make sure we only do this once.
-  defaultArchive = builtins.fromJSON (builtins.readFile ./recipes-archive-melpa.json);
-in
-
 { lib, pkgs }:
 variant: self:
 let
+  # Read ./recipes-archive-melpa.json in an outer let to make sure we only do this once.
+  defaultArchive = lib.importJSON ./recipes-archive-melpa.json;
+
   inherit (import ./lib-override-helper.nix pkgs lib)
     addPackageRequires
     addPackageRequiresIfOlder
diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 71eaaa2e9ba2..1517741be162 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -1,10 +1,3 @@
-let
-  # `ides.json` is handwritten and contains information that doesn't change across updates, like maintainers and other metadata
-  # `versions.json` contains everything generated/needed by the update script version numbers, build numbers and tarball hashes
-  ideInfo = builtins.fromJSON (builtins.readFile ./bin/ides.json);
-  versions = builtins.fromJSON (builtins.readFile ./bin/versions.json);
-in
-
 {
   lib,
   stdenv,
@@ -40,6 +33,11 @@ in
 }:
 
 let
+  # `ides.json` is handwritten and contains information that doesn't change across updates, like maintainers and other metadata
+  # `versions.json` contains everything generated/needed by the update script version numbers, build numbers and tarball hashes
+  ideInfo = lib.importJSON ./bin/ides.json;
+  versions = lib.importJSON ./bin/versions.json;
+
   inherit (stdenv.hostPlatform) system;
 
   products = versions.${system} or (throw "Unsupported system: ${system}");
diff --git a/pkgs/applications/editors/jetbrains/plugins/default.nix b/pkgs/applications/editors/jetbrains/plugins/default.nix
index 86efec069f95..a8dd0eb77e31 100644
--- a/pkgs/applications/editors/jetbrains/plugins/default.nix
+++ b/pkgs/applications/editors/jetbrains/plugins/default.nix
@@ -10,7 +10,7 @@
 }:
 
 let
-  pluginsJson = builtins.fromJSON (builtins.readFile ./plugins.json);
+  pluginsJson = lib.importJSON ./plugins.json;
   specialPluginsInfo = callPackage ./specialPlugins.nix { };
   fetchPluginSrc =
     url: hash:
diff --git a/pkgs/applications/editors/jetbrains/plugins/tests.nix b/pkgs/applications/editors/jetbrains/plugins/tests.nix
index bb182e599cac..58c78118647c 100644
--- a/pkgs/applications/editors/jetbrains/plugins/tests.nix
+++ b/pkgs/applications/editors/jetbrains/plugins/tests.nix
@@ -56,7 +56,7 @@ in
   # as compatible, but the build version is somehow not in the "builds" map (as that would indicate that something with update_plugins.py went wrong).
   all =
     let
-      plugins-json = builtins.fromJSON (builtins.readFile ./plugins.json);
+      plugins-json = lib.importJSON ./plugins.json;
       plugins-for =
         with lib.asserts;
         ide:
@@ -86,7 +86,7 @@ in
   # Test always succeeds on IDEs that the tested plugins don't support.
   stored-correctly =
     let
-      plugins-json = builtins.fromJSON (builtins.readFile ./plugins.json);
+      plugins-json = lib.importJSON ./plugins.json;
       plugin-ids = [
         # This is a "normal plugin", it's output must be linked into /${pname}/plugins.
         "8607" # nixidea
diff --git a/pkgs/applications/editors/jetbrains/source/default.nix b/pkgs/applications/editors/jetbrains/source/default.nix
index a3efd444038d..f06a7f76cdab 100644
--- a/pkgs/applications/editors/jetbrains/source/default.nix
+++ b/pkgs/applications/editors/jetbrains/source/default.nix
@@ -1,9 +1,10 @@
-let
-  ides = builtins.fromJSON (builtins.readFile ./ides.json);
-in
 {
   callPackage,
+  lib,
 }:
+let
+  ides = lib.importJSON ./ides.json;
+in
 builtins.mapAttrs (
   _: info: callPackage ./build.nix (info // { mvnDeps = ./. + "/${info.mvnDeps}"; })
 ) ides
diff --git a/pkgs/build-support/build-nim-package.nix b/pkgs/build-support/build-nim-package.nix
index 1e8489212cd6..be8eecad6491 100644
--- a/pkgs/build-support/build-nim-package.nix
+++ b/pkgs/build-support/build-nim-package.nix
@@ -86,7 +86,7 @@ let
       postPkg = baseAttrs // (asFunc ((asFunc buildNimPackageArgs) finalAttrs)) baseAttrs;
 
       lockAttrs = lib.attrsets.optionalAttrs (builtins.hasAttr "lockFile" postPkg) (
-        builtins.fromJSON (builtins.readFile postPkg.lockFile)
+        lib.importJSON postPkg.lockFile
       );
 
       lockDepends = lockAttrs.depends or [ ];
diff --git a/pkgs/build-support/build-nim-sbom.nix b/pkgs/build-support/build-nim-sbom.nix
index 1a13196f24a0..c54eb6ae9a26 100644
--- a/pkgs/build-support/build-nim-sbom.nix
+++ b/pkgs/build-support/build-nim-sbom.nix
@@ -199,7 +199,7 @@ let
 in
 callerArg: sbomArg:
 let
-  sbom = if builtins.isAttrs sbomArg then sbomArg else builtins.fromJSON (builtins.readFile sbomArg);
+  sbom = if builtins.isAttrs sbomArg then sbomArg else lib.importJSON sbomArg;
   overrideSbom = f: stdenv.mkDerivation (compose callerArg (sbom // (f sbom)));
 in
 (stdenv.mkDerivation (compose callerArg sbom)) // { inherit overrideSbom; }
diff --git a/pkgs/by-name/_1/_1password-gui/package.nix b/pkgs/by-name/_1/_1password-gui/package.nix
index b1f68bf68035..0f9987da533c 100644
--- a/pkgs/by-name/_1/_1password-gui/package.nix
+++ b/pkgs/by-name/_1/_1password-gui/package.nix
@@ -13,7 +13,7 @@ let
 
   hostOs = stdenv.hostPlatform.parsed.kernel.name;
   hostArch = stdenv.hostPlatform.parsed.cpu.name;
-  sources = builtins.fromJSON (builtins.readFile ./sources.json);
+  sources = lib.importJSON ./sources.json;
 
   sourcesChan = sources.${channel} or (throw "unsupported channel ${channel}");
   sourcesChanOs = sourcesChan.${hostOs} or (throw "unsupported OS ${hostOs}");
diff --git a/pkgs/by-name/ap/apple-sdk/common/passthru-source-release-files.nix b/pkgs/by-name/ap/apple-sdk/common/passthru-source-release-files.nix
index cf23ea7214bc..fdec5240a9b8 100644
--- a/pkgs/by-name/ap/apple-sdk/common/passthru-source-release-files.nix
+++ b/pkgs/by-name/ap/apple-sdk/common/passthru-source-release-files.nix
@@ -1,7 +1,3 @@
-let
-  lockfile = builtins.fromJSON (builtins.readFile ../metadata/apple-oss-lockfile.json);
-in
-
 {
   lib,
   fetchFromGitHub,
@@ -10,6 +6,7 @@ in
 }:
 
 let
+  lockfile = lib.importJSON ../metadata/apple-oss-lockfile.json;
   sdkinfo = lockfile.${sdkVersion};
 in
 self: super: {
diff --git a/pkgs/by-name/ap/apple-sdk/common/remove-disallowed-packages.nix b/pkgs/by-name/ap/apple-sdk/common/remove-disallowed-packages.nix
index e413f9289249..6777e01f23a3 100644
--- a/pkgs/by-name/ap/apple-sdk/common/remove-disallowed-packages.nix
+++ b/pkgs/by-name/ap/apple-sdk/common/remove-disallowed-packages.nix
@@ -1,13 +1,12 @@
-let
-  disallowedPackages = builtins.fromJSON (builtins.readFile ../metadata/disallowed-packages.json);
-in
-
 {
   lib,
   jq,
   stdenv,
 }:
 
+let
+  disallowedPackages = lib.importJSON ../metadata/disallowed-packages.json;
+in
 self: super: {
   # Remove headers and stubs for packages that are available in nixpkgs.
   buildPhase =
diff --git a/pkgs/by-name/ap/apple-sdk/package.nix b/pkgs/by-name/ap/apple-sdk/package.nix
index 04b32f07a642..55ece76eee6b 100644
--- a/pkgs/by-name/ap/apple-sdk/package.nix
+++ b/pkgs/by-name/ap/apple-sdk/package.nix
@@ -1,7 +1,3 @@
-let
-  sdkVersions = builtins.fromJSON (builtins.readFile ./metadata/versions.json);
-in
-
 {
   lib,
   stdenv,
@@ -22,6 +18,7 @@ in
 }:
 
 let
+  sdkVersions = lib.importJSON ./metadata/versions.json;
   sdkInfo =
     sdkVersions.${darwinSdkMajorVersion}
       or (lib.throw "Unsupported SDK major version: ${darwinSdkMajorVersion}");
diff --git a/pkgs/by-name/au/audiobookshelf/package.nix b/pkgs/by-name/au/audiobookshelf/package.nix
index 23e328d7a4af..aa708bb2e188 100644
--- a/pkgs/by-name/au/audiobookshelf/package.nix
+++ b/pkgs/by-name/au/audiobookshelf/package.nix
@@ -14,7 +14,7 @@
 }:
 
 let
-  source = builtins.fromJSON (builtins.readFile ./source.json);
+  source = lib.importJSON ./source.json;
   pname = "audiobookshelf";
 
   src = fetchFromGitHub {
diff --git a/pkgs/by-name/az/azure-cli/package.nix b/pkgs/by-name/az/azure-cli/package.nix
index d028066046cb..373b36878b11 100644
--- a/pkgs/by-name/az/azure-cli/package.nix
+++ b/pkgs/by-name/az/azure-cli/package.nix
@@ -111,7 +111,7 @@ let
 
   extensions-generated = lib.mapAttrs (
     name: ext: mkAzExtension (ext // { passthru.updateScript = [ ]; })
-  ) (builtins.fromJSON (builtins.readFile ./extensions-generated.json));
+  ) (lib.importJSON ./extensions-generated.json);
   extensions-manual = callPackages ./extensions-manual.nix {
     inherit mkAzExtension;
     python3Packages = python3.pkgs;
diff --git a/pkgs/by-name/ba/balls/package.nix b/pkgs/by-name/ba/balls/package.nix
index 60474f602224..5c591de2b5b4 100644
--- a/pkgs/by-name/ba/balls/package.nix
+++ b/pkgs/by-name/ba/balls/package.nix
@@ -35,7 +35,7 @@ buildNimPackage (finalAttrs: {
 
   postFixup =
     let
-      lockAttrs = builtins.fromJSON (builtins.readFile finalAttrs.lockFile);
+      lockAttrs = lib.importJSON finalAttrs.lockFile;
       pathFlagOfFod = { path, srcDir, ... }: ''"--path:${path}/${srcDir}"'';
       pathFlags = map pathFlagOfFod lockAttrs.depends;
     in
diff --git a/pkgs/by-name/bu/buck2/package.nix b/pkgs/by-name/bu/buck2/package.nix
index d4890b3460e4..a4a2ae6a3be9 100644
--- a/pkgs/by-name/bu/buck2/package.nix
+++ b/pkgs/by-name/bu/buck2/package.nix
@@ -41,7 +41,7 @@ let
   # build hashes, which correspond to the hashes of the precompiled binaries
   # procued by GitHub Actions. this also includes the hash for a download of a
   # compatible buck2-prelude
-  buildHashes = builtins.fromJSON (builtins.readFile ./hashes.json);
+  buildHashes = lib.importJSON ./hashes.json;
 
   # our version of buck2; this should be a git tag
   version = "2025-05-06";
diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
index 687399b3ee3c..6f72badc9b2c 100644
--- a/pkgs/by-name/dr/draupnir/package.nix
+++ b/pkgs/by-name/dr/draupnir/package.nix
@@ -17,7 +17,7 @@
 
 # docs: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md#yarn2nix-javascript-yarn2nix
 let
-  hashesFile = builtins.fromJSON (builtins.readFile ./hashes.json);
+  hashesFile = lib.importJSON ./hashes.json;
   nodeSources = srcOnly nodejs;
 in
 mkYarnPackage rec {
diff --git a/pkgs/by-name/os/osquery/package.nix b/pkgs/by-name/os/osquery/package.nix
index bdc8070d0c3f..e084205754c9 100644
--- a/pkgs/by-name/os/osquery/package.nix
+++ b/pkgs/by-name/os/osquery/package.nix
@@ -20,7 +20,7 @@
 
 let
 
-  info = builtins.fromJSON (builtins.readFile ./info.json);
+  info = lib.importJSON ./info.json;
 
   opensslSrc = fetchurl info.openssl;
 
diff --git a/pkgs/by-name/pu/purescm/package.nix b/pkgs/by-name/pu/purescm/package.nix
index 9dd16d489a0c..82a63a23d253 100644
--- a/pkgs/by-name/pu/purescm/package.nix
+++ b/pkgs/by-name/pu/purescm/package.nix
@@ -8,7 +8,7 @@
 let
   inherit (lib) fileset;
 
-  packageLock = builtins.fromJSON (builtins.readFile ./manifests/package-lock.json);
+  packageLock = lib.importJSON ./manifests/package-lock.json;
 
   pname = "purescm";
   version = packageLock.packages."node_modules/${pname}".version;
diff --git a/pkgs/by-name/st/standardnotes/package.nix b/pkgs/by-name/st/standardnotes/package.nix
index defcd6b87446..e036f6424484 100644
--- a/pkgs/by-name/st/standardnotes/package.nix
+++ b/pkgs/by-name/st/standardnotes/package.nix
@@ -15,7 +15,7 @@
 
 let
 
-  srcjson = builtins.fromJSON (builtins.readFile ./src.json);
+  srcjson = lib.importJSON ./src.json;
 
   throwSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
 
diff --git a/pkgs/by-name/st/stubby/package.nix b/pkgs/by-name/st/stubby/package.nix
index 585edede4df9..5d2eee492f03 100644
--- a/pkgs/by-name/st/stubby/package.nix
+++ b/pkgs/by-name/st/stubby/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
       > $stubbyExampleJson
   '';
 
-  passthru.settingsExample = builtins.fromJSON (builtins.readFile stubby.stubbyExampleJson);
+  passthru.settingsExample = lib.importJSON stubby.stubbyExampleJson;
 
   meta = getdns.meta // {
     description = "Local DNS Privacy stub resolver (using DNS-over-TLS)";
diff --git a/pkgs/by-name/ya/yandex-music/package.nix b/pkgs/by-name/ya/yandex-music/package.nix
index 1d2410fb8455..8ee6713159cd 100644
--- a/pkgs/by-name/ya/yandex-music/package.nix
+++ b/pkgs/by-name/ya/yandex-music/package.nix
@@ -50,7 +50,7 @@ stdenvNoCC.mkDerivation rec {
 
   ymExe =
     let
-      ym_info = builtins.fromJSON (builtins.readFile ./ym_info.json);
+      ym_info = lib.importJSON ./ym_info.json;
     in
     fetchurl {
       url = ym_info.exe_link;
diff --git a/pkgs/development/compilers/smlnj/default.nix b/pkgs/development/compilers/smlnj/default.nix
index 0565e578a7bb..14b7fc19655e 100644
--- a/pkgs/development/compilers/smlnj/default.nix
+++ b/pkgs/development/compilers/smlnj/default.nix
@@ -9,7 +9,7 @@ let
 
   arch = if stdenv.hostPlatform.is64bit then "64" else "32";
 
-  hashes = builtins.fromJSON (builtins.readFile ./hashes.json);
+  hashes = lib.importJSON ./hashes.json;
 
   fetchSource =
     name:
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 82f2b1dc19cf..e8714c72e7b5 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1,14 +1,5 @@
 # This file defines the composition for R packages.
 
-let
-  importJSON = f: builtins.fromJSON (builtins.readFile f);
-
-  biocPackagesGenerated = importJSON ./bioc-packages.json;
-  biocAnnotationPackagesGenerated = importJSON ./bioc-annotation-packages.json;
-  biocExperimentPackagesGenerated = importJSON ./bioc-experiment-packages.json;
-  cranPackagesGenerated = importJSON ./cran-packages.json;
-in
-
 {
   R,
   pkgs,
@@ -16,6 +7,11 @@ in
 }:
 
 let
+  biocPackagesGenerated = lib.importJSON ./bioc-packages.json;
+  biocAnnotationPackagesGenerated = lib.importJSON ./bioc-annotation-packages.json;
+  biocExperimentPackagesGenerated = lib.importJSON ./bioc-experiment-packages.json;
+  cranPackagesGenerated = lib.importJSON ./cran-packages.json;
+
   inherit (pkgs)
     cacert
     fetchurl
diff --git a/pkgs/development/tools/electron/binary/default.nix b/pkgs/development/tools/electron/binary/default.nix
index 1e3233717bfd..216dc41cd747 100644
--- a/pkgs/development/tools/electron/binary/default.nix
+++ b/pkgs/development/tools/electron/binary/default.nix
@@ -1,10 +1,7 @@
-let
-  infoJson = builtins.fromJSON (builtins.readFile ./info.json);
-in
-
 { lib, callPackage }:
 
 let
+  infoJson = lib.importJSON ./info.json;
   mkElectron = callPackage ./generic.nix { };
 in
 lib.mapAttrs' (
diff --git a/pkgs/development/tools/electron/chromedriver/default.nix b/pkgs/development/tools/electron/chromedriver/default.nix
index 0185737df74c..123d8484364e 100644
--- a/pkgs/development/tools/electron/chromedriver/default.nix
+++ b/pkgs/development/tools/electron/chromedriver/default.nix
@@ -1,10 +1,7 @@
-let
-  infoJson = builtins.fromJSON (builtins.readFile ./info.json);
-in
-
 { lib, callPackage }:
 
 let
+  infoJson = lib.importJSON ./info.json;
   mkElectronChromedriver = callPackage ./generic.nix { };
 in
 lib.mapAttrs' (
diff --git a/pkgs/development/tools/infisical/default.nix b/pkgs/development/tools/infisical/default.nix
index 917ac90cc8fa..2d49e94761e7 100644
--- a/pkgs/development/tools/infisical/default.nix
+++ b/pkgs/development/tools/infisical/default.nix
@@ -18,7 +18,7 @@
 
 let
   # build hashes, which correspond to the hashes of the precompiled binaries procured by GitHub Actions.
-  buildHashes = builtins.fromJSON (builtins.readFile ./hashes.json);
+  buildHashes = lib.importJSON ./hashes.json;
 
   # the version of infisical
   version = "0.41.85";
diff --git a/pkgs/games/papermc/default.nix b/pkgs/games/papermc/default.nix
index 0fd50af5b1c2..9fb410b7c33c 100644
--- a/pkgs/games/papermc/default.nix
+++ b/pkgs/games/papermc/default.nix
@@ -1,8 +1,6 @@
-let
-  versions = builtins.fromJSON (builtins.readFile ./versions.json);
-in
 { callPackage, lib, ... }:
 let
+  versions = lib.importJSON ./versions.json;
   latestVersion = lib.last (builtins.sort lib.versionOlder (builtins.attrNames versions));
   escapeVersion = builtins.replaceStrings [ "." ] [ "_" ];
   packages = lib.mapAttrs' (version: value: {
diff --git a/pkgs/misc/translatelocally-models/default.nix b/pkgs/misc/translatelocally-models/default.nix
index f5b7ee3403d5..33678082c15d 100644
--- a/pkgs/misc/translatelocally-models/default.nix
+++ b/pkgs/misc/translatelocally-models/default.nix
@@ -1,7 +1,3 @@
-let
-  modelSpecs = (builtins.fromJSON (builtins.readFile ./models.json));
-in
-
 {
   lib,
   stdenvNoCC,
@@ -9,6 +5,7 @@ in
 }:
 
 let
+  modelSpecs = lib.importJSON ./models.json;
   withCodeAsKey = f: { code, ... }@attrs: lib.nameValuePair code (f attrs);
   mkModelPackage =
     {
diff --git a/pkgs/os-specific/darwin/apple-source-releases/mkAppleDerivation.nix b/pkgs/os-specific/darwin/apple-source-releases/mkAppleDerivation.nix
index d53da980b648..2383b7197a63 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/mkAppleDerivation.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/mkAppleDerivation.nix
@@ -1,7 +1,3 @@
-let
-  versions = builtins.fromJSON (builtins.readFile ./versions.json);
-in
-
 {
   lib,
   bootstrapStdenv,
@@ -15,6 +11,7 @@ in
 
 let
   hasBasenamePrefix = prefix: file: lib.hasPrefix prefix (baseNameOf file);
+  versions = lib.importJSON ./versions.json;
 in
 lib.makeOverridable (
   attrs:
diff --git a/pkgs/os-specific/linux/kernel/mainline.nix b/pkgs/os-specific/linux/kernel/mainline.nix
index 41c5a0218fac..efb1f19708c8 100644
--- a/pkgs/os-specific/linux/kernel/mainline.nix
+++ b/pkgs/os-specific/linux/kernel/mainline.nix
@@ -1,7 +1,3 @@
-let
-  allKernels = builtins.fromJSON (builtins.readFile ./kernels-org.json);
-in
-
 {
   branch,
   lib,
@@ -12,6 +8,7 @@ in
 }@args:
 
 let
+  allKernels = lib.importJSON ./kernels-org.json;
   thisKernel = allKernels.${branch};
   inherit (thisKernel) version;
 
diff --git a/pkgs/servers/nextcloud/packages/default.nix b/pkgs/servers/nextcloud/packages/default.nix
index 9e85f589370d..ef259c868e6a 100644
--- a/pkgs/servers/nextcloud/packages/default.nix
+++ b/pkgs/servers/nextcloud/packages/default.nix
@@ -19,7 +19,7 @@ let
       generatedJson = {
         inherit apps;
       };
-      appBaseDefs = builtins.fromJSON (builtins.readFile ./nextcloud-apps.json);
+      appBaseDefs = lib.importJSON ./nextcloud-apps.json;
 
     in
     {
diff --git a/pkgs/servers/web-apps/wordpress/packages/default.nix b/pkgs/servers/web-apps/wordpress/packages/default.nix
index a0b64dd245d7..3062e3bbbac3 100644
--- a/pkgs/servers/web-apps/wordpress/packages/default.nix
+++ b/pkgs/servers/web-apps/wordpress/packages/default.nix
@@ -19,9 +19,9 @@ let
         inherit plugins themes languages;
       };
       sourceJson = {
-        plugins = builtins.fromJSON (builtins.readFile ./wordpress-plugins.json);
-        themes = builtins.fromJSON (builtins.readFile ./wordpress-themes.json);
-        languages = builtins.fromJSON (builtins.readFile ./wordpress-languages.json);
+        plugins = lib.importJSON ./wordpress-plugins.json;
+        themes = lib.importJSON ./wordpress-themes.json;
+        languages = lib.importJSON ./wordpress-languages.json;
       };
 
     in
diff --git a/pkgs/tools/networking/maubot/plugins/generated.nix b/pkgs/tools/networking/maubot/plugins/generated.nix
index 5008acdcc4b3..765b9e486a61 100644
--- a/pkgs/tools/networking/maubot/plugins/generated.nix
+++ b/pkgs/tools/networking/maubot/plugins/generated.nix
@@ -10,7 +10,7 @@
 }:
 
 let
-  json = builtins.fromJSON (builtins.readFile ./generated.json);
+  json = lib.importJSON ./generated.json;
 in
 
 lib.flip builtins.mapAttrs json (
