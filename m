From: "Michael Vogel" <michael.vogel@cts.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/20] Init chromium-bin aarch64-darwin + extractDarwinApp
Date: Fri, 05 Jul 2024 01:09:32 +0000
Message-ID: <324701.patch.b33f2c659a2e@nixpkgs.nixlore.dev>
In-Reply-To: <324701@nixpkgs.nixlore.dev>
References: <324701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324701/commits/b33f2c659a2edc3863f74a3db3c3c47d121e0c36
X-GitHub-Login: lrworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not clean, but it works.
What's missing is an update script and how to get the actual version without downloading the entire archive first.

extractDarwinApp is a helper for making derivations from
.app and .dmg bundles.
---
 .../browsers/chromium-bin/darwin.nix          | 41 +++++++++
 .../browsers/chromium-bin/default.nix         |  8 ++
 .../extract-darwin-app/default.nix            | 85 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 +
 4 files changed, 137 insertions(+)
 create mode 100644 pkgs/applications/networking/browsers/chromium-bin/darwin.nix
 create mode 100644 pkgs/applications/networking/browsers/chromium-bin/default.nix
 create mode 100644 pkgs/build-support/extract-darwin-app/default.nix

diff --git a/pkgs/applications/networking/browsers/chromium-bin/darwin.nix b/pkgs/applications/networking/browsers/chromium-bin/darwin.nix
new file mode 100644
index 000000000000..113f3f3ff245
--- /dev/null
+++ b/pkgs/applications/networking/browsers/chromium-bin/darwin.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  extractDarwinApp,
+  fetchzip,
+  stdenv,
+}:
+let
+  specs = {
+    aarch64-darwin = {
+      arch = "Mac_Arm";
+      sha256 = "sha256-8FeYbXzMDoTVxeAaKe3F4SYRKDz2pirRj3BAF7gtCR8=";
+      version = "1169958";
+    };
+    x86_64-darwin = {
+      arch = "Mac";
+      sha256 = "sha256-Dje78MSnczxHIzJG7xXkTUqF/nsdSOAvpKhGU/rxoTg=";
+      version = "1171203";
+    };
+  };
+  spec = specs.${stdenv.hostPlatform.system} or (throw "Unknown platform");
+in
+extractDarwinApp rec {
+  appName = "Chromium";
+  binaryName = appName;
+  pname = "chromium-bin";
+  version = spec.version;
+  src = fetchzip {
+    url = "https://commondatastorage.googleapis.com/chromium-browser-snapshots/${spec.arch}/${spec.version}/chrome-mac.zip";
+    sha256 = spec.sha256;
+  };
+
+  wrapBinary = true;
+  packageMeta = {
+      description = "An open source web browser from Google";
+      platforms = builtins.attrNames specs;
+      license = lib.licenses.bsd3;
+      maintainers = with lib.maintainers; [
+        michaelCTS
+      ];
+  };
+}
diff --git a/pkgs/applications/networking/browsers/chromium-bin/default.nix b/pkgs/applications/networking/browsers/chromium-bin/default.nix
new file mode 100644
index 000000000000..af55fa02528c
--- /dev/null
+++ b/pkgs/applications/networking/browsers/chromium-bin/default.nix
@@ -0,0 +1,8 @@
+{
+  callPackage,
+  stdenv,
+}:
+if stdenv.isDarwin
+then callPackage ./darwin.nix {}
+else throw "chromium-bin has not been packaged for linux. use chromium instead"
+
diff --git a/pkgs/build-support/extract-darwin-app/default.nix b/pkgs/build-support/extract-darwin-app/default.nix
new file mode 100644
index 000000000000..53ac20a6b6a3
--- /dev/null
+++ b/pkgs/build-support/extract-darwin-app/default.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  stdenv,
+  makeWrapper,
+  undmg,
+}:
+
+/** A function to make a derivation from a darwin binary
+  *
+  * It makes the assumption that the binary comes in a ".app" or ".dmg".
+  *
+  * Information about the bundles can be found:
+  * - https://en.wikipedia.org/wiki/Bundle_(macOS)
+  * - https://developer.apple.com/library/archive/documentation/CoreFoundation/Conceptual/CFBundles/BundleTypes/BundleTypes.html#//apple_ref/doc/uid/10000123i-CH101-SW19
+  * - https://en.wikipedia.org/wiki/Apple_Disk_Image
+  */
+{
+  /** ${appName}.app */
+  appName,
+  /** Name of the file found in ${appName}.app/Contents/MacOS/${binaryName}
+    * to be executed
+    * TODO: detect this automatically from the .plist file?
+    */
+  binaryName,
+  pname,
+  version,
+  /** a nix path or derivation to be used as mkDerivation.src */
+  src,
+  /** is src a .dmg .
+    * These contain multiple folders after extraction
+    * which requires special treatment in the unpackPhase
+    * TODO: Detect this automatically someday
+    */
+  isDmg ? false,
+  /** Whether to use makeWrapper for the binary.
+    * For some packages symbolic links just don't work
+    */
+  wrapBinary ? false,
+  /** The meta attribute passed to mkDerivation */
+  packageMeta ? {},
+  /** Can use a custom function e.g stdenvNoCC.mkDerivation */
+  derivationFunction ? stdenv.mkDerivation,
+}:
+derivationFunction (
+    # .dmg extracts have multiple folders
+    # the unpack phase requires only one folder
+    (lib.attrsets.optionalAttrs isDmg {
+      sourceRoot = "${appName}.app";
+    }) // {
+    inherit pname version src;
+    nativeBuildInputs = (lib.optional wrapBinary makeWrapper) ++ (lib.optional isDmg undmg) ;
+
+    installPhase = ''
+    appDir="$out/Applications/${appName}.app"
+    binDir="$appDir"/Contents/MacOS
+
+    mkdir -p $out/bin
+    if [[ "${toString isDmg}" = "1" ]] ; then
+      # .dmg uses sourceRoot, which means PWD is already in the sourceRoot
+      mkdir -p $appDir
+      cp -r Contents $appDir
+    else
+      # expects a .app folder in the source folder
+      mkdir $out/Applications
+      cp -r ${appName}.app/ $appDir
+    fi
+
+    # Make application available in bin/
+    if [[ "${toString wrapBinary}" = "1" ]] ; then
+      makeWrapper $binDir/${binaryName} $out/bin/${pname}
+    else
+      ln -s $binDir/${binaryName} $out/bin
+    fi
+    '';
+
+    meta = {
+      platforms = lib.platforms.darwin;
+      mainProgram = binaryName;
+      name = pname;
+      hydraPlatforms = [];
+      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    } // packageMeta;
+
+   }
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eed03af992c0..403634998765 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1148,6 +1148,7 @@ with pkgs;
 
   makePkgconfigItem = callPackage ../build-support/make-pkgconfigitem { };
 
+  extractDarwinApp = callPackage ../build-support/extract-darwin-app { };
   makeDarwinBundle = callPackage ../build-support/make-darwin-bundle { };
 
   makeAutostartItem = callPackage ../build-support/make-startupitem { };
@@ -30360,6 +30361,8 @@ with pkgs;
 
   CHOWTapeModel = callPackage ../applications/audio/CHOWTapeModel { };
 
+  chromium-bin = callPackage ../applications/networking/browsers/chromium-bin {};
+
   chromium = callPackage ../applications/networking/browsers/chromium (config.chromium or {});
 
   chromiumBeta = lowPrio (chromium.override { channel = "beta"; });
