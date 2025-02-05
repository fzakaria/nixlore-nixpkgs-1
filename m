From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] androidenv: support if-supported for include* options
Date: Wed, 05 Feb 2025 08:21:49 +0000
Message-ID: <379534.patch.4ae1ffa3ed1e@nixpkgs.nixlore.dev>
In-Reply-To: <379534@nixpkgs.nixlore.dev>
References: <379534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379534/commits/4ae1ffa3ed1e4d3f4f749caa9e87dd1948d54945
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This lets us stop hardcoding platforms and start filtering for which
archives have sources, which is the most accurate way to do it.

Tested on x86_64-linux, aarch64-linux, and aarch64-darwin.
---
 .../mobile/androidenv/build-tools.nix         |   4 +-
 pkgs/development/mobile/androidenv/cmake.nix  |   4 +-
 .../mobile/androidenv/cmdline-tools.nix       |   3 +-
 .../androidenv/compose-android-packages.nix   | 105 +++++++++++-------
 .../development/mobile/androidenv/default.nix |  12 +-
 .../androidenv/deploy-androidpackages.nix     |  20 +++-
 .../mobile/androidenv/emulator.nix            |   4 +-
 .../examples/shell-with-emulator.nix          |  14 ++-
 .../mobile/androidenv/examples/shell.nix      |  10 +-
 pkgs/development/mobile/androidenv/extras.nix |   3 +-
 .../mobile/androidenv/ndk-bundle/default.nix  |   4 +-
 .../development/mobile/androidenv/patcher.nix |   3 +-
 .../mobile/androidenv/platform-tools.nix      |   4 +-
 pkgs/development/mobile/androidenv/tools.nix  |   4 +-
 14 files changed, 117 insertions(+), 77 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/build-tools.nix b/pkgs/development/mobile/androidenv/build-tools.nix
index 7abc4f559baa..f286fb3e85c4 100644
--- a/pkgs/development/mobile/androidenv/build-tools.nix
+++ b/pkgs/development/mobile/androidenv/build-tools.nix
@@ -1,7 +1,7 @@
-{deployAndroidPackage, lib, stdenv, package, os, autoPatchelfHook, makeWrapper, pkgs, pkgsi686Linux, postInstall, meta}:
+{deployAndroidPackage, lib, stdenv, package, os, arch, autoPatchelfHook, makeWrapper, pkgs, pkgsi686Linux, postInstall, meta}:
 
 deployAndroidPackage {
-  inherit package;
+  inherit package os arch;
   nativeBuildInputs = [ makeWrapper ]
     ++ lib.optionals (os == "linux") [ autoPatchelfHook ];
   buildInputs = lib.optionals (os == "linux") [ pkgs.glibc pkgs.zlib pkgs.ncurses5 pkgs.libcxx ]
diff --git a/pkgs/development/mobile/androidenv/cmake.nix b/pkgs/development/mobile/androidenv/cmake.nix
index 21d760553884..4123fa74a33b 100644
--- a/pkgs/development/mobile/androidenv/cmake.nix
+++ b/pkgs/development/mobile/androidenv/cmake.nix
@@ -1,7 +1,7 @@
-{deployAndroidPackage, lib, package, os, autoPatchelfHook, pkgs, stdenv, meta}:
+{deployAndroidPackage, lib, package, os, arch, autoPatchelfHook, pkgs, stdenv, meta}:
 
 deployAndroidPackage {
-  inherit package;
+  inherit package os arch;
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
   buildInputs = lib.optionals (os == "linux") [ pkgs.stdenv.cc.libc pkgs.stdenv.cc.cc pkgs.ncurses5 ];
   patchInstructions = lib.optionalString (os == "linux") ''
diff --git a/pkgs/development/mobile/androidenv/cmdline-tools.nix b/pkgs/development/mobile/androidenv/cmdline-tools.nix
index 0df4164d19bc..adb1dcba94bd 100644
--- a/pkgs/development/mobile/androidenv/cmdline-tools.nix
+++ b/pkgs/development/mobile/androidenv/cmdline-tools.nix
@@ -5,6 +5,7 @@
   autoPatchelfHook,
   makeWrapper,
   os,
+  arch,
   pkgs,
   stdenv,
   postInstall,
@@ -13,7 +14,7 @@
 
 deployAndroidPackage {
   name = "androidsdk";
-  inherit package os;
+  inherit package os arch;
   nativeBuildInputs = [
     makeWrapper
   ] ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
index 51e15eb13143..e1cb6fd5d4fb 100644
--- a/pkgs/development/mobile/androidenv/compose-android-packages.nix
+++ b/pkgs/development/mobile/androidenv/compose-android-packages.nix
@@ -50,6 +50,8 @@
 , includeSystemImages ? false
 , systemImageTypes ? [ "google_apis" "google_apis_playstore" ]
 , abiVersions ? [ "x86" "x86_64" "armeabi-v7a" "arm64-v8a" ]
+  # cmake has precompiles on x86_64 and Darwin platforms. Default to true there for compatibility.
+, includeCmake ? stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isDarwin
 , cmakeVersions ? [ repo.latest.cmake ]
 , includeNDK ? false
 , ndkVersion ? repo.latest.ndk
@@ -87,18 +89,16 @@ let
               let
                 isTargetOs = if builtins.hasAttr "os" archive then
                   archive.os == os || archive.os == "all" else true;
-                isTargetArc = if builtins.hasAttr "arch" archive then
+                isTargetArch = if builtins.hasAttr "arch" archive then
                   archive.arch == arch || archive.arch == "all" else true;
               in
-                isTargetOs && isTargetArc
+                isTargetOs && isTargetArch
             ) value;
           in
-          lib.warnIf (builtins.length validArchives == 0)
-            "No valid archives for ${lib.concatMapStringsSep "." (x: ''"${x}"'') path} for os=${os}, arch=${arch}"
-            (lib.optionals (builtins.length validArchives > 0)
-              (lib.last (map (archive:
-                (fetchurl { inherit (archive) url sha1; })
-              ) validArchives)))
+          lib.optionals (builtins.length validArchives > 0)
+            (lib.last (map (archive:
+              (fetchurl { inherit (archive) url sha1; })
+            ) validArchives))
         else value
       )
       attrSet;
@@ -139,12 +139,12 @@ let
 in
 lib.recurseIntoAttrs rec {
   deployAndroidPackages = callPackage ./deploy-androidpackages.nix {
-    inherit stdenv lib mkLicenses meta;
+    inherit stdenv lib mkLicenses meta os arch;
   };
 
   deployAndroidPackage = ({package, buildInputs ? [], patchInstructions ? "", meta ? {}, ...}@args:
     let
-      extraParams = removeAttrs args [ "package" "os" "buildInputs" "patchInstructions" ];
+      extraParams = removeAttrs args [ "package" "os" "arch" "buildInputs" "patchInstructions" ];
     in
     deployAndroidPackages ({
       inherit buildInputs;
@@ -164,12 +164,12 @@ lib.recurseIntoAttrs rec {
       '';
 
   platform-tools = callPackage ./platform-tools.nix {
-    inherit deployAndroidPackage os meta;
+    inherit deployAndroidPackage os arch meta;
     package = check-version packages "platform-tools" platformToolsVersion;
   };
 
   tools = callPackage ./tools.nix {
-    inherit deployAndroidPackage os meta;
+    inherit deployAndroidPackage os arch meta;
     package = check-version packages "tools" toolsVersion;
 
     postInstall = ''
@@ -180,7 +180,7 @@ lib.recurseIntoAttrs rec {
 
   build-tools = map (version:
     callPackage ./build-tools.nix {
-      inherit deployAndroidPackage os meta;
+      inherit deployAndroidPackage os arch meta;
       package = check-version packages "build-tools" version;
 
       postInstall = ''
@@ -189,14 +189,15 @@ lib.recurseIntoAttrs rec {
     }
   ) buildToolsVersions;
 
-  emulator = lib.optionals includeEmulator (callPackage ./emulator.nix {
-    inherit deployAndroidPackage os meta;
-    package = check-version packages "emulator" emulatorVersion;
+  emulator =
+    callPackage ./emulator.nix {
+      inherit deployAndroidPackage os arch meta;
+      package = check-version packages "emulator" emulatorVersion;
 
-    postInstall = ''
-      ${linkSystemImages { images = system-images; check = includeSystemImages; }}
-    '';
-  });
+      postInstall = ''
+        ${linkSystemImages { images = system-images; check = includeSystemImages; }}
+      '';
+    };
 
   platforms = map (version:
     deployAndroidPackage {
@@ -248,29 +249,51 @@ lib.recurseIntoAttrs rec {
 
   cmake = map (version:
     callPackage ./cmake.nix {
-      inherit deployAndroidPackage os meta;
+      inherit deployAndroidPackage os arch meta;
       package = check-version packages "cmake" version;
     }
   ) cmakeVersions;
 
+  # Returns true if we should link the specified plugins.
+  shouldLink = check: packages:
+    assert builtins.isList packages;
+    if check == true then
+      true
+    else if check == false then
+      false
+    else if check == null || check == "if-supported" then
+      let
+        hasSrc = package: package.src != null && (builtins.isList package.src -> builtins.length package.src > 0);
+      in
+      packages != [] && lib.all hasSrc packages
+    else
+      throw "Invalid argument ${toString check}; use true, false, or null/if-supported";
+
   # Creates a NDK bundle.
-  makeNdkBundle = ndkVersion:
+  makeNdkBundle = package:
     callPackage ./ndk-bundle {
-      inherit deployAndroidPackage os platform-tools meta;
-      package = packages.ndk-bundle.${ndkVersion} or packages.ndk.${ndkVersion};
+      inherit deployAndroidPackage os arch platform-tools meta package;
     };
 
   # All NDK bundles.
-  ndk-bundles = lib.optionals includeNDK (map makeNdkBundle ndkVersions);
+  ndk-bundles = lib.flatten (
+    map (version:
+      let
+        package = makeNdkBundle (packages.ndk-bundle.${ndkVersion} or packages.ndk.${ndkVersion});
+      in
+      lib.optional (shouldLink includeNDK [package]) package
+    ) ndkVersions
+  );
 
   # The "default" NDK bundle.
-  ndk-bundle = if includeNDK then lib.findFirst (x: x != null) null ndk-bundles else null;
+  ndk-bundle = if ndk-bundles == [] then null else lib.head ndk-bundles;
 
+  # Makes a Google API bundle.
   google-apis = map (version:
     deployAndroidPackage {
       package = (check-version addons "addons" version).google_apis;
     }
-  ) (builtins.filter (platformVersion: platformVersion < "26") platformVersions); # API level 26 and higher include Google APIs by default
+  ) (builtins.filter (platformVersion: lib.versionOlder platformVersion "26") platformVersions); # API level 26 and higher include Google APIs by default
 
   google-tv-addons = map (version:
     deployAndroidPackage {
@@ -279,8 +302,8 @@ lib.recurseIntoAttrs rec {
   ) platformVersions;
 
   # Function that automatically links all plugins for which multiple versions can coexist
-  linkPlugins = {name, plugins}:
-    lib.optionalString (plugins != []) ''
+  linkPlugins = {name, plugins, check ? true}:
+    lib.optionalString (shouldLink check plugins) ''
       mkdir -p ${name}
       ${lib.concatMapStrings (plugin: ''
         ln -s ${plugin}/libexec/android-sdk/${name}/* ${name}
@@ -288,8 +311,8 @@ lib.recurseIntoAttrs rec {
     '';
 
   # Function that automatically links all NDK plugins.
-  linkNdkPlugins = {name, plugins, rootName ? name}:
-    lib.optionalString (plugins != []) ''
+  linkNdkPlugins = {name, plugins, rootName ? name, check ? true}:
+    lib.optionalString (shouldLink check plugins) ''
       mkdir -p ${rootName}
       ${lib.concatMapStrings (plugin: ''
         ln -s ${plugin}/libexec/android-sdk/${name} ${rootName}/${plugin.version}
@@ -298,17 +321,17 @@ lib.recurseIntoAttrs rec {
 
   # Function that automatically links the default NDK plugin.
   linkNdkPlugin = {name, plugin, check}:
-    lib.optionalString check ''
+    lib.optionalString (shouldLink check [plugin]) ''
       ln -s ${plugin}/libexec/android-sdk/${name} ${name}
     '';
 
   # Function that automatically links a plugin for which only one version exists
   linkPlugin = {name, plugin, check ? true}:
-    lib.optionalString check ''
+    lib.optionalString (shouldLink check [plugin]) ''
       ln -s ${plugin}/libexec/android-sdk/${name} ${name}
     '';
 
-  linkSystemImages = { images, check }: lib.optionalString check ''
+  linkSystemImages = { images, check }: lib.optionalString (shouldLink check images) ''
     mkdir -p system-images
     ${lib.concatMapStrings (system-image: ''
       apiVersion=$(basename $(echo ${system-image}/libexec/android-sdk/system-images/*))
@@ -320,7 +343,7 @@ lib.recurseIntoAttrs rec {
 
   # Links all plugins related to a requested platform
   linkPlatformPlugins = {name, plugins, check}:
-    lib.optionalString check ''
+    lib.optionalString (shouldLink check plugins) ''
       mkdir -p ${name}
       ${lib.concatMapStrings (plugin: ''
         ln -s ${plugin}/libexec/android-sdk/${name}/* ${name}
@@ -344,7 +367,7 @@ lib.recurseIntoAttrs rec {
       by an environment variable for a single invocation of the nix tools.
         $ export NIXPKGS_ACCEPT_ANDROID_SDK_LICENSE=1
   '' else callPackage ./cmdline-tools.nix {
-    inherit deployAndroidPackage os meta;
+    inherit deployAndroidPackage os arch meta;
 
     package = cmdline-tools-package;
 
@@ -356,12 +379,12 @@ lib.recurseIntoAttrs rec {
       ${linkPlugin { name = "emulator"; plugin = emulator; check = includeEmulator; }}
       ${linkPlugins { name = "platforms"; plugins = platforms; }}
       ${linkPlatformPlugins { name = "sources"; plugins = sources; check = includeSources; }}
-      ${linkPlugins { name = "cmake"; plugins = cmake; }}
-      ${linkNdkPlugins { name = "ndk-bundle"; rootName = "ndk"; plugins = ndk-bundles; }}
+      ${linkPlugins { name = "cmake"; plugins = cmake; check = includeCmake; }}
+      ${linkNdkPlugins { name = "ndk-bundle"; rootName = "ndk"; plugins = ndk-bundles; check = includeNDK; }}
       ${linkNdkPlugin { name = "ndk-bundle"; plugin = ndk-bundle; check = includeNDK; }}
       ${linkSystemImages { images = system-images; check = includeSystemImages; }}
       ${linkPlatformPlugins { name = "add-ons"; plugins = google-apis; check = useGoogleAPIs; }}
-      ${linkPlatformPlugins { name = "add-ons"; plugins = google-apis; check = useGoogleTVAddOns; }}
+      ${linkPlatformPlugins { name = "add-ons"; plugins = google-tv-addons; check = useGoogleTVAddOns; }}
 
       # Link extras
       ${lib.concatMapStrings (identifier:
@@ -369,7 +392,7 @@ lib.recurseIntoAttrs rec {
           package = addons.extras.${identifier};
           path = package.path;
           extras = callPackage ./extras.nix {
-            inherit deployAndroidPackage package os meta;
+            inherit deployAndroidPackage package os arch meta;
           };
         in
         ''
@@ -385,7 +408,7 @@ lib.recurseIntoAttrs rec {
           ln -s $i $out/bin
       done
 
-      ${lib.optionalString includeEmulator ''
+      ${lib.optionalString (shouldLink includeEmulator [emulator]) ''
         for i in ${emulator}/bin/*; do
             ln -s $i $out/bin
         done
diff --git a/pkgs/development/mobile/androidenv/default.nix b/pkgs/development/mobile/androidenv/default.nix
index 3724b08d6c2b..232cc0d0e938 100644
--- a/pkgs/development/mobile/androidenv/default.nix
+++ b/pkgs/development/mobile/androidenv/default.nix
@@ -29,15 +29,9 @@ lib.recurseIntoAttrs rec {
       "34"
       "35"
     ];
-    includeEmulator =
-      with pkgs.stdenv.hostPlatform;
-      system == "x86_64-linux" || system == "x86_64-darwin" || system == "aarch64-darwin";
-    includeSystemImages =
-      with pkgs.stdenv.hostPlatform;
-      system == "x86_64-linux" || system == "x86_64-darwin" || system == "aarch64-darwin";
-    includeNDK =
-      with pkgs.stdenv.hostPlatform;
-      system == "x86_64-linux" || system == "x86_64-darwin" || system == "aarch64-darwin";
+    includeEmulator = "if-supported";
+    includeSystemImages = "if-supported";
+    includeNDK = "if-supported";
   };
 
   test-suite = pkgs.callPackage ./test-suite.nix {
diff --git a/pkgs/development/mobile/androidenv/deploy-androidpackages.nix b/pkgs/development/mobile/androidenv/deploy-androidpackages.nix
index 3cc2a4ac44db..4c2e8df611d6 100644
--- a/pkgs/development/mobile/androidenv/deploy-androidpackages.nix
+++ b/pkgs/development/mobile/androidenv/deploy-androidpackages.nix
@@ -1,4 +1,4 @@
-{stdenv, lib, unzip, mkLicenses, meta}:
+{stdenv, lib, unzip, mkLicenses, os, arch, meta}:
 {packages, nativeBuildInputs ? [], buildInputs ? [], patchesInstructions ? {}, ...}@args:
 
 let
@@ -62,11 +62,18 @@ stdenv.mkDerivation ({
   inherit buildInputs;
   pname = "android-sdk-${lib.concatMapStringsSep "-" (package: package.name) sortedPackages}";
   version = lib.concatMapStringsSep "-" (package: package.revision) sortedPackages;
-  src = map (package: package.archives) packages;
+  src = lib.flatten (map (package: package.archives) packages);
+  inherit os arch;
   nativeBuildInputs = [ unzip ] ++ nativeBuildInputs;
   preferLocalBuild = true;
 
   unpackPhase = ''
+    runHook preUnpack
+    if [ -z "$src" ]; then
+      echo "$pname did not have any sources available for os=$os, arch=$arch." >&2
+      echo "Are packages available for this architecture?" >&2
+      exit 1
+    fi
     buildDir=$PWD
     i=0
     for srcArchive in $src; do
@@ -77,9 +84,12 @@ stdenv.mkDerivation ({
       cd "$extractedZip"
       unpackFile "$srcArchive"
     done
+    runHook postUnpack
   '';
 
-  installPhase = lib.concatStrings (lib.imap0 (i: package: ''
+  installPhase = ''
+    runHook preInstall
+  '' + lib.concatStrings (lib.imap0 (i: package: ''
     cd $buildDir/extractedzip-${toString i}
 
     # Most Android Zip packages have a root folder, but some don't. We unpack
@@ -101,7 +111,9 @@ stdenv.mkDerivation ({
     ${mkXmlPackage package}
     EOF
     fi
-  '') packages);
+  '') packages) + ''
+    runHook postInstall
+  '';
 
   # Some executables that have been patched with patchelf may not work any longer after they have been stripped.
   dontStrip = true;
diff --git a/pkgs/development/mobile/androidenv/emulator.nix b/pkgs/development/mobile/androidenv/emulator.nix
index 54daf9ff283b..542435845497 100644
--- a/pkgs/development/mobile/androidenv/emulator.nix
+++ b/pkgs/development/mobile/androidenv/emulator.nix
@@ -1,7 +1,7 @@
-{ deployAndroidPackage, lib, stdenv, package, os, autoPatchelfHook, makeWrapper, pkgs, pkgsi686Linux, postInstall, meta }:
+{ deployAndroidPackage, lib, stdenv, package, os, arch, autoPatchelfHook, makeWrapper, pkgs, pkgsi686Linux, postInstall, meta }:
 
 deployAndroidPackage {
-  inherit package;
+  inherit package os arch;
   nativeBuildInputs = [ makeWrapper ]
     ++ lib.optionals (os == "linux") [ autoPatchelfHook ];
   buildInputs = lib.optionals (os == "linux") (with pkgs; [
diff --git a/pkgs/development/mobile/androidenv/examples/shell-with-emulator.nix b/pkgs/development/mobile/androidenv/examples/shell-with-emulator.nix
index 63ff6d2d09b1..1de99c6a0f9b 100644
--- a/pkgs/development/mobile/androidenv/examples/shell-with-emulator.nix
+++ b/pkgs/development/mobile/androidenv/examples/shell-with-emulator.nix
@@ -46,9 +46,11 @@ let
     inherit config pkgs licenseAccepted;
   };
 
+  emulatorSupported = pkgs.stdenv.hostPlatform.isx86_64 || pkgs.stdenv.hostPlatform.isDarwin;
+
   sdkArgs = {
     includeSystemImages = true;
-    includeEmulator = true;
+    includeEmulator = "if-supported";
 
     # Accepting more licenses declaratively:
     extraLicenses = [
@@ -122,9 +124,10 @@ pkgs.mkShell rec {
 
           packages=(
             "build-tools" "cmdline-tools" \
-            "emulator" "platform-tools" "platforms;android-35" \
+            "platform-tools" "platforms;android-35" \
             "system-images;android-35;google_apis;x86_64"
           )
+          ${pkgs.lib.optionalString emulatorSupported ''packages+=("emulator")''}
 
           for package in "''${packages[@]}"; do
             if [[ ! $installed_packages_section =~ "$package" ]]; then
@@ -183,7 +186,7 @@ pkgs.mkShell rec {
             jdk
           ];
         }
-        ''
+        (pkgs.lib.optionalString emulatorSupported ''
           export ANDROID_USER_HOME=$PWD/.android
           mkdir -p $ANDROID_USER_HOME
 
@@ -197,7 +200,8 @@ pkgs.mkShell rec {
           fi
 
           avdmanager delete avd -n testAVD || true
-          touch "$out"
-        '';
+        '' + ''
+          touch $out
+        '');
   };
 }
diff --git a/pkgs/development/mobile/androidenv/examples/shell.nix b/pkgs/development/mobile/androidenv/examples/shell.nix
index 255c9593611d..9cda34c2cb48 100644
--- a/pkgs/development/mobile/androidenv/examples/shell.nix
+++ b/pkgs/development/mobile/androidenv/examples/shell.nix
@@ -41,11 +41,14 @@ let
     inherit config pkgs licenseAccepted;
   };
 
+  # The head unit only works on these platforms
+  includeAuto = pkgs.stdenv.hostPlatform.isx86_64 || pkgs.stdenv.hostPlatform.isDarwin;
+
   androidComposition = androidEnv.composeAndroidPackages {
     includeSources = true;
     includeSystemImages = true;
-    includeEmulator = true;
-    includeNDK = true;
+    includeEmulator = "if-supported";
+    includeNDK = "if-supported";
     useGoogleAPIs = true;
 
     platformVersions = [ "23" "24" "25" "26" "27" "28" "29" "30" "31" "32" "33" "34" "35" ];
@@ -69,6 +72,7 @@ let
 
     includeExtras = [
       "extras;google;gcm"
+    ] ++ pkgs.lib.optionals includeAuto [
       "extras;google;auto"
     ];
 
@@ -159,8 +163,8 @@ pkgs.mkShell rec {
         "system-images;android-34;google_apis;x86_64" \
         "system-images;android-35;google_apis;x86_64" \
         "extras;google;gcm"
-        "extras;google;auto"
       )
+      ${pkgs.lib.optionalString includeAuto ''packages+=("extras;google;auto")''}
 
       for package in "''${packages[@]}"; do
         if [[ ! $installed_packages_section =~ "$package" ]]; then
diff --git a/pkgs/development/mobile/androidenv/extras.nix b/pkgs/development/mobile/androidenv/extras.nix
index ea8f19d90072..fd98f1f2af84 100644
--- a/pkgs/development/mobile/androidenv/extras.nix
+++ b/pkgs/development/mobile/androidenv/extras.nix
@@ -3,6 +3,7 @@
   lib,
   package,
   os,
+  arch,
   autoPatchelfHook,
   makeWrapper,
   pkgs,
@@ -10,7 +11,7 @@
 }:
 
 deployAndroidPackage {
-  inherit package os;
+  inherit package os arch;
   nativeBuildInputs = [ makeWrapper ] ++ lib.optionals (os == "linux") [ autoPatchelfHook ];
   buildInputs = lib.optionals (os == "linux") (
     with pkgs;
diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
index 9ab12f17f46d..dd5f0e0b2b47 100644
--- a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
+++ b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, pkgs, pkgsHostHost, makeWrapper, autoPatchelfHook
-, deployAndroidPackage, package, os, platform-tools, meta
+, deployAndroidPackage, package, os, arch, platform-tools, meta
 }:
 
 let
@@ -8,7 +8,7 @@ let
   ]) + ":${platform-tools}/platform-tools";
 in
 deployAndroidPackage rec {
-  inherit package;
+  inherit package os arch;
   nativeBuildInputs = [ makeWrapper ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
   autoPatchelfIgnoreMissingDeps = [ "*" ];
diff --git a/pkgs/development/mobile/androidenv/patcher.nix b/pkgs/development/mobile/androidenv/patcher.nix
index e52013f9c323..6d89de28244c 100644
--- a/pkgs/development/mobile/androidenv/patcher.nix
+++ b/pkgs/development/mobile/androidenv/patcher.nix
@@ -3,12 +3,13 @@
   lib,
   package,
   os,
+  arch,
   autoPatchelfHook,
   stdenv,
 }:
 
 deployAndroidPackage {
-  inherit package os;
+  inherit package os arch;
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
   patchInstructions = lib.optionalString (os == "linux") ''
     autoPatchelf $packageBaseDir/bin
diff --git a/pkgs/development/mobile/androidenv/platform-tools.nix b/pkgs/development/mobile/androidenv/platform-tools.nix
index 473a31620328..171f12a67c33 100644
--- a/pkgs/development/mobile/androidenv/platform-tools.nix
+++ b/pkgs/development/mobile/androidenv/platform-tools.nix
@@ -1,7 +1,7 @@
-{deployAndroidPackage, lib, package, os, autoPatchelfHook, pkgs, meta}:
+{deployAndroidPackage, lib, package, os, arch, autoPatchelfHook, pkgs, meta}:
 
 deployAndroidPackage {
-  inherit package;
+  inherit package os arch;
   nativeBuildInputs = lib.optionals (os == "linux") [ autoPatchelfHook ];
   buildInputs = lib.optionals (os == "linux") [ pkgs.glibc (lib.getLib pkgs.stdenv.cc.cc) pkgs.zlib pkgs.ncurses5 ];
 
diff --git a/pkgs/development/mobile/androidenv/tools.nix b/pkgs/development/mobile/androidenv/tools.nix
index 85fc7af2915d..443f82f6a098 100644
--- a/pkgs/development/mobile/androidenv/tools.nix
+++ b/pkgs/development/mobile/androidenv/tools.nix
@@ -1,8 +1,8 @@
-{deployAndroidPackage, lib, stdenv, package, autoPatchelfHook, makeWrapper, os, pkgs, pkgsi686Linux, postInstall, meta}:
+{deployAndroidPackage, lib, stdenv, package, os, arch, autoPatchelfHook, makeWrapper, pkgs, pkgsi686Linux, postInstall, meta}:
 
 deployAndroidPackage {
   name = "androidsdk-tools";
-  inherit package;
+  inherit package os arch;
   nativeBuildInputs = [ makeWrapper ]
     ++ lib.optionals (os == "linux") [ autoPatchelfHook ];
   buildInputs = lib.optional (os == "linux") (
