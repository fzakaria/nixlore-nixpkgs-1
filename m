From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] androidenv: add recurseIntoAttrs to packages
Date: Wed, 05 Feb 2025 08:21:50 +0000
Message-ID: <379534.patch.9c2dc9e545c6@nixpkgs.nixlore.dev>
In-Reply-To: <379534@nixpkgs.nixlore.dev>
References: <379534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379534/commits/9c2dc9e545c6dbfe6150d34b51848ec57a83d054
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../androidenv/compose-android-packages.nix   | 241 ++++++++++--------
 .../development/mobile/androidenv/default.nix |   2 +
 2 files changed, 141 insertions(+), 102 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
index e1cb6fd5d4fb..c44050ab05de 100644
--- a/pkgs/development/mobile/androidenv/compose-android-packages.nix
+++ b/pkgs/development/mobile/androidenv/compose-android-packages.nix
@@ -83,7 +83,7 @@ let
   fetchArchives = attrSet:
     lib.attrsets.mapAttrsRecursive
       (path: value:
-        if (builtins.elemAt path ((builtins.length path) - 1)) == "archives" then
+        if (builtins.elemAt path (builtins.length path - 1)) == "archives" then
           let
             validArchives = builtins.filter (archive:
               let
@@ -94,23 +94,57 @@ let
               in
                 isTargetOs && isTargetArch
             ) value;
+            packageInfo = lib.attrByPath (lib.sublist 0 (builtins.length path - 1) path) null attrSet;
           in
           lib.optionals (builtins.length validArchives > 0)
             (lib.last (map (archive:
-              (fetchurl { inherit (archive) url sha1; })
+              (fetchurl {
+                inherit (archive) url sha1;
+                passthru = {
+                  info = packageInfo;
+                };
+              })
             ) validArchives))
         else value
-      )
-      attrSet;
+      ) attrSet;
 
-  # Converts the repo attrset into fetch calls
-  packages = fetchArchives repo.packages;
-  system-images-packages = fetchArchives repo.images;
-  addons = {
+  # Converts the repo attrset into fetch calls.
+  allArchives = {
+    packages = fetchArchives repo.packages;
+    system-images = fetchArchives repo.images;
     addons = fetchArchives repo.addons;
     extras = fetchArchives repo.extras;
   };
 
+  # Lift the archives to the package level for easy search,
+  # and add recurseIntoAttrs to all of them.
+  allPackages =
+    let
+      liftedArchives = lib.attrsets.mapAttrsRecursiveCond
+        (value: !(builtins.hasAttr "archives" value))
+        (path: value:
+          if (value.archives or null) != null && (value.archives or [ ]) != [ ] then
+            lib.dontRecurseIntoAttrs value.archives
+          else
+            null
+        ) allArchives;
+
+      # Creates a version key from a name.
+      # Converts things like 'extras;google;auto' to 'extras-google-auto'
+      toVersionKey = name:
+        lib.optionalString (lib.match "^[0-9].*" name != null) "v"
+          + lib.concatStringsSep "_" (lib.splitVersion (lib.replaceStrings [ ";" ] [ "-" ] name));
+
+      recurse = lib.mapAttrs'
+        (name: value:
+          if builtins.isAttrs value && (value.recurseForDerivations or true) then
+            lib.nameValuePair (toVersionKey name) (lib.recurseIntoAttrs (recurse value))
+          else
+            lib.nameValuePair (toVersionKey name) value
+        );
+    in
+    lib.recurseIntoAttrs (recurse liftedArchives);
+
   # Converts a license name to a list of license texts.
   mkLicenses = licenseName: repo.licenses.${licenseName};
 
@@ -136,6 +170,81 @@ let
   licenseNames = lib.lists.unique ([
     "android-sdk-license"
   ] ++ extraLicenses);
+
+  # put a much nicer error message that includes the available options.
+  check-version = packages: package: version:
+    if lib.hasAttrByPath [ package version ] packages then
+      packages.${package}.${version}
+    else
+      throw ''
+        The version ${version} is missing in package ${package}.
+        The only available versions are ${builtins.concatStringsSep ", " (builtins.attrNames packages.${package})}.
+      '';
+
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
+  # Function that automatically links all plugins for which multiple versions can coexist
+  linkPlugins = {name, plugins, check ? true}:
+    lib.optionalString (shouldLink check plugins) ''
+      mkdir -p ${name}
+      ${lib.concatMapStrings (plugin: ''
+        ln -s ${plugin}/libexec/android-sdk/${name}/* ${name}
+      '') plugins}
+    '';
+
+  # Function that automatically links all NDK plugins.
+  linkNdkPlugins = {name, plugins, rootName ? name, check ? true}:
+    lib.optionalString (shouldLink check plugins) ''
+      mkdir -p ${rootName}
+      ${lib.concatMapStrings (plugin: ''
+        ln -s ${plugin}/libexec/android-sdk/${name} ${rootName}/${plugin.version}
+      '') plugins}
+    '';
+
+  # Function that automatically links the default NDK plugin.
+  linkNdkPlugin = {name, plugin, check}:
+    lib.optionalString (shouldLink check [plugin]) ''
+      ln -s ${plugin}/libexec/android-sdk/${name} ${name}
+    '';
+
+  # Function that automatically links a plugin for which only one version exists
+  linkPlugin = {name, plugin, check ? true}:
+    lib.optionalString (shouldLink check [plugin]) ''
+      ln -s ${plugin}/libexec/android-sdk/${name} ${name}
+    '';
+
+  linkSystemImages = { images, check }: lib.optionalString (shouldLink check images) ''
+    mkdir -p system-images
+    ${lib.concatMapStrings (system-image: ''
+      apiVersion=$(basename $(echo ${system-image}/libexec/android-sdk/system-images/*))
+      type=$(basename $(echo ${system-image}/libexec/android-sdk/system-images/*/*))
+      mkdir -p system-images/$apiVersion
+      ln -s ${system-image}/libexec/android-sdk/system-images/$apiVersion/$type system-images/$apiVersion/$type
+    '') images}
+  '';
+
+  # Links all plugins related to a requested platform
+  linkPlatformPlugins = {name, plugins, check}:
+    lib.optionalString (shouldLink check plugins) ''
+      mkdir -p ${name}
+      ${lib.concatMapStrings (plugin: ''
+        ln -s ${plugin}/libexec/android-sdk/${name}/* ${name}
+      '') plugins}
+    ''; # */
+
 in
 lib.recurseIntoAttrs rec {
   deployAndroidPackages = callPackage ./deploy-androidpackages.nix {
@@ -153,24 +262,16 @@ lib.recurseIntoAttrs rec {
     } // extraParams
   ));
 
-  # put a much nicer error message that includes the available options.
-  check-version = packages: package: version:
-    if lib.hasAttrByPath [ package version ] packages then
-      packages.${package}.${version}
-    else
-      throw ''
-        The version ${version} is missing in package ${package}.
-        The only available versions are ${builtins.concatStringsSep ", " (builtins.attrNames packages.${package})}.
-      '';
+  all = allPackages;
 
   platform-tools = callPackage ./platform-tools.nix {
     inherit deployAndroidPackage os arch meta;
-    package = check-version packages "platform-tools" platformToolsVersion;
+    package = check-version allArchives.packages "platform-tools" platformToolsVersion;
   };
 
   tools = callPackage ./tools.nix {
     inherit deployAndroidPackage os arch meta;
-    package = check-version packages "tools" toolsVersion;
+    package = check-version allArchives.packages "tools" toolsVersion;
 
     postInstall = ''
       ${linkPlugin { name = "platform-tools"; plugin = platform-tools; }}
@@ -181,7 +282,7 @@ lib.recurseIntoAttrs rec {
   build-tools = map (version:
     callPackage ./build-tools.nix {
       inherit deployAndroidPackage os arch meta;
-      package = check-version packages "build-tools" version;
+      package = check-version allArchives.packages "build-tools" version;
 
       postInstall = ''
         ${linkPlugin { name = "tools"; plugin = tools; check = toolsVersion != null; }}
@@ -192,7 +293,7 @@ lib.recurseIntoAttrs rec {
   emulator =
     callPackage ./emulator.nix {
       inherit deployAndroidPackage os arch meta;
-      package = check-version packages "emulator" emulatorVersion;
+      package = check-version allArchives.packages "emulator" emulatorVersion;
 
       postInstall = ''
         ${linkSystemImages { images = system-images; check = includeSystemImages; }}
@@ -201,13 +302,13 @@ lib.recurseIntoAttrs rec {
 
   platforms = map (version:
     deployAndroidPackage {
-      package = check-version packages "platforms" version;
+      package = check-version allArchives.packages "platforms" version;
     }
   ) platformVersions;
 
   sources = map (version:
     deployAndroidPackage {
-      package = check-version packages "sources" version;
+      package = check-version allArchives.packages "sources" version;
     }
   ) platformVersions;
 
@@ -223,9 +324,9 @@ lib.recurseIntoAttrs rec {
       # ```
       let
         availablePackages = map (abiVersion:
-          system-images-packages.${apiVersion}.${type}.${abiVersion}
+          allArchives.system-images.${apiVersion}.${type}.${abiVersion}
         ) (builtins.filter (abiVersion:
-          lib.hasAttrByPath [apiVersion type abiVersion] system-images-packages
+          lib.hasAttrByPath [apiVersion type abiVersion] allArchives.system-images
         ) abiVersions);
 
         instructions = builtins.listToAttrs (map (package: {
@@ -250,36 +351,21 @@ lib.recurseIntoAttrs rec {
   cmake = map (version:
     callPackage ./cmake.nix {
       inherit deployAndroidPackage os arch meta;
-      package = check-version packages "cmake" version;
+      package = check-version allArchives.packages "cmake" version;
     }
   ) cmakeVersions;
 
-  # Returns true if we should link the specified plugins.
-  shouldLink = check: packages:
-    assert builtins.isList packages;
-    if check == true then
-      true
-    else if check == false then
-      false
-    else if check == null || check == "if-supported" then
-      let
-        hasSrc = package: package.src != null && (builtins.isList package.src -> builtins.length package.src > 0);
-      in
-      packages != [] && lib.all hasSrc packages
-    else
-      throw "Invalid argument ${toString check}; use true, false, or null/if-supported";
-
-  # Creates a NDK bundle.
-  makeNdkBundle = package:
-    callPackage ./ndk-bundle {
-      inherit deployAndroidPackage os arch platform-tools meta package;
-    };
-
   # All NDK bundles.
-  ndk-bundles = lib.flatten (
+  ndk-bundles = let
+    # Creates a NDK bundle.
+    makeNdkBundle = package:
+      callPackage ./ndk-bundle {
+        inherit deployAndroidPackage os arch platform-tools meta package;
+      };
+  in lib.flatten (
     map (version:
       let
-        package = makeNdkBundle (packages.ndk-bundle.${ndkVersion} or packages.ndk.${ndkVersion});
+        package = makeNdkBundle (allArchives.packages.ndk-bundle.${ndkVersion} or allArchives.packages.ndk.${ndkVersion});
       in
       lib.optional (shouldLink includeNDK [package]) package
     ) ndkVersions
@@ -291,66 +377,17 @@ lib.recurseIntoAttrs rec {
   # Makes a Google API bundle.
   google-apis = map (version:
     deployAndroidPackage {
-      package = (check-version addons "addons" version).google_apis;
+      package = (check-version allArchives "addons" version).google_apis;
     }
   ) (builtins.filter (platformVersion: lib.versionOlder platformVersion "26") platformVersions); # API level 26 and higher include Google APIs by default
 
   google-tv-addons = map (version:
     deployAndroidPackage {
-      package = (check-version addons "addons" version).google_tv_addon;
+      package = (check-version allArchives "addons" version).google_tv_addon;
     }
   ) platformVersions;
 
-  # Function that automatically links all plugins for which multiple versions can coexist
-  linkPlugins = {name, plugins, check ? true}:
-    lib.optionalString (shouldLink check plugins) ''
-      mkdir -p ${name}
-      ${lib.concatMapStrings (plugin: ''
-        ln -s ${plugin}/libexec/android-sdk/${name}/* ${name}
-      '') plugins}
-    '';
-
-  # Function that automatically links all NDK plugins.
-  linkNdkPlugins = {name, plugins, rootName ? name, check ? true}:
-    lib.optionalString (shouldLink check plugins) ''
-      mkdir -p ${rootName}
-      ${lib.concatMapStrings (plugin: ''
-        ln -s ${plugin}/libexec/android-sdk/${name} ${rootName}/${plugin.version}
-      '') plugins}
-    '';
-
-  # Function that automatically links the default NDK plugin.
-  linkNdkPlugin = {name, plugin, check}:
-    lib.optionalString (shouldLink check [plugin]) ''
-      ln -s ${plugin}/libexec/android-sdk/${name} ${name}
-    '';
-
-  # Function that automatically links a plugin for which only one version exists
-  linkPlugin = {name, plugin, check ? true}:
-    lib.optionalString (shouldLink check [plugin]) ''
-      ln -s ${plugin}/libexec/android-sdk/${name} ${name}
-    '';
-
-  linkSystemImages = { images, check }: lib.optionalString (shouldLink check images) ''
-    mkdir -p system-images
-    ${lib.concatMapStrings (system-image: ''
-      apiVersion=$(basename $(echo ${system-image}/libexec/android-sdk/system-images/*))
-      type=$(basename $(echo ${system-image}/libexec/android-sdk/system-images/*/*))
-      mkdir -p system-images/$apiVersion
-      ln -s ${system-image}/libexec/android-sdk/system-images/$apiVersion/$type system-images/$apiVersion/$type
-    '') images}
-  '';
-
-  # Links all plugins related to a requested platform
-  linkPlatformPlugins = {name, plugins, check}:
-    lib.optionalString (shouldLink check plugins) ''
-      mkdir -p ${name}
-      ${lib.concatMapStrings (plugin: ''
-        ln -s ${plugin}/libexec/android-sdk/${name}/* ${name}
-      '') plugins}
-    ''; # */
-
-  cmdline-tools-package = check-version packages "cmdline-tools" cmdLineToolsVersion;
+  cmdline-tools-package = check-version allArchives.packages "cmdline-tools" cmdLineToolsVersion;
 
   # This derivation deploys the tools package and symlinks all the desired
   # plugins that we want to use. If the license isn't accepted, prints all the licenses
@@ -389,7 +426,7 @@ lib.recurseIntoAttrs rec {
       # Link extras
       ${lib.concatMapStrings (identifier:
         let
-          package = addons.extras.${identifier};
+          package = allArchives.extras.${identifier};
           path = package.path;
           extras = callPackage ./extras.nix {
             inherit deployAndroidPackage package os arch meta;
diff --git a/pkgs/development/mobile/androidenv/default.nix b/pkgs/development/mobile/androidenv/default.nix
index 232cc0d0e938..70178c15dc3f 100644
--- a/pkgs/development/mobile/androidenv/default.nix
+++ b/pkgs/development/mobile/androidenv/default.nix
@@ -38,6 +38,8 @@ lib.recurseIntoAttrs rec {
     inherit meta;
   };
 
+  inherit (test-suite) passthru;
+
   meta = {
     homepage = "https://developer.android.com/tools";
     description = "Android SDK tools, packaged in Nixpkgs";
