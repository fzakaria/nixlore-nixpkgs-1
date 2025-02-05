From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] androidenv: support minPlatformVersion and maxPlatformVersion
Date: Wed, 05 Feb 2025 08:21:57 +0000
Message-ID: <379534.patch.00c141b31454@nixpkgs.nixlore.dev>
In-Reply-To: <379534@nixpkgs.nixlore.dev>
References: <379534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379534/commits/00c141b31454caeb2e2c37140e03e5a17c02997f
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the release of Android API 36, it was getting rather annoying to
need to keep these updated. Allow just specifying the min and max
instead.
---
 doc/languages-frameworks/android.section.md   |  4 ++
 .../androidenv/compose-android-packages.nix   | 47 +++++++++++++-----
 .../development/mobile/androidenv/default.nix | 11 +----
 .../examples/shell-with-emulator.nix          | 32 +++++-------
 .../examples/shell-without-emulator.nix       |  3 +-
 .../mobile/androidenv/examples/shell.nix      | 49 +++++++------------
 6 files changed, 73 insertions(+), 73 deletions(-)

diff --git a/doc/languages-frameworks/android.section.md b/doc/languages-frameworks/android.section.md
index f0bcabfb7141..156e6c39b455 100644
--- a/doc/languages-frameworks/android.section.md
+++ b/doc/languages-frameworks/android.section.md
@@ -88,6 +88,10 @@ The following parameters are supported:
   have an aarch64-linux compile).
 * `platformVersions` specifies which platform SDK versions should be included.
   It defaults to including only the latest API level, though you can add more.
+* `minPlatformVersion` and `maxPlatformVersion` take priority over `platformVersions`
+  if both are provided. Note that `maxPlatformVersion` always defaults to the latest
+  Android SDK platform version, allowing you to specify `minPlatformVersion` to describe
+  the minimum SDK version your Android composition supports.
 
 For each platform version that has been specified, we can apply the following
 options:
diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
index 5cb361afca2d..9a36b1e99137 100644
--- a/pkgs/development/mobile/androidenv/compose-android-packages.nix
+++ b/pkgs/development/mobile/androidenv/compose-android-packages.nix
@@ -10,6 +10,10 @@
   meta,
 }:
 
+let
+  # Coerces a string to an int.
+  coerceInt = val: if lib.isInt val then val else lib.toIntBase10 val;
+in
 {
   repoJson ? ./repo.json,
   repoXmls ? null,
@@ -76,7 +80,19 @@
   buildToolsVersions ? [ repo.latest.build-tools ],
   includeEmulator ? false,
   emulatorVersion ? repo.latest.emulator,
-  platformVersions ? [ repo.latest.platforms ],
+  minPlatformVersion ? null,
+  maxPlatformVersion ? coerceInt repo.latest.platforms,
+  platformVersions ?
+    if minPlatformVersion != null && maxPlatformVersion != null then
+      let
+        minPlatformVersionInt = coerceInt minPlatformVersion;
+        maxPlatformVersionInt = coerceInt maxPlatformVersion;
+      in
+      lib.range (lib.min minPlatformVersionInt maxPlatformVersionInt) (
+        lib.max minPlatformVersionInt maxPlatformVersionInt
+      )
+    else
+      map coerceInt [ repo.latest.platforms ],
   includeSources ? false,
   includeSystemImages ? false,
   systemImageTypes ? [
@@ -444,17 +460,19 @@ lib.recurseIntoAttrs rec {
     '';
   };
 
+  inherit platformVersions;
+
   platforms = map (
     version:
     deployAndroidPackage {
-      package = check-version allArchives.packages "platforms" version;
+      package = check-version allArchives.packages "platforms" (toString version);
     }
   ) platformVersions;
 
   sources = map (
     version:
     deployAndroidPackage {
-      package = check-version allArchives.packages "sources" version;
+      package = check-version allArchives.packages "sources" (toString version);
     }
   ) platformVersions;
 
@@ -473,10 +491,10 @@ lib.recurseIntoAttrs rec {
         # ```
         let
           availablePackages =
-            map (abiVersion: allArchives.system-images.${apiVersion}.${type}.${abiVersion})
+            map (abiVersion: allArchives.system-images.${toString apiVersion}.${type}.${abiVersion})
               (
                 builtins.filter (
-                  abiVersion: lib.hasAttrByPath [ apiVersion type abiVersion ] allArchives.system-images
+                  abiVersion: lib.hasAttrByPath [ (toString apiVersion) type abiVersion ] allArchives.system-images
                 ) abiVersions
               );
 
@@ -546,17 +564,22 @@ lib.recurseIntoAttrs rec {
   ndk-bundle = if ndk-bundles == [ ] then null else lib.head ndk-bundles;
 
   # Makes a Google API bundle.
-  google-apis = map (
-    version:
-    deployAndroidPackage {
-      package = (check-version allArchives "addons" version).google_apis;
-    }
-  ) (builtins.filter (platformVersion: lib.versionOlder platformVersion "26") platformVersions); # API level 26 and higher include Google APIs by default
+  google-apis =
+    map
+      (
+        version:
+        deployAndroidPackage {
+          package = (check-version allArchives "addons" (toString version)).google_apis;
+        }
+      )
+      (
+        builtins.filter (platformVersion: lib.versionOlder (toString platformVersion) "26") platformVersions
+      ); # API level 26 and higher include Google APIs by default
 
   google-tv-addons = map (
     version:
     deployAndroidPackage {
-      package = (check-version allArchives "addons" version).google_tv_addon;
+      package = (check-version allArchives "addons" (toString version)).google_tv_addon;
     }
   ) platformVersions;
 
diff --git a/pkgs/development/mobile/androidenv/default.nix b/pkgs/development/mobile/androidenv/default.nix
index ac89c584242b..09028da34b6b 100644
--- a/pkgs/development/mobile/androidenv/default.nix
+++ b/pkgs/development/mobile/androidenv/default.nix
@@ -18,16 +18,7 @@ lib.recurseIntoAttrs rec {
   };
 
   androidPkgs = composeAndroidPackages {
-    platformVersions = [
-      "28"
-      "29"
-      "30"
-      "31"
-      "32"
-      "33"
-      "34"
-      "35"
-    ];
+    minPlatformVersion = 28;
     includeEmulator = "if-supported";
     includeSystemImages = "if-supported";
     includeNDK = "if-supported";
diff --git a/pkgs/development/mobile/androidenv/examples/shell-with-emulator.nix b/pkgs/development/mobile/androidenv/examples/shell-with-emulator.nix
index 4847647c05c5..eb5a48681931 100644
--- a/pkgs/development/mobile/androidenv/examples/shell-with-emulator.nix
+++ b/pkgs/development/mobile/androidenv/examples/shell-with-emulator.nix
@@ -77,6 +77,7 @@ let
   };
   androidSdk = androidComposition.androidsdk;
   platformTools = androidComposition.platform-tools;
+  latestSdk = pkgs.lib.foldl' pkgs.lib.max 0 androidComposition.platformVersions;
   jdk = pkgs.jdk;
 in
 pkgs.mkShell rec {
@@ -122,8 +123,8 @@ pkgs.mkShell rec {
 
           packages=(
             "build-tools" "cmdline-tools" \
-            "platform-tools" "platforms;android-35" \
-            "system-images;android-35;google_apis;x86_64"
+            "platform-tools" "platforms;android-${toString latestSdk}" \
+            "system-images;android-${toString latestSdk};google_apis;x86_64"
           )
           ${pkgs.lib.optionalString emulatorSupported ''packages+=("emulator")''}
 
@@ -149,24 +150,17 @@ pkgs.mkShell rec {
           output="$(sdkmanager --list)"
           installed_packages_section=$(echo "''${output%%Available Packages*}" | awk 'NR>4 {print $1}')
 
-          excluded_packages=(
-            "platforms;android-23" "platforms;android-24" "platforms;android-25" "platforms;android-26" \
-            "platforms;android-27" "platforms;android-28" "platforms;android-29" "platforms;android-30" \
-            "platforms;android-31" "platforms;android-32" "platforms;android-33" "platforms;android-34" \
-            "sources;android-23" "sources;android-24" "sources;android-25" "sources;android-26" \
-            "sources;android-27" "sources;android-28" "sources;android-29" "sources;android-30" \
-            "sources;android-31" "sources;android-32" "sources;android-33" "sources;android-34" \
-            "system-images;android-28" \
-            "system-images;android-29" \
-            "system-images;android-30" \
-            "system-images;android-31" \
-            "system-images;android-32" \
-            "system-images;android-33" \
-            "ndk"
-          )
+          excluded_packages=(ndk)
+          for x in $(seq 1 ${toString latestSdk}); do
+            excluded_packages+=(
+              "platforms;android-$x"
+              "sources;android-$x"
+              "system-images;android-$x"
+            )
+          done
 
           for package in "''${excluded_packages[@]}"; do
-            if [[ $installed_packages_section =~ "$package" ]]; then
+            if [[ $installed_packages_section =~ ^"$package"$ ]]; then
               echo "$package package was installed, while it was excluded!"
               exit 1
             fi
@@ -190,7 +184,7 @@ pkgs.mkShell rec {
             mkdir -p $ANDROID_USER_HOME
 
             avdmanager delete avd -n testAVD || true
-            echo "" | avdmanager create avd --force --name testAVD --package 'system-images;android-35;google_apis;x86_64'
+            echo "" | avdmanager create avd --force --name testAVD --package 'system-images;android-${toString latestSdk};google_apis;x86_64'
             result=$(avdmanager list avd)
 
             if [[ ! $result =~ "Name: testAVD" ]]; then
diff --git a/pkgs/development/mobile/androidenv/examples/shell-without-emulator.nix b/pkgs/development/mobile/androidenv/examples/shell-without-emulator.nix
index 48eecf770bb3..3af80459b347 100644
--- a/pkgs/development/mobile/androidenv/examples/shell-without-emulator.nix
+++ b/pkgs/development/mobile/androidenv/examples/shell-without-emulator.nix
@@ -68,6 +68,7 @@ let
   androidComposition = androidEnv.composeAndroidPackages sdkArgs;
   androidSdk = androidComposition.androidsdk;
   platformTools = androidComposition.platform-tools;
+  latestSdk = pkgs.lib.foldl' pkgs.lib.max 0 androidComposition.platformVersions;
   jdk = pkgs.jdk;
 in
 pkgs.mkShell {
@@ -110,7 +111,7 @@ pkgs.mkShell {
 
           packages=(
             "build-tools" "cmdline-tools" \
-            "platform-tools" "platforms;android-35"
+            "platform-tools" "platforms;android-${toString latestSdk}"
           )
 
           for package in "''${packages[@]}"; do
diff --git a/pkgs/development/mobile/androidenv/examples/shell.nix b/pkgs/development/mobile/androidenv/examples/shell.nix
index b7c187bb68a0..730fbd0683c8 100644
--- a/pkgs/development/mobile/androidenv/examples/shell.nix
+++ b/pkgs/development/mobile/androidenv/examples/shell.nix
@@ -52,21 +52,7 @@ let
     includeNDK = "if-supported";
     useGoogleAPIs = true;
 
-    platformVersions = [
-      "23"
-      "24"
-      "25"
-      "26"
-      "27"
-      "28"
-      "29"
-      "30"
-      "31"
-      "32"
-      "33"
-      "34"
-      "35"
-    ];
+    minPlatformVersion = 23;
 
     # If you want to use a custom repo JSON:
     # repoJson = ../repo.json;
@@ -114,6 +100,7 @@ let
 
   androidSdk = androidComposition.androidsdk;
   platformTools = androidComposition.platform-tools;
+  latestSdk = pkgs.lib.foldl' pkgs.lib.max 0 androidComposition.platformVersions;
   jdk = pkgs.jdk;
 in
 pkgs.mkShell rec {
@@ -179,26 +166,26 @@ pkgs.mkShell rec {
           output="$(sdkmanager --list)"
           installed_packages_section=$(echo "''${output%%Available Packages*}" | awk 'NR>4 {print $1}')
 
-          # FIXME couldn't find platforms;android-34, even though it's in the correct directory!! sdkmanager's bug?!
           packages=(
             "build-tools" "platform-tools" \
-            "platforms;android-23" "platforms;android-24" "platforms;android-25" "platforms;android-26" \
-            "platforms;android-27" "platforms;android-28" "platforms;android-29" "platforms;android-30" \
-            "platforms;android-31" "platforms;android-32" "platforms;android-33" "platforms;android-35" \
-            "sources;android-23" "sources;android-24" "sources;android-25" "sources;android-26" \
-            "sources;android-27" "sources;android-28" "sources;android-29" "sources;android-30" \
-            "sources;android-31" "sources;android-32" "sources;android-33" "sources;android-34" \
-            "sources;android-35" \
-            "system-images;android-28;google_apis_playstore;x86_64" \
-            "system-images;android-29;google_apis_playstore;x86_64" \
-            "system-images;android-30;google_apis_playstore;x86_64" \
-            "system-images;android-31;google_apis_playstore;x86_64" \
-            "system-images;android-32;google_apis_playstore;x86_64" \
-            "system-images;android-33;google_apis_playstore;x86_64" \
-            "system-images;android-34;google_apis;x86_64" \
-            "system-images;android-35;google_apis;x86_64" \
             "extras;google;gcm"
           )
+
+          for x in $(seq 23 ${toString latestSdk}); do
+            if [ $x -ne 34 ]; then
+              # FIXME couldn't find platforms;android-34, even though it's in the correct directory!! sdkmanager's bug?!
+              packages+=("platforms;android-$x")
+            fi
+            packages+=("sources;android-$x")
+            if [ $x -ge 28 ]; then
+              if [ $x -lt 34 ]; then
+                packages+=("system-images;android-$x;google_apis_playstore;x86_64")
+              else
+                packages+=("system-images;android-$x;google_apis;x86_64")
+              fi
+            fi
+          done
+
           ${pkgs.lib.optionalString includeAuto ''packages+=("extras;google;auto")''}
 
           for package in "''${packages[@]}"; do
