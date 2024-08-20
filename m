From: "Hadi" <hadilq.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] androidenv: updates for Android API 35
Date: Tue, 20 Aug 2024 17:07:11 +0000
Message-ID: <336113.patch.a551cfdc3e33@nixpkgs.nixlore.dev>
In-Reply-To: <336113@nixpkgs.nixlore.dev>
References: <336113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336113/commits/a551cfdc3e3381211ff060093a9977c6d3935032
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../androidenv/compose-android-packages.nix   |    6 +-
 .../development/mobile/androidenv/default.nix |    2 +-
 .../mobile/androidenv/emulate-app.nix         |    4 +-
 .../examples/shell-with-emulator.nix          |   15 +-
 .../examples/shell-without-emulator.nix       |   12 +-
 .../mobile/androidenv/examples/shell.nix      |   31 +-
 pkgs/development/mobile/androidenv/repo.json  | 2098 ++++++++++++-----
 7 files changed, 1510 insertions(+), 658 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
index 72dc64a7e0c2..a1c66db8e70d 100644
--- a/pkgs/development/mobile/androidenv/compose-android-packages.nix
+++ b/pkgs/development/mobile/androidenv/compose-android-packages.nix
@@ -4,8 +4,8 @@
 
 { cmdLineToolsVersion ? "13.0"
 , toolsVersion ? "26.1.1"
-, platformToolsVersion ? "35.0.1"
-, buildToolsVersions ? [ "34.0.0" ]
+, platformToolsVersion ? "35.0.2"
+, buildToolsVersions ? [ "35.0.0" ]
 , includeEmulator ? false
 , emulatorVersion ? "35.1.4"
 , platformVersions ? []
@@ -15,7 +15,7 @@
 , abiVersions ? [ "x86" "x86_64" "armeabi-v7a" "arm64-v8a" ]
 , cmakeVersions ? [ ]
 , includeNDK ? false
-, ndkVersion ? "26.3.11579264"
+, ndkVersion ? "27.0.12077973"
 , ndkVersions ? [ndkVersion]
 , useGoogleAPIs ? false
 , useGoogleTVAddOns ? false
diff --git a/pkgs/development/mobile/androidenv/default.nix b/pkgs/development/mobile/androidenv/default.nix
index 6c6f974be706..4b23d9f4f287 100644
--- a/pkgs/development/mobile/androidenv/default.nix
+++ b/pkgs/development/mobile/androidenv/default.nix
@@ -16,7 +16,7 @@ rec {
   };
 
   androidPkgs = composeAndroidPackages {
-    platformVersions = [ "28" "29" "30" "31" "32" "33" "34" ];
+    platformVersions = [ "28" "29" "30" "31" "32" "33" "34" "35" ];
     includeEmulator = true;
     includeSystemImages = true;
     includeNDK = true;
diff --git a/pkgs/development/mobile/androidenv/emulate-app.nix b/pkgs/development/mobile/androidenv/emulate-app.nix
index e4b3af304fa9..94bf0084ed27 100644
--- a/pkgs/development/mobile/androidenv/emulate-app.nix
+++ b/pkgs/development/mobile/androidenv/emulate-app.nix
@@ -1,8 +1,8 @@
 { composeAndroidPackages, stdenv, lib, runtimeShell }:
 { name
 , app ? null
-, platformVersion ? "33"
-, abiVersion ? "armeabi-v7a"
+, platformVersion ? "35"
+, abiVersion ? "x86"
 , systemImageType ? "default"
 , enableGPU ? false # Enable GPU acceleration. It's deprecated, instead use `configOptions` below.
 , configOptions ? (
diff --git a/pkgs/development/mobile/androidenv/examples/shell-with-emulator.nix b/pkgs/development/mobile/androidenv/examples/shell-with-emulator.nix
index 637dbc58f4dd..0a710e45843c 100644
--- a/pkgs/development/mobile/androidenv/examples/shell-with-emulator.nix
+++ b/pkgs/development/mobile/androidenv/examples/shell-with-emulator.nix
@@ -26,9 +26,9 @@ let
   # Declaration of versions for everything. This is useful since these
   # versions may be used in multiple places in this Nix expression.
   android = {
-    platforms = [ "34" ];
+    platforms = [ "35" ];
     systemImageTypes = [ "google_apis" ];
-    abis = [ "arm64-v8a" "x86_64" ];
+    abis = [ "x86_64" ];
   };
 
   # If you copy this example out of nixpkgs, something like this will work:
@@ -116,10 +116,9 @@ pkgs.mkShell rec {
       echo "installed_packages_section: ''${installed_packages_section}"
 
       packages=(
-        "build-tools;34.0.0" "cmdline-tools;11.0" \
-        "emulator" "patcher;v4" "platform-tools" "platforms;android-34" \
-        "system-images;android-34;google_apis;arm64-v8a" \
-        "system-images;android-34;google_apis;x86_64"
+        "build-tools;35.0.0" "cmdline-tools;13.0" \
+        "emulator" "patcher;v4" "platform-tools" "platforms;android-35" \
+        "system-images;android-35;google_apis;x86_64"
       )
 
       for package in "''${packages[@]}"; do
@@ -142,7 +141,7 @@ pkgs.mkShell rec {
       excluded_packages=(
         "platforms;android-23" "platforms;android-24" "platforms;android-25" "platforms;android-26" \
         "platforms;android-27" "platforms;android-28" "platforms;android-29" "platforms;android-30" \
-        "platforms;android-31" "platforms;android-32" "platforms;android-33" \
+        "platforms;android-31" "platforms;android-32" "platforms;android-33" "platforms;android-34" \
         "sources;android-23" "sources;android-24" "sources;android-25" "sources;android-26" \
         "sources;android-27" "sources;android-28" "sources;android-29" "sources;android-30" \
         "sources;android-31" "sources;android-32" "sources;android-33" "sources;android-34" \
@@ -169,7 +168,7 @@ pkgs.mkShell rec {
       nativeBuildInputs = [ androidSdk androidEmulator jdk ];
     } ''
       avdmanager delete avd -n testAVD || true
-      echo "" | avdmanager create avd --force --name testAVD --package 'system-images;android-34;google_apis;x86_64'
+      echo "" | avdmanager create avd --force --name testAVD --package 'system-images;android-35;google_apis;x86_64'
       result=$(avdmanager list avd)
 
       if [[ ! $result =~ "Name: testAVD" ]]; then
diff --git a/pkgs/development/mobile/androidenv/examples/shell-without-emulator.nix b/pkgs/development/mobile/androidenv/examples/shell-without-emulator.nix
index a1308a9c1088..25b90e6d21a0 100644
--- a/pkgs/development/mobile/androidenv/examples/shell-without-emulator.nix
+++ b/pkgs/development/mobile/androidenv/examples/shell-without-emulator.nix
@@ -26,11 +26,11 @@ let
   # versions may be used in multiple places in this Nix expression.
   android = {
     versions = {
-      cmdLineToolsVersion = "11.0";
-      platformTools = "34.0.5";
-      buildTools = "34.0.0";
+      cmdLineToolsVersion = "13.0";
+      platformTools = "35.0.2";
+      buildTools = "35.0.0";
     };
-    platforms = [ "34" ];
+    platforms = [ "35" ];
   };
 
   # If you copy this example out of nixpkgs, something like this will work:
@@ -113,8 +113,8 @@ pkgs.mkShell rec {
       echo "installed_packages_section: ''${installed_packages_section}"
 
       packages=(
-        "build-tools;34.0.0" "cmdline-tools;11.0" \
-        "patcher;v4" "platform-tools" "platforms;android-34"
+        "build-tools;35.0.0" "cmdline-tools;13.0" \
+        "patcher;v4" "platform-tools" "platforms;android-35"
       )
 
       for package in "''${packages[@]}"; do
diff --git a/pkgs/development/mobile/androidenv/examples/shell.nix b/pkgs/development/mobile/androidenv/examples/shell.nix
index 0f4c0589adb0..7f08389e7e31 100644
--- a/pkgs/development/mobile/androidenv/examples/shell.nix
+++ b/pkgs/development/mobile/androidenv/examples/shell.nix
@@ -26,17 +26,17 @@ let
   android = {
     versions = {
       cmdLineToolsVersion = "13.0";
-      platformTools = "35.0.1";
-      buildTools = "34.0.0";
+      platformTools = "35.0.2";
+      buildTools = "35.0.0";
       ndk = [
-        "26.3.11579264"
+        "27.0.12077973"
       ];
       cmake = "3.6.4111459";
       emulator = "35.1.4";
     };
 
-    platforms = [ "23" "24" "25" "26" "27" "28" "29" "30" "31" "32" "33" "34" ];
-    abis = ["armeabi-v7a" "arm64-v8a"];
+    platforms = [ "23" "24" "25" "26" "27" "28" "29" "30" "31" "32" "33" "34" "35" ];
+    abis = [ "x86_64" ];
     extras = ["extras;google;gcm"];
   };
 
@@ -163,21 +163,24 @@ pkgs.mkShell rec {
       output="$(sdkmanager --list)"
       installed_packages_section=$(echo "''${output%%Available Packages*}" | awk 'NR>4 {print $1}')
 
+      # FIXME couldn't find platforms;android-34, even though it's in the correct directory!! sdkmanager's bug?!
       packages=(
-        "build-tools;34.0.0" "platform-tools" \
+        "build-tools;35.0.0" "platform-tools" \
         "platforms;android-23" "platforms;android-24" "platforms;android-25" "platforms;android-26" \
         "platforms;android-27" "platforms;android-28" "platforms;android-29" "platforms;android-30" \
-        "platforms;android-31" "platforms;android-32" "platforms;android-33" "platforms;android-34" \
+        "platforms;android-31" "platforms;android-32" "platforms;android-33" "platforms;android-35" \
         "sources;android-23" "sources;android-24" "sources;android-25" "sources;android-26" \
         "sources;android-27" "sources;android-28" "sources;android-29" "sources;android-30" \
         "sources;android-31" "sources;android-32" "sources;android-33" "sources;android-34" \
-        "system-images;android-28;google_apis_playstore;arm64-v8a" \
-        "system-images;android-29;google_apis_playstore;arm64-v8a" \
-        "system-images;android-30;google_apis_playstore;arm64-v8a" \
-        "system-images;android-31;google_apis_playstore;arm64-v8a" \
-        "system-images;android-32;google_apis_playstore;arm64-v8a" \
-        "system-images;android-33;google_apis_playstore;arm64-v8a" \
-        "system-images;android-34;google_apis_playstore;arm64-v8a"
+        "sources;android-35" \
+        "system-images;android-28;google_apis_playstore;x86_64" \
+        "system-images;android-29;google_apis_playstore;x86_64" \
+        "system-images;android-30;google_apis_playstore;x86_64" \
+        "system-images;android-31;google_apis_playstore;x86_64" \
+        "system-images;android-32;google_apis_playstore;x86_64" \
+        "system-images;android-33;google_apis_playstore;x86_64" \
+        "system-images;android-34;google_apis;x86_64" \
+        "system-images;android-35;google_apis_playstore_ps16k;x86_64"
       )
 
       for package in "''${packages[@]}"; do
diff --git a/pkgs/development/mobile/androidenv/repo.json b/pkgs/development/mobile/androidenv/repo.json
index 0cf9ea53ceb6..82f7c5f48404 100644
--- a/pkgs/development/mobile/androidenv/repo.json
+++ b/pkgs/development/mobile/androidenv/repo.json
@@ -11,7 +11,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-10",
@@ -64,7 +64,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-11",
@@ -110,7 +110,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-12",
@@ -161,7 +161,7 @@
           }
         ],
         "displayName": "Google TV Addon",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-googletv-license",
         "name": "google_tv_addon",
         "path": "add-ons/addon-google_tv_addon-google-12",
@@ -198,7 +198,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-13",
@@ -249,7 +249,7 @@
           }
         ],
         "displayName": "Google TV Addon",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-googletv-license",
         "name": "google_tv_addon",
         "path": "add-ons/addon-google_tv_addon-google-13",
@@ -286,7 +286,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-14",
@@ -339,7 +339,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-15",
@@ -399,7 +399,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-16",
@@ -459,7 +459,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-17",
@@ -519,7 +519,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-18",
@@ -579,7 +579,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-19",
@@ -639,7 +639,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-21",
@@ -699,7 +699,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-22",
@@ -759,7 +759,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-23",
@@ -819,7 +819,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-24",
@@ -879,7 +879,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-25",
@@ -939,7 +939,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-3",
@@ -985,7 +985,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-4",
@@ -1031,7 +1031,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-5",
@@ -1077,7 +1077,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-6",
@@ -1123,7 +1123,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-7",
@@ -1169,7 +1169,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-8",
@@ -1215,7 +1215,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-9",
@@ -1262,7 +1262,7 @@
         }
       ],
       "displayName": "Android Support Repository",
-      "last-available-day": 19823,
+      "last-available-day": 19954,
       "license": "android-sdk-license",
       "name": "extras-android-m2repository",
       "path": "extras/android/m2repository",
@@ -1292,7 +1292,7 @@
         }
       ],
       "displayName": "Android Emulator hypervisor driver (installer)",
-      "last-available-day": 19823,
+      "last-available-day": 19954,
       "license": "android-sdk-license",
       "name": "extras-google-Android_Emulator_Hypervisor_Driver",
       "path": "extras/google/Android_Emulator_Hypervisor_Driver",
@@ -1322,7 +1322,7 @@
         }
       ],
       "displayName": "Google AdMob Ads SDK",
-      "last-available-day": 19823,
+      "last-available-day": 19954,
       "license": "android-sdk-license",
       "name": "extras-google-admob_ads_sdk",
       "path": "extras/google/admob_ads_sdk",
@@ -1350,7 +1350,7 @@
         }
       ],
       "displayName": "Google Analytics App Tracking SDK",
-      "last-available-day": 19823,
+      "last-available-day": 19954,
       "license": "android-sdk-license",
       "name": "extras-google-analytics_sdk_v2",
       "path": "extras/google/analytics_sdk_v2",
@@ -1378,7 +1378,7 @@
         }
       ],
       "displayName": "Google Cloud Messaging for Android Library",
-      "last-available-day": 19823,
+      "last-available-day": 19954,
       "license": "android-sdk-license",
       "name": "extras-google-gcm",
       "path": "extras/google/gcm",
@@ -1413,7 +1413,7 @@
         }
       },
       "displayName": "Google Play services",
-      "last-available-day": 19823,
+      "last-available-day": 19954,
       "license": "android-sdk-license",
       "name": "extras-google-google_play_services",
       "path": "extras/google/google_play_services",
@@ -1441,7 +1441,7 @@
         }
       ],
       "displayName": "Google Play services for Froyo",
-      "last-available-day": 19823,
+      "last-available-day": 19954,
       "license": "android-sdk-license",
       "name": "extras-google-google_play_services_froyo",
       "path": "extras/google/google_play_services_froyo",
@@ -1469,7 +1469,7 @@
         }
       ],
       "displayName": "Google Play Instant Development SDK",
-      "last-available-day": 19823,
+      "last-available-day": 19954,
       "license": "android-sdk-license",
       "name": "extras-google-instantapps",
       "path": "extras/google/instantapps",
@@ -1506,7 +1506,7 @@
         }
       },
       "displayName": "Google Repository",
-      "last-available-day": 19823,
+      "last-available-day": 19954,
       "license": "android-sdk-license",
       "name": "extras-google-m2repository",
       "path": "extras/google/m2repository",
@@ -1534,7 +1534,7 @@
         }
       ],
       "displayName": "Google Play APK Expansion library",
-      "last-available-day": 19823,
+      "last-available-day": 19954,
       "license": "android-sdk-license",
       "name": "extras-google-market_apk_expansion",
       "path": "extras/google/market_apk_expansion",
@@ -1562,7 +1562,7 @@
         }
       ],
       "displayName": "Google Play Licensing Library",
-      "last-available-day": 19823,
+      "last-available-day": 19954,
       "license": "android-sdk-license",
       "name": "extras-google-market_licensing",
       "path": "extras/google/market_licensing",
@@ -1591,7 +1591,7 @@
         }
       ],
       "displayName": "Android Auto API Simulators",
-      "last-available-day": 19823,
+      "last-available-day": 19954,
       "license": "android-sdk-license",
       "name": "extras-google-simulators",
       "path": "extras/google/simulators",
@@ -1619,7 +1619,7 @@
         }
       ],
       "displayName": "Google USB Driver",
-      "last-available-day": 19823,
+      "last-available-day": 19954,
       "license": "android-sdk-license",
       "name": "extras-google-usb_driver",
       "path": "extras/google/usb_driver",
@@ -1647,7 +1647,7 @@
         }
       ],
       "displayName": "Google Web Driver",
-      "last-available-day": 19823,
+      "last-available-day": 19954,
       "license": "android-sdk-license",
       "name": "extras-google-webdriver",
       "path": "extras/google/webdriver",
@@ -2316,7 +2316,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-10-default-armeabi-v7a",
           "path": "system-images/android-10/default/armeabi-v7a",
@@ -2354,7 +2354,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-10-default-x86",
           "path": "system-images/android-10/default/x86",
@@ -2394,7 +2394,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-10-google_apis-armeabi-v7a",
           "path": "system-images/android-10/google_apis/armeabi-v7a",
@@ -2435,7 +2435,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-10-google_apis-x86",
           "path": "system-images/android-10/google_apis/x86",
@@ -2473,7 +2473,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-14-default-armeabi-v7a",
           "path": "system-images/android-14/default/armeabi-v7a",
@@ -2515,7 +2515,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-15-default-armeabi-v7a",
           "path": "system-images/android-15/default/armeabi-v7a",
@@ -2553,7 +2553,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-15-default-x86",
           "path": "system-images/android-15/default/x86",
@@ -2593,7 +2593,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-15-google_apis-armeabi-v7a",
           "path": "system-images/android-15/google_apis/armeabi-v7a",
@@ -2634,7 +2634,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-15-google_apis-x86",
           "path": "system-images/android-15/google_apis/x86",
@@ -2679,7 +2679,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-16-default-armeabi-v7a",
           "path": "system-images/android-16/default/armeabi-v7a",
@@ -2710,7 +2710,7 @@
             }
           ],
           "displayName": "MIPS System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "mips-android-sysimage-license",
           "name": "system-image-16-default-mips",
           "path": "system-images/android-16/default/mips",
@@ -2748,7 +2748,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-16-default-x86",
           "path": "system-images/android-16/default/x86",
@@ -2788,7 +2788,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-16-google_apis-armeabi-v7a",
           "path": "system-images/android-16/google_apis/armeabi-v7a",
@@ -2829,7 +2829,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-16-google_apis-x86",
           "path": "system-images/android-16/google_apis/x86",
@@ -2874,7 +2874,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-17-default-armeabi-v7a",
           "path": "system-images/android-17/default/armeabi-v7a",
@@ -2905,7 +2905,7 @@
             }
           ],
           "displayName": "MIPS System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "mips-android-sysimage-license",
           "name": "system-image-17-default-mips",
           "path": "system-images/android-17/default/mips",
@@ -2943,7 +2943,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-17-default-x86",
           "path": "system-images/android-17/default/x86",
@@ -2986,7 +2986,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-17-google_apis-armeabi-v7a",
           "path": "system-images/android-17/google_apis/armeabi-v7a",
@@ -3027,7 +3027,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-17-google_apis-x86",
           "path": "system-images/android-17/google_apis/x86",
@@ -3072,7 +3072,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-18-default-armeabi-v7a",
           "path": "system-images/android-18/default/armeabi-v7a",
@@ -3110,7 +3110,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-18-default-x86",
           "path": "system-images/android-18/default/x86",
@@ -3150,7 +3150,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-18-google_apis-armeabi-v7a",
           "path": "system-images/android-18/google_apis/armeabi-v7a",
@@ -3191,7 +3191,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-18-google_apis-x86",
           "path": "system-images/android-18/google_apis/x86",
@@ -3236,7 +3236,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-19-default-armeabi-v7a",
           "path": "system-images/android-19/default/armeabi-v7a",
@@ -3274,7 +3274,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-19-default-x86",
           "path": "system-images/android-19/default/x86",
@@ -3314,7 +3314,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-19-google_apis-armeabi-v7a",
           "path": "system-images/android-19/google_apis/armeabi-v7a",
@@ -3355,7 +3355,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-19-google_apis-x86",
           "path": "system-images/android-19/google_apis/x86",
@@ -3393,7 +3393,7 @@
             }
           ],
           "displayName": "Android TV ARM EABI v7a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-21-android-tv-armeabi-v7a",
           "path": "system-images/android-21/android-tv/armeabi-v7a",
@@ -3423,7 +3423,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-21-android-tv-x86",
           "path": "system-images/android-21/android-tv/x86",
@@ -3455,7 +3455,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-21-default-arm64-v8a",
           "path": "system-images/android-21/default/arm64-v8a",
@@ -3493,7 +3493,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-21-default-armeabi-v7a",
           "path": "system-images/android-21/default/armeabi-v7a",
@@ -3531,7 +3531,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-21-default-x86",
           "path": "system-images/android-21/default/x86",
@@ -3569,7 +3569,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-21-default-x86_64",
           "path": "system-images/android-21/default/x86_64",
@@ -3602,7 +3602,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-arm64-v8a",
           "path": "system-images/android-21/google_apis/arm64-v8a",
@@ -3643,7 +3643,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-armeabi-v7a",
           "path": "system-images/android-21/google_apis/armeabi-v7a",
@@ -3684,7 +3684,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-x86",
           "path": "system-images/android-21/google_apis/x86",
@@ -3725,7 +3725,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-x86_64",
           "path": "system-images/android-21/google_apis/x86_64",
@@ -3763,7 +3763,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-22-android-tv-x86",
           "path": "system-images/android-22/android-tv/x86",
@@ -3795,7 +3795,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-22-default-arm64-v8a",
           "path": "system-images/android-22/default/arm64-v8a",
@@ -3833,7 +3833,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-22-default-armeabi-v7a",
           "path": "system-images/android-22/default/armeabi-v7a",
@@ -3871,7 +3871,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-22-default-x86",
           "path": "system-images/android-22/default/x86",
@@ -3909,7 +3909,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-22-default-x86_64",
           "path": "system-images/android-22/default/x86_64",
@@ -3942,7 +3942,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-arm64-v8a",
           "path": "system-images/android-22/google_apis/arm64-v8a",
@@ -3983,7 +3983,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-armeabi-v7a",
           "path": "system-images/android-22/google_apis/armeabi-v7a",
@@ -4024,7 +4024,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-x86",
           "path": "system-images/android-22/google_apis/x86",
@@ -4065,7 +4065,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-x86_64",
           "path": "system-images/android-22/google_apis/x86_64",
@@ -4103,7 +4103,7 @@
             }
           ],
           "displayName": "Android TV ARM EABI v7a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-23-android-tv-armeabi-v7a",
           "path": "system-images/android-23/android-tv/armeabi-v7a",
@@ -4140,7 +4140,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-23-android-tv-x86",
           "path": "system-images/android-23/android-tv/x86",
@@ -4172,7 +4172,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-23-default-arm64-v8a",
           "path": "system-images/android-23/default/arm64-v8a",
@@ -4210,7 +4210,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-23-default-armeabi-v7a",
           "path": "system-images/android-23/default/armeabi-v7a",
@@ -4248,7 +4248,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-23-default-x86",
           "path": "system-images/android-23/default/x86",
@@ -4286,7 +4286,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-23-default-x86_64",
           "path": "system-images/android-23/default/x86_64",
@@ -4319,7 +4319,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-arm64-v8a",
           "path": "system-images/android-23/google_apis/arm64-v8a",
@@ -4360,7 +4360,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-armeabi-v7a",
           "path": "system-images/android-23/google_apis/armeabi-v7a",
@@ -4401,7 +4401,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-x86",
           "path": "system-images/android-23/google_apis/x86",
@@ -4442,7 +4442,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-x86_64",
           "path": "system-images/android-23/google_apis/x86_64",
@@ -4487,7 +4487,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-24-android-tv-x86",
           "path": "system-images/android-24/android-tv/x86",
@@ -4519,7 +4519,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-24-default-arm64-v8a",
           "path": "system-images/android-24/default/arm64-v8a",
@@ -4557,7 +4557,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-24-default-armeabi-v7a",
           "path": "system-images/android-24/default/armeabi-v7a",
@@ -4595,7 +4595,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-24-default-x86",
           "path": "system-images/android-24/default/x86",
@@ -4633,7 +4633,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-24-default-x86_64",
           "path": "system-images/android-24/default/x86_64",
@@ -4673,7 +4673,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-arm64-v8a",
           "path": "system-images/android-24/google_apis/arm64-v8a",
@@ -4714,7 +4714,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-x86",
           "path": "system-images/android-24/google_apis/x86",
@@ -4755,7 +4755,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-x86_64",
           "path": "system-images/android-24/google_apis/x86_64",
@@ -4798,7 +4798,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis_playstore-x86",
           "path": "system-images/android-24/google_apis_playstore/x86",
@@ -4843,7 +4843,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-25-android-tv-x86",
           "path": "system-images/android-25/android-tv/x86",
@@ -4882,7 +4882,7 @@
             }
           },
           "displayName": "Android Wear ARM EABI v7a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-25-android-wear-armeabi-v7a",
           "path": "system-images/android-25/android-wear/armeabi-v7a",
@@ -4919,7 +4919,7 @@
             }
           },
           "displayName": "Android Wear Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-25-android-wear-x86",
           "path": "system-images/android-25/android-wear/x86",
@@ -4951,7 +4951,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-25-default-arm64-v8a",
           "path": "system-images/android-25/default/arm64-v8a",
@@ -4989,7 +4989,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-25-default-x86",
           "path": "system-images/android-25/default/x86",
@@ -5027,7 +5027,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-25-default-x86_64",
           "path": "system-images/android-25/default/x86_64",
@@ -5060,7 +5060,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-arm64-v8a",
           "path": "system-images/android-25/google_apis/arm64-v8a",
@@ -5101,7 +5101,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-armeabi-v7a",
           "path": "system-images/android-25/google_apis/armeabi-v7a",
@@ -5142,7 +5142,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-x86",
           "path": "system-images/android-25/google_apis/x86",
@@ -5183,7 +5183,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-x86_64",
           "path": "system-images/android-25/google_apis/x86_64",
@@ -5226,7 +5226,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis_playstore-x86",
           "path": "system-images/android-25/google_apis_playstore/x86",
@@ -5286,7 +5286,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-preview-license",
           "name": "system-image-26-android-tv-x86",
           "path": "system-images/android-26/android-tv/x86",
@@ -5325,7 +5325,7 @@
             }
           },
           "displayName": "Android Wear Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-26-android-wear-x86",
           "path": "system-images/android-26/android-wear/x86",
@@ -5369,7 +5369,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-26-default-arm64-v8a",
           "path": "system-images/android-26/default/arm64-v8a",
@@ -5406,7 +5406,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-26-default-x86",
           "path": "system-images/android-26/default/x86",
@@ -5443,7 +5443,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-26-default-x86_64",
           "path": "system-images/android-26/default/x86_64",
@@ -5487,7 +5487,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-arm64-v8a",
           "path": "system-images/android-26/google_apis/arm64-v8a",
@@ -5543,7 +5543,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-x86",
           "path": "system-images/android-26/google_apis/x86",
@@ -5599,7 +5599,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-x86_64",
           "path": "system-images/android-26/google_apis/x86_64",
@@ -5657,7 +5657,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-preview-license",
           "name": "system-image-26-google_apis_playstore-x86",
           "path": "system-images/android-26/google_apis_playstore/x86",
@@ -5702,7 +5702,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-preview-license",
           "name": "system-image-27-android-tv-x86",
           "path": "system-images/android-27/android-tv/x86",
@@ -5746,7 +5746,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-27-default-arm64-v8a",
           "path": "system-images/android-27/default/arm64-v8a",
@@ -5783,7 +5783,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-27-default-x86",
           "path": "system-images/android-27/default/x86",
@@ -5820,7 +5820,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-27-default-x86_64",
           "path": "system-images/android-27/default/x86_64",
@@ -5864,7 +5864,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis-arm64-v8a",
           "path": "system-images/android-27/google_apis/arm64-v8a",
@@ -5920,7 +5920,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis-x86",
           "path": "system-images/android-27/google_apis/x86",
@@ -5978,7 +5978,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis_playstore-x86",
           "path": "system-images/android-27/google_apis_playstore/x86",
@@ -6023,7 +6023,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-android-tv-x86",
           "path": "system-images/android-28/android-tv/x86",
@@ -6062,7 +6062,7 @@
             }
           },
           "displayName": "Wear OS Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-28-android-wear-x86",
           "path": "system-images/android-28/android-wear/x86",
@@ -6106,7 +6106,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-28-default-arm64-v8a",
           "path": "system-images/android-28/default/arm64-v8a",
@@ -6136,7 +6136,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-default-x86",
           "path": "system-images/android-28/default/x86",
@@ -6166,7 +6166,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-default-x86_64",
           "path": "system-images/android-28/default/x86_64",
@@ -6210,7 +6210,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis-arm64-v8a",
           "path": "system-images/android-28/google_apis/arm64-v8a",
@@ -6266,7 +6266,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-28-google_apis-x86",
           "path": "system-images/android-28/google_apis/x86",
@@ -6322,7 +6322,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis-x86_64",
           "path": "system-images/android-28/google_apis/x86_64",
@@ -6370,7 +6370,7 @@
             }
           },
           "displayName": "Google ARM64-V8a Play ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-28-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-28/google_apis_playstore/arm64-v8a",
@@ -6426,7 +6426,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis_playstore-x86",
           "path": "system-images/android-28/google_apis_playstore/x86",
@@ -6482,7 +6482,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis_playstore-x86_64",
           "path": "system-images/android-28/google_apis_playstore/x86_64",
@@ -6542,7 +6542,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-preview-license",
           "name": "system-image-29-android-tv-x86",
           "path": "system-images/android-29/android-tv/x86",
@@ -6574,7 +6574,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-29-default-arm64-v8a",
           "path": "system-images/android-29/default/arm64-v8a",
@@ -6628,7 +6628,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-29-default-x86",
           "path": "system-images/android-29/default/x86",
@@ -6682,7 +6682,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-29-default-x86_64",
           "path": "system-images/android-29/default/x86_64",
@@ -6726,7 +6726,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-29-google_apis-arm64-v8a",
           "path": "system-images/android-29/google_apis/arm64-v8a",
@@ -6772,7 +6772,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis-x86",
           "path": "system-images/android-29/google_apis/x86",
@@ -6818,7 +6818,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis-x86_64",
           "path": "system-images/android-29/google_apis/x86_64",
@@ -6872,7 +6872,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-29-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-29/google_apis_playstore/arm64-v8a",
@@ -6940,7 +6940,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis_playstore-x86",
           "path": "system-images/android-29/google_apis_playstore/x86",
@@ -7008,7 +7008,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis_playstore-x86_64",
           "path": "system-images/android-29/google_apis_playstore/x86_64",
@@ -7068,7 +7068,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-preview-license",
           "name": "system-image-30-android-tv-x86",
           "path": "system-images/android-30/android-tv/x86",
@@ -7107,7 +7107,7 @@
             }
           },
           "displayName": "Wear OS 3 ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-30-android-wear-arm64-v8a",
           "path": "system-images/android-30/android-wear/arm64-v8a",
@@ -7144,7 +7144,7 @@
             }
           },
           "displayName": "Wear OS 3 Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-30-android-wear-x86",
           "path": "system-images/android-30/android-wear/x86",
@@ -7176,7 +7176,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-30-default-arm64-v8a",
           "path": "system-images/android-30/default/arm64-v8a",
@@ -7218,7 +7218,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-30-default-x86_64",
           "path": "system-images/android-30/default/x86_64",
@@ -7244,9 +7244,9 @@
           "archives": [
             {
               "os": "all",
-              "sha1": "c3575404189a32f1d77ef0f080a09b8697ebb14b",
-              "size": 1244307632,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-30_r13.zip"
+              "sha1": "0e66987d6b4db2e278af83d453ce5d74a7e6ced3",
+              "size": 1244324730,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-30_r16.zip"
             }
           ],
           "dependencies": {
@@ -7262,13 +7262,13 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19823,
-          "license": "android-sdk-license",
+          "last-available-day": 19954,
+          "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis-arm64-v8a",
           "path": "system-images/android-30/google_apis/arm64-v8a",
           "revision": "30-google_apis-arm64-v8a",
           "revision-details": {
-            "major:0": "13"
+            "major:0": "16"
           },
           "type-details": {
             "abi:3": "arm64-v8a",
@@ -7290,9 +7290,9 @@
           "archives": [
             {
               "os": "all",
-              "sha1": "c1d3209b861461e9c37273710bc4140ce2ae6056",
-              "size": 1240622989,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86-30_r12.zip"
+              "sha1": "a58447e540a8581394dd04ee419c6771d62723d8",
+              "size": 1240551553,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86-30_r16.zip"
             }
           ],
           "dependencies": {
@@ -7318,13 +7318,13 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 19823,
-          "license": "android-sdk-arm-dbt-license",
+          "last-available-day": 19954,
+          "license": "android-sdk-license",
           "name": "system-image-30-google_apis-x86",
           "path": "system-images/android-30/google_apis/x86",
           "revision": "30-google_apis-x86",
           "revision-details": {
-            "major:0": "12"
+            "major:0": "16"
           },
           "type-details": {
             "abi:3": "x86",
@@ -7346,9 +7346,9 @@
           "archives": [
             {
               "os": "all",
-              "sha1": "efb07cd6268d93d7e2be88883bc9249a00b378b3",
-              "size": 1438275289,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-30_r12.zip"
+              "sha1": "6ae21030eaadc041078444d3798e4b399f3e787d",
+              "size": 1438186618,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-30_r16.zip"
             }
           ],
           "dependencies": {
@@ -7374,13 +7374,13 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
-          "license": "android-sdk-arm-dbt-license",
+          "last-available-day": 19954,
+          "license": "android-sdk-license",
           "name": "system-image-30-google_apis-x86_64",
           "path": "system-images/android-30/google_apis/x86_64",
           "revision": "30-google_apis-x86_64",
           "revision-details": {
-            "major:0": "12"
+            "major:0": "16"
           },
           "type-details": {
             "abi:3": "x86_64",
@@ -7428,7 +7428,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-30/google_apis_playstore/arm64-v8a",
@@ -7496,7 +7496,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-30-google_apis_playstore-x86",
           "path": "system-images/android-30/google_apis_playstore/x86",
@@ -7564,7 +7564,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis_playstore-x86_64",
           "path": "system-images/android-30/google_apis_playstore/x86_64",
@@ -7624,7 +7624,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-31-android-tv-arm64-v8a",
           "path": "system-images/android-31/android-tv/arm64-v8a",
@@ -7676,7 +7676,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-31-android-tv-x86",
           "path": "system-images/android-31/android-tv/x86",
@@ -7720,7 +7720,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-31-default-arm64-v8a",
           "path": "system-images/android-31/default/arm64-v8a",
@@ -7762,7 +7762,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-31-default-x86_64",
           "path": "system-images/android-31/default/x86_64",
@@ -7816,7 +7816,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis-arm64-v8a",
           "path": "system-images/android-31/google_apis/arm64-v8a",
@@ -7872,7 +7872,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-preview-license",
           "name": "system-image-31-google_apis-x86_64",
           "path": "system-images/android-31/google_apis/x86_64",
@@ -7936,7 +7936,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-31/google_apis_playstore/arm64-v8a",
@@ -7992,7 +7992,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis_playstore-x86_64",
           "path": "system-images/android-31/google_apis_playstore/x86_64",
@@ -8042,7 +8042,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-32-default-arm64-v8a",
           "path": "system-images/android-32/default/arm64-v8a",
@@ -8084,7 +8084,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-32-default-x86_64",
           "path": "system-images/android-32/default/x86_64",
@@ -8138,7 +8138,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-32-google_apis-arm64-v8a",
           "path": "system-images/android-32/google_apis/arm64-v8a",
@@ -8194,7 +8194,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-google_apis-x86_64",
           "path": "system-images/android-32/google_apis/x86_64",
@@ -8258,7 +8258,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-32-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-32/google_apis_playstore/arm64-v8a",
@@ -8326,7 +8326,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-google_apis_playstore-x86_64",
           "path": "system-images/android-32/google_apis_playstore/x86_64",
@@ -8386,7 +8386,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-33-android-tv-arm64-v8a",
           "path": "system-images/android-33/android-tv/arm64-v8a",
@@ -8438,7 +8438,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-33-android-tv-x86",
           "path": "system-images/android-33/android-tv/x86",
@@ -8477,7 +8477,7 @@
             }
           },
           "displayName": "Wear OS 4 ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-preview-license",
           "name": "system-image-33-android-wear-arm64-v8a",
           "path": "system-images/android-33/android-wear/arm64-v8a",
@@ -8514,7 +8514,7 @@
             }
           },
           "displayName": "Wear OS 4 Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-preview-license",
           "name": "system-image-33-android-wear-x86_64",
           "path": "system-images/android-33/android-wear/x86_64",
@@ -8558,7 +8558,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-33-default-arm64-v8a",
           "path": "system-images/android-33/default/arm64-v8a",
@@ -8600,7 +8600,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-33-default-x86_64",
           "path": "system-images/android-33/default/x86_64",
@@ -8626,9 +8626,9 @@
           "archives": [
             {
               "os": "all",
-              "sha1": "9e314318536875458eaf68d02d411c59a386ab59",
-              "size": 1629980162,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-33_r15.zip"
+              "sha1": "8143bc8b517db20f1f34dd5d93a021b131d73720",
+              "size": 1751160645,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-33_r16.zip"
             }
           ],
           "dependencies": {
@@ -8654,13 +8654,13 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33-google_apis-arm64-v8a",
           "path": "system-images/android-33/google_apis/arm64-v8a",
           "revision": "33-google_apis-arm64-v8a",
           "revision-details": {
-            "major:0": "15"
+            "major:0": "16"
           },
           "type-details": {
             "abi:3": "arm64-v8a",
@@ -8682,9 +8682,9 @@
           "archives": [
             {
               "os": "all",
-              "sha1": "966eadeb61cd888a79477851e51349eed103e5c8",
-              "size": 1545118291,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-33_r15.zip"
+              "sha1": "a18ba5146f8a10e6f3c1d45df4a8d22c68306ee3",
+              "size": 1697603005,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-33_r16.zip"
             }
           ],
           "dependencies": {
@@ -8710,13 +8710,13 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
-          "license": "android-sdk-arm-dbt-license",
+          "last-available-day": 19954,
+          "license": "android-sdk-license",
           "name": "system-image-33-google_apis-x86_64",
           "path": "system-images/android-33/google_apis/x86_64",
           "revision": "33-google_apis-x86_64",
           "revision-details": {
-            "major:0": "15"
+            "major:0": "16"
           },
           "type-details": {
             "abi:3": "x86_64",
@@ -8774,7 +8774,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-33/google_apis_playstore/arm64-v8a",
@@ -8830,7 +8830,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-33-google_apis_playstore-x86_64",
           "path": "system-images/android-33/google_apis_playstore/x86_64",
@@ -8862,9 +8862,9 @@
           "archives": [
             {
               "os": "all",
-              "sha1": "81b98fc5c3521a3a872667851c7f6bf61dfcdd5a",
-              "size": 883278287,
-              "url": "https://dl.google.com/android/repository/sys-img/android-tv/arm64-v8a-34_r02.zip"
+              "sha1": "a31d0d8326f2c82787f95dd387614274082a96a0",
+              "size": 815200224,
+              "url": "https://dl.google.com/android/repository/sys-img/android-tv/arm64-v8a-34_r03.zip"
             }
           ],
           "dependencies": {
@@ -8890,13 +8890,13 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-34-android-tv-arm64-v8a",
           "path": "system-images/android-34/android-tv/arm64-v8a",
           "revision": "34-android-tv-arm64-v8a",
           "revision-details": {
-            "major:0": "2"
+            "major:0": "3"
           },
           "type-details": {
             "abi:2": "arm64-v8a",
@@ -8914,9 +8914,9 @@
           "archives": [
             {
               "os": "all",
-              "sha1": "3be0ccf9611c7125e9c43083ae3ca6abba5f45b7",
-              "size": 880214246,
-              "url": "https://dl.google.com/android/repository/sys-img/android-tv/x86-34_r02.zip"
+              "sha1": "8de1dcb502b0b4080e6f363828db64e609b3aa2a",
+              "size": 809947873,
+              "url": "https://dl.google.com/android/repository/sys-img/android-tv/x86-34_r03.zip"
             }
           ],
           "dependencies": {
@@ -8942,13 +8942,13 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-34-android-tv-x86",
           "path": "system-images/android-34/android-tv/x86",
           "revision": "34-android-tv-x86",
           "revision-details": {
-            "major:0": "2"
+            "major:0": "3"
           },
           "type-details": {
             "abi:2": "x86",
@@ -8963,6 +8963,68 @@
           }
         }
       },
+      "android-wear": {
+        "arm64-v8a": {
+          "archives": [
+            {
+              "os": "all",
+              "sha1": "29a733a9e6d89a70f26dabff7525edc657be6b07",
+              "size": 1215167945,
+              "url": "https://dl.google.com/android/repository/sys-img/android-wear/arm64-v8a-34_r01.zip"
+            }
+          ],
+          "displayName": "Wear OS 5 ARM 64 v8a System Image",
+          "last-available-day": 19954,
+          "license": "android-sdk-license",
+          "name": "system-image-34-android-wear-arm64-v8a",
+          "path": "system-images/android-34/android-wear/arm64-v8a",
+          "revision": "34-android-wear-arm64-v8a",
+          "revision-details": {
+            "major:0": "1"
+          },
+          "type-details": {
+            "abi:2": "arm64-v8a",
+            "api-level:0": "34",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "tag:1": {
+              "display:1": "Wear OS 5",
+              "id:0": "android-wear"
+            }
+          }
+        },
+        "x86_64": {
+          "archives": [
+            {
+              "os": "all",
+              "sha1": "851c223ddf735d692d3cca96fdffa4c1f7ca4316",
+              "size": 1209506837,
+              "url": "https://dl.google.com/android/repository/sys-img/android-wear/x86_64-34_r01.zip"
+            }
+          ],
+          "displayName": "Wear OS 5 Intel x86_64 Atom System Image",
+          "last-available-day": 19954,
+          "license": "android-sdk-license",
+          "name": "system-image-34-android-wear-x86_64",
+          "path": "system-images/android-34/android-wear/x86_64",
+          "revision": "34-android-wear-x86_64",
+          "revision-details": {
+            "major:0": "1"
+          },
+          "type-details": {
+            "abi:2": "x86_64",
+            "api-level:0": "34",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "tag:1": {
+              "display:1": "Wear OS 5",
+              "id:0": "android-wear"
+            }
+          }
+        }
+      },
       "default": {
         "arm64-v8a": {
           "archives": [
@@ -8986,7 +9048,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-34-default-arm64-v8a",
           "path": "system-images/android-34/default/arm64-v8a",
@@ -9028,7 +9090,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-34-default-x86_64",
           "path": "system-images/android-34/default/x86_64",
@@ -9054,9 +9116,9 @@
           "archives": [
             {
               "os": "all",
-              "sha1": "0981c5416516d609b1df5f29d3781c99d9fe061c",
-              "size": 1588261149,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-34_r12.zip"
+              "sha1": "2fe8b46d419a3400e30f31b0152b241b50c8b99f",
+              "size": 1610393229,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-34_r14.zip"
             }
           ],
           "dependencies": {
@@ -9082,13 +9144,13 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34-google_apis-arm64-v8a",
           "path": "system-images/android-34/google_apis/arm64-v8a",
           "revision": "34-google_apis-arm64-v8a",
           "revision-details": {
-            "major:0": "12"
+            "major:0": "14"
           },
           "type-details": {
             "abi:3": "arm64-v8a",
@@ -9110,9 +9172,9 @@
           "archives": [
             {
               "os": "all",
-              "sha1": "3392de02e09144d61e3a789c0f17ce447b70b191",
-              "size": 1541568922,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-34_r12.zip"
+              "sha1": "e0f6c9a0691aa27bd597d0deb1bcfdc943ac8ca7",
+              "size": 1563721130,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-34_r14.zip"
             }
           ],
           "dependencies": {
@@ -9138,13 +9200,13 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
-          "license": "android-sdk-arm-dbt-license",
+          "last-available-day": 19954,
+          "license": "android-sdk-license",
           "name": "system-image-34-google_apis-x86_64",
           "path": "system-images/android-34/google_apis/x86_64",
           "revision": "34-google_apis-x86_64",
           "revision-details": {
-            "major:0": "12"
+            "major:0": "14"
           },
           "type-details": {
             "abi:3": "x86_64",
@@ -9168,9 +9230,9 @@
           "archives": [
             {
               "os": "all",
-              "sha1": "a4fec7b9035d6f182fad788a4c1e5fef0fa94cb1",
-              "size": 1549222105,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-34-ext8_r02.zip"
+              "sha1": "c307c3301dc52635ebc78b943c39b3c377856ebc",
+              "size": 1548905381,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-34_r14.zip"
             },
             {
               "os": "macosx",
@@ -9208,13 +9270,13 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34-google_apis_playstore-arm64-v8a",
-          "path": "system-images/android-34-ext10/google_apis_playstore/arm64-v8a",
+          "path": "system-images/android-34-ext12/google_apis_playstore/arm64-v8a",
           "revision": "34-google_apis_playstore-arm64-v8a",
           "revision-details": {
-            "major:0": "2"
+            "major:0": "1"
           },
           "type-details": {
             "abi:2": "arm64-v8a",
@@ -9265,13 +9327,13 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-34-google_apis_playstore-x86_64",
-          "path": "system-images/android-34-ext10/google_apis_playstore/x86_64",
+          "path": "system-images/android-34-ext12/google_apis_playstore/x86_64",
           "revision": "34-google_apis_playstore-x86_64",
           "revision-details": {
-            "major:0": "2"
+            "major:0": "1"
           },
           "type-details": {
             "abi:2": "x86_64",
@@ -9292,50 +9354,37 @@
         }
       }
     },
-    "TiramisuPrivacySandbox": {
+    "35": {
       "google_apis": {
         "arm64-v8a": {
           "archives": [
             {
               "os": "all",
-              "sha1": "fc34553283bcd0a52966e503d2a20f7de33a2600",
-              "size": 1630843209,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-TiramisuPrivacySandbox_r01.zip"
+              "sha1": "4bb0111ce3e386f40337c652c0230524d97a05ae",
+              "size": 1766503283,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-35_r07.zip"
             }
           ],
-          "dependencies": {
-            "dependency:0": {
-              "element-attributes": {
-                "path": "emulator"
-              },
-              "min-revision:0": {
-                "major:0": "30",
-                "micro:2": "3",
-                "minor:1": "7"
-              }
-            }
-          },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19823,
-          "license": "android-sdk-license",
-          "name": "system-image-TiramisuPrivacySandbox-google_apis-arm64-v8a",
-          "path": "system-images/android-TiramisuPrivacySandbox/google_apis/arm64-v8a",
-          "revision": "TiramisuPrivacySandbox-google_apis-arm64-v8a",
+          "last-available-day": 19954,
+          "license": "android-sdk-arm-dbt-license",
+          "name": "system-image-35-google_apis-arm64-v8a",
+          "path": "system-images/android-35/google_apis/arm64-v8a",
+          "revision": "35-google_apis-arm64-v8a",
           "revision-details": {
-            "major:0": "1"
+            "major:0": "7"
           },
           "type-details": {
-            "abi:4": "arm64-v8a",
-            "api-level:0": "33",
-            "codename:1": "TiramisuPrivacySandbox",
+            "abi:3": "arm64-v8a",
+            "api-level:0": "35",
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
-            "tag:2": {
+            "tag:1": {
               "display:1": "Google APIs",
               "id:0": "google_apis"
             },
-            "vendor:3": {
+            "vendor:2": {
               "display:1": "Google Inc.",
               "id:0": "google"
             }
@@ -9345,44 +9394,31 @@
           "archives": [
             {
               "os": "all",
-              "sha1": "47c1b56d4974e4fbe22e36580cf6cfdc6aa1de85",
-              "size": 1521841948,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-TiramisuPrivacySandbox_r01.zip"
+              "sha1": "febd4186e0d234d60fecd50a37aaabf07bac6605",
+              "size": 1689421014,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-35_r07.zip"
             }
           ],
-          "dependencies": {
-            "dependency:0": {
-              "element-attributes": {
-                "path": "emulator"
-              },
-              "min-revision:0": {
-                "major:0": "30",
-                "micro:2": "3",
-                "minor:1": "7"
-              }
-            }
-          },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
-          "name": "system-image-TiramisuPrivacySandbox-google_apis-x86_64",
-          "path": "system-images/android-TiramisuPrivacySandbox/google_apis/x86_64",
-          "revision": "TiramisuPrivacySandbox-google_apis-x86_64",
+          "name": "system-image-35-google_apis-x86_64",
+          "path": "system-images/android-35/google_apis/x86_64",
+          "revision": "35-google_apis-x86_64",
           "revision-details": {
-            "major:0": "1"
+            "major:0": "7"
           },
           "type-details": {
-            "abi:4": "x86_64",
-            "api-level:0": "33",
-            "codename:1": "TiramisuPrivacySandbox",
+            "abi:3": "x86_64",
+            "api-level:0": "35",
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
-            "tag:2": {
+            "tag:1": {
               "display:1": "Google APIs",
               "id:0": "google_apis"
             },
-            "vendor:3": {
+            "vendor:2": {
               "display:1": "Google Inc.",
               "id:0": "google"
             }
@@ -9393,61 +9429,32 @@
         "arm64-v8a": {
           "archives": [
             {
-              "os": "macosx",
-              "sha1": "d4cb5f1b985cb9f6ee093a00a910c5afc1bb0912",
-              "size": 1592946784,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-TiramisuPrivacySandbox_r09-darwin.zip"
-            },
-            {
-              "os": "linux",
-              "sha1": "d4cb5f1b985cb9f6ee093a00a910c5afc1bb0912",
-              "size": 1592946784,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-TiramisuPrivacySandbox_r09-linux.zip"
+              "os": "all",
+              "sha1": "ecb2b9dbedda0e8aca02b23bc069c462499731ce",
+              "size": 1776691122,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-35_r07.zip"
             }
           ],
-          "dependencies": {
-            "dependency:0": {
-              "element-attributes": {
-                "path": "emulator"
-              },
-              "min-revision:0": {
-                "major:0": "30",
-                "micro:2": "3",
-                "minor:1": "7"
-              }
-            },
-            "dependency:1": {
-              "element-attributes": {
-                "path": "emulator"
-              },
-              "min-revision:0": {
-                "major:0": "30",
-                "micro:2": "3",
-                "minor:1": "7"
-              }
-            }
-          },
-          "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "displayName": "Google Play Experimental 16k Page Size ARM 64 v8a System Image",
+          "last-available-day": 19954,
           "license": "android-sdk-arm-dbt-license",
-          "name": "system-image-TiramisuPrivacySandbox-google_apis_playstore-arm64-v8a",
-          "path": "system-images/android-TiramisuPrivacySandbox/google_apis_playstore/arm64-v8a",
-          "revision": "TiramisuPrivacySandbox-google_apis_playstore-arm64-v8a",
+          "name": "system-image-35-google_apis_playstore-arm64-v8a",
+          "path": "system-images/android-35/google_apis_playstore_ps16k/arm64-v8a",
+          "revision": "35-google_apis_playstore-arm64-v8a",
           "revision-details": {
-            "major:0": "9"
+            "major:0": "3"
           },
           "type-details": {
-            "abi:4": "arm64-v8a",
-            "api-level:0": "33",
-            "codename:1": "TiramisuPrivacySandbox",
+            "abi:3": "arm64-v8a",
+            "api-level:0": "35",
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
-            "tag:2": {
-              "display:1": "Google Play",
+            "tag:1": {
+              "display:1": "Google APIs PlayStore",
               "id:0": "google_apis_playstore"
             },
-            "vendor:3": {
+            "vendor:2": {
               "display:1": "Google Inc.",
               "id:0": "google"
             }
@@ -9457,46 +9464,313 @@
           "archives": [
             {
               "os": "all",
-              "sha1": "4893f6e62413e97e2bad5f183319d65d3947a375",
-              "size": 1492912127,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-TiramisuPrivacySandbox_r09.zip"
+              "sha1": "b06db9ec697e40e2acd301653ff76bb6b2abe1d8",
+              "size": 1714146193,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-35_r07.zip"
             }
           ],
-          "dependencies": {
-            "dependency:0": {
-              "element-attributes": {
-                "path": "emulator"
-              },
-              "min-revision:0": {
-                "major:0": "30",
-                "micro:2": "3",
-                "minor:1": "7"
-              }
-            },
-            "dependency:1": {
-              "element-attributes": {
-                "path": "emulator"
-              },
-              "min-revision:0": {
-                "major:0": "30",
-                "micro:2": "3",
-                "minor:1": "7"
-              }
-            }
-          },
-          "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
-          "license": "android-sdk-preview-license",
-          "name": "system-image-TiramisuPrivacySandbox-google_apis_playstore-x86_64",
-          "path": "system-images/android-TiramisuPrivacySandbox/google_apis_playstore/x86_64",
-          "revision": "TiramisuPrivacySandbox-google_apis_playstore-x86_64",
+          "displayName": "Google Play Experimental 16k Page Size Intel x86_64 Atom System Image",
+          "last-available-day": 19954,
+          "license": "android-sdk-license",
+          "name": "system-image-35-google_apis_playstore-x86_64",
+          "path": "system-images/android-35/google_apis_playstore_ps16k/x86_64",
+          "revision": "35-google_apis_playstore-x86_64",
           "revision-details": {
-            "major:0": "9"
+            "major:0": "3"
           },
           "type-details": {
-            "abi:4": "x86_64",
-            "api-level:0": "33",
-            "codename:1": "TiramisuPrivacySandbox",
+            "abi:3": "x86_64",
+            "api-level:0": "35",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "tag:1": {
+              "display:1": "Google APIs PlayStore",
+              "id:0": "google_apis_playstore"
+            },
+            "vendor:2": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
+            }
+          }
+        }
+      },
+      "page_size_16kb": {
+        "arm64-v8a": {
+          "archives": [
+            {
+              "os": "all",
+              "sha1": "bcb011c34aa3ae9f198b5adf728430d5c0cafc25",
+              "size": 1522862879,
+              "url": "https://dl.google.com/android/repository/sys-img/page_size_16kb/arm64-v8a-ps16k-35_r03.zip"
+            }
+          ],
+          "displayName": "Pre-Release 16 KB Page Size Google APIs ARM 64 v8a System Image",
+          "last-available-day": 19954,
+          "license": "android-sdk-arm-dbt-license",
+          "name": "system-image-35-page_size_16kb-arm64-v8a",
+          "path": "system-images/android-35/google_apis_ps16k/arm64-v8a",
+          "revision": "35-page_size_16kb-arm64-v8a",
+          "revision-details": {
+            "major:0": "3"
+          },
+          "type-details": {
+            "abi:3": "arm64-v8a",
+            "api-level:0": "35",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "tag:1": {
+              "display:1": "16 KB Page Size",
+              "id:0": "page_size_16kb"
+            },
+            "vendor:2": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
+            }
+          }
+        },
+        "x86_64": {
+          "archives": [
+            {
+              "os": "all",
+              "sha1": "e5ba89f23ee36ec6c46bd06df332ab876f123b13",
+              "size": 1444723260,
+              "url": "https://dl.google.com/android/repository/sys-img/page_size_16kb/x86_64-ps16k-35_r03.zip"
+            }
+          ],
+          "displayName": "Pre-Release 16 KB Page Size Google APIs Intel x86_64 Atom System Image",
+          "last-available-day": 19954,
+          "license": "android-sdk-license",
+          "name": "system-image-35-page_size_16kb-x86_64",
+          "path": "system-images/android-35/google_apis_ps16k/x86_64",
+          "revision": "35-page_size_16kb-x86_64",
+          "revision-details": {
+            "major:0": "3"
+          },
+          "type-details": {
+            "abi:3": "x86_64",
+            "api-level:0": "35",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "tag:1": {
+              "display:1": "16 KB Page Size",
+              "id:0": "page_size_16kb"
+            },
+            "vendor:2": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
+            }
+          }
+        }
+      }
+    },
+    "TiramisuPrivacySandbox": {
+      "google_apis": {
+        "arm64-v8a": {
+          "archives": [
+            {
+              "os": "all",
+              "sha1": "fc34553283bcd0a52966e503d2a20f7de33a2600",
+              "size": 1630843209,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-TiramisuPrivacySandbox_r01.zip"
+            }
+          ],
+          "dependencies": {
+            "dependency:0": {
+              "element-attributes": {
+                "path": "emulator"
+              },
+              "min-revision:0": {
+                "major:0": "30",
+                "micro:2": "3",
+                "minor:1": "7"
+              }
+            }
+          },
+          "displayName": "Google APIs ARM 64 v8a System Image",
+          "last-available-day": 19954,
+          "license": "android-sdk-license",
+          "name": "system-image-TiramisuPrivacySandbox-google_apis-arm64-v8a",
+          "path": "system-images/android-TiramisuPrivacySandbox/google_apis/arm64-v8a",
+          "revision": "TiramisuPrivacySandbox-google_apis-arm64-v8a",
+          "revision-details": {
+            "major:0": "1"
+          },
+          "type-details": {
+            "abi:4": "arm64-v8a",
+            "api-level:0": "33",
+            "codename:1": "TiramisuPrivacySandbox",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "tag:2": {
+              "display:1": "Google APIs",
+              "id:0": "google_apis"
+            },
+            "vendor:3": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
+            }
+          }
+        },
+        "x86_64": {
+          "archives": [
+            {
+              "os": "all",
+              "sha1": "47c1b56d4974e4fbe22e36580cf6cfdc6aa1de85",
+              "size": 1521841948,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-TiramisuPrivacySandbox_r01.zip"
+            }
+          ],
+          "dependencies": {
+            "dependency:0": {
+              "element-attributes": {
+                "path": "emulator"
+              },
+              "min-revision:0": {
+                "major:0": "30",
+                "micro:2": "3",
+                "minor:1": "7"
+              }
+            }
+          },
+          "displayName": "Google APIs Intel x86_64 Atom System Image",
+          "last-available-day": 19954,
+          "license": "android-sdk-license",
+          "name": "system-image-TiramisuPrivacySandbox-google_apis-x86_64",
+          "path": "system-images/android-TiramisuPrivacySandbox/google_apis/x86_64",
+          "revision": "TiramisuPrivacySandbox-google_apis-x86_64",
+          "revision-details": {
+            "major:0": "1"
+          },
+          "type-details": {
+            "abi:4": "x86_64",
+            "api-level:0": "33",
+            "codename:1": "TiramisuPrivacySandbox",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "tag:2": {
+              "display:1": "Google APIs",
+              "id:0": "google_apis"
+            },
+            "vendor:3": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
+            }
+          }
+        }
+      },
+      "google_apis_playstore": {
+        "arm64-v8a": {
+          "archives": [
+            {
+              "os": "macosx",
+              "sha1": "d4cb5f1b985cb9f6ee093a00a910c5afc1bb0912",
+              "size": 1592946784,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-TiramisuPrivacySandbox_r09-darwin.zip"
+            },
+            {
+              "os": "linux",
+              "sha1": "d4cb5f1b985cb9f6ee093a00a910c5afc1bb0912",
+              "size": 1592946784,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-TiramisuPrivacySandbox_r09-linux.zip"
+            }
+          ],
+          "dependencies": {
+            "dependency:0": {
+              "element-attributes": {
+                "path": "emulator"
+              },
+              "min-revision:0": {
+                "major:0": "30",
+                "micro:2": "3",
+                "minor:1": "7"
+              }
+            },
+            "dependency:1": {
+              "element-attributes": {
+                "path": "emulator"
+              },
+              "min-revision:0": {
+                "major:0": "30",
+                "micro:2": "3",
+                "minor:1": "7"
+              }
+            }
+          },
+          "displayName": "Google Play ARM 64 v8a System Image",
+          "last-available-day": 19954,
+          "license": "android-sdk-arm-dbt-license",
+          "name": "system-image-TiramisuPrivacySandbox-google_apis_playstore-arm64-v8a",
+          "path": "system-images/android-TiramisuPrivacySandbox/google_apis_playstore/arm64-v8a",
+          "revision": "TiramisuPrivacySandbox-google_apis_playstore-arm64-v8a",
+          "revision-details": {
+            "major:0": "9"
+          },
+          "type-details": {
+            "abi:4": "arm64-v8a",
+            "api-level:0": "33",
+            "codename:1": "TiramisuPrivacySandbox",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "tag:2": {
+              "display:1": "Google Play",
+              "id:0": "google_apis_playstore"
+            },
+            "vendor:3": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
+            }
+          }
+        },
+        "x86_64": {
+          "archives": [
+            {
+              "os": "all",
+              "sha1": "4893f6e62413e97e2bad5f183319d65d3947a375",
+              "size": 1492912127,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-TiramisuPrivacySandbox_r09.zip"
+            }
+          ],
+          "dependencies": {
+            "dependency:0": {
+              "element-attributes": {
+                "path": "emulator"
+              },
+              "min-revision:0": {
+                "major:0": "30",
+                "micro:2": "3",
+                "minor:1": "7"
+              }
+            },
+            "dependency:1": {
+              "element-attributes": {
+                "path": "emulator"
+              },
+              "min-revision:0": {
+                "major:0": "30",
+                "micro:2": "3",
+                "minor:1": "7"
+              }
+            }
+          },
+          "displayName": "Google Play Intel x86_64 Atom System Image",
+          "last-available-day": 19954,
+          "license": "android-sdk-preview-license",
+          "name": "system-image-TiramisuPrivacySandbox-google_apis_playstore-x86_64",
+          "path": "system-images/android-TiramisuPrivacySandbox/google_apis_playstore/x86_64",
+          "revision": "TiramisuPrivacySandbox-google_apis_playstore-x86_64",
+          "revision-details": {
+            "major:0": "9"
+          },
+          "type-details": {
+            "abi:4": "x86_64",
+            "api-level:0": "33",
+            "codename:1": "TiramisuPrivacySandbox",
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
@@ -9772,7 +10046,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-UpsideDownCakePrivacySandbox-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-UpsideDownCakePrivacySandbox/google_apis_playstore/arm64-v8a",
@@ -9829,7 +10103,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-preview-license",
           "name": "system-image-UpsideDownCakePrivacySandbox-google_apis_playstore-x86_64",
           "path": "system-images/android-UpsideDownCakePrivacySandbox/google_apis_playstore/x86_64",
@@ -9862,22 +10136,23 @@
           "archives": [
             {
               "os": "all",
-              "sha1": "d87d6bb8cc98e91bd76a3585fed3f3616ad3140b",
-              "size": 1852895338,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-VanillaIceCream_r03.zip"
+              "sha1": "896dec0aaae40954e2da30527f0763f292511217",
+              "size": 1737853248,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-VanillaIceCream_r05.zip"
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-VanillaIceCream-google_apis-arm64-v8a",
           "path": "system-images/android-VanillaIceCream/google_apis/arm64-v8a",
           "revision": "VanillaIceCream-google_apis-arm64-v8a",
           "revision-details": {
-            "major:0": "3"
+            "major:0": "5"
           },
           "type-details": {
             "abi:3": "arm64-v8a",
+            "abi:4": "arm64-v8a",
             "api-level:0": "34",
             "codename:1": "VanillaIceCream",
             "element-attributes": {
@@ -9886,6 +10161,10 @@
             "tag:2": {
               "display:1": "Google APIs",
               "id:0": "google_apis"
+            },
+            "vendor:3": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
             }
           }
         },
@@ -9893,22 +10172,23 @@
           "archives": [
             {
               "os": "all",
-              "sha1": "f64e861db5568cfb0e6392dd4b34d78e41c1be8c",
-              "size": 1648708425,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-VanillaIceCream_r03.zip"
+              "sha1": "2efa686b5a420f3b9cb30e45a1e0e78a10a5fba8",
+              "size": 1682110854,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-VanillaIceCream_r05.zip"
             }
           ],
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-VanillaIceCream-google_apis-x86_64",
           "path": "system-images/android-VanillaIceCream/google_apis/x86_64",
           "revision": "VanillaIceCream-google_apis-x86_64",
           "revision-details": {
-            "major:0": "3"
+            "major:0": "5"
           },
           "type-details": {
             "abi:3": "x86_64",
+            "abi:4": "x86_64",
             "api-level:0": "34",
             "codename:1": "VanillaIceCream",
             "element-attributes": {
@@ -9917,6 +10197,10 @@
             "tag:2": {
               "display:1": "Google APIs",
               "id:0": "google_apis"
+            },
+            "vendor:3": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
             }
           }
         }
@@ -9926,22 +10210,23 @@
           "archives": [
             {
               "os": "all",
-              "sha1": "d0b5b5d7a7df6df55aa41b49460936ecf72625d1",
-              "size": 1863404889,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-VanillaIceCream_r03.zip"
+              "sha1": "41c8b6df52b60c76881fa5f819363678f9ef096c",
+              "size": 1745670932,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-VanillaIceCream_r05.zip"
             }
           ],
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-VanillaIceCream-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-VanillaIceCream/google_apis_playstore/arm64-v8a",
           "revision": "VanillaIceCream-google_apis_playstore-arm64-v8a",
           "revision-details": {
-            "major:0": "3"
+            "major:0": "5"
           },
           "type-details": {
             "abi:3": "arm64-v8a",
+            "abi:4": "arm64-v8a",
             "api-level:0": "34",
             "codename:1": "VanillaIceCream",
             "element-attributes": {
@@ -9950,6 +10235,10 @@
             "tag:2": {
               "display:1": "Google Play",
               "id:0": "google_apis_playstore"
+            },
+            "vendor:3": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
             }
           }
         },
@@ -9957,22 +10246,23 @@
           "archives": [
             {
               "os": "all",
-              "sha1": "3bfcf04fc5476d65588fbfc51798a9bbc94b5e19",
-              "size": 1673530237,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-VanillaIceCream_r03.zip"
+              "sha1": "0d4c047003eaa8c78698f9aea0708e71b0895248",
+              "size": 1704139494,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-VanillaIceCream_r05.zip"
             }
           ],
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 19823,
+          "last-available-day": 19954,
           "license": "android-sdk-license",
           "name": "system-image-VanillaIceCream-google_apis_playstore-x86_64",
           "path": "system-images/android-VanillaIceCream/google_apis_playstore/x86_64",
           "revision": "VanillaIceCream-google_apis_playstore-x86_64",
           "revision-details": {
-            "major:0": "3"
+            "major:0": "5"
           },
           "type-details": {
             "abi:3": "x86_64",
+            "abi:4": "x86_64",
             "api-level:0": "34",
             "codename:1": "VanillaIceCream",
             "element-attributes": {
@@ -9981,6 +10271,82 @@
             "tag:2": {
               "display:1": "Google Play",
               "id:0": "google_apis_playstore"
+            },
+            "vendor:3": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
+            }
+          }
+        }
+      },
+      "page_size_16kb": {
+        "arm64-v8a": {
+          "archives": [
+            {
+              "os": "all",
+              "sha1": "167fc0f1baae778d3382a7ec4a463a1bfbc3253c",
+              "size": 1392391828,
+              "url": "https://dl.google.com/android/repository/sys-img/page_size_16kb/arm64-v8a-ps16k-VanillaIceCream_r01.zip"
+            }
+          ],
+          "displayName": "Pre-Release 16 KB Page Size Google APIs ARM 64 v8a System Image",
+          "last-available-day": 19954,
+          "license": "android-sdk-arm-dbt-license",
+          "name": "system-image-VanillaIceCream-page_size_16kb-arm64-v8a",
+          "path": "system-images/android-VanillaIceCream/google_apis_ps16k/arm64-v8a",
+          "revision": "VanillaIceCream-page_size_16kb-arm64-v8a",
+          "revision-details": {
+            "major:0": "1"
+          },
+          "type-details": {
+            "abi:4": "arm64-v8a",
+            "api-level:0": "34",
+            "codename:1": "VanillaIceCream",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "tag:2": {
+              "display:1": "16 KB Page Size",
+              "id:0": "page_size_16kb"
+            },
+            "vendor:3": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
+            }
+          }
+        },
+        "x86_64": {
+          "archives": [
+            {
+              "os": "all",
+              "sha1": "4a48eab34ea526f9a4cd60948ed7e6698b3e5cfd",
+              "size": 1332306731,
+              "url": "https://dl.google.com/android/repository/sys-img/page_size_16kb/x86_64-ps16k-VanillaIceCream_r01.zip"
+            }
+          ],
+          "displayName": "Pre-Release 16 KB Page Size Google APIs Intel x86_64 Atom System Image",
+          "last-available-day": 19954,
+          "license": "android-sdk-license",
+          "name": "system-image-VanillaIceCream-page_size_16kb-x86_64",
+          "path": "system-images/android-VanillaIceCream/google_apis_ps16k/x86_64",
+          "revision": "VanillaIceCream-page_size_16kb-x86_64",
+          "revision-details": {
+            "major:0": "1"
+          },
+          "type-details": {
+            "abi:4": "x86_64",
+            "api-level:0": "34",
+            "codename:1": "VanillaIceCream",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "tag:2": {
+              "display:1": "16 KB Page Size",
+              "id:0": "page_size_16kb"
+            },
+            "vendor:3": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
             }
           }
         }
@@ -10044,7 +10410,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 17",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -10090,7 +10456,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 18.0.1",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -10136,7 +10502,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 18.1",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -10182,7 +10548,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 18.1.1",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -10228,7 +10594,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -10274,7 +10640,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19.0.1",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -10320,7 +10686,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19.0.2",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -10366,7 +10732,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19.0.3",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -10412,7 +10778,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19.1",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/19.1.0",
@@ -10457,7 +10823,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 20",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/20.0.0",
@@ -10502,7 +10868,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -10548,7 +10914,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.0.1",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -10594,7 +10960,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.0.2",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -10640,7 +11006,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.1",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -10686,7 +11052,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.1.1",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -10732,7 +11098,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.1.2",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/21.1.2",
@@ -10777,7 +11143,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 22",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -10823,7 +11189,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 22.0.1",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/22.0.1",
@@ -10868,7 +11234,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 23",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -10914,7 +11280,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 23.0.1",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.1",
@@ -10959,7 +11325,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 23.0.2",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.2",
@@ -11004,7 +11370,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 23.0.3",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.3",
@@ -11049,7 +11415,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 24",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.0",
@@ -11094,7 +11460,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 24.0.1",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.1",
@@ -11139,7 +11505,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 24.0.2",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.2",
@@ -11184,7 +11550,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 24.0.3",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.3",
@@ -11229,7 +11595,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 25",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.0",
@@ -11274,7 +11640,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 25.0.1",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.1",
@@ -11319,7 +11685,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 25.0.2",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.2",
@@ -11364,7 +11730,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 25.0.3",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.3",
@@ -11409,7 +11775,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 26",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.0",
@@ -11454,7 +11820,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 26.0.1",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.1",
@@ -11499,7 +11865,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 26.0.2",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.2",
@@ -11544,7 +11910,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 26.0.3",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.3",
@@ -11589,7 +11955,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 27",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.0",
@@ -11634,7 +12000,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 27.0.1",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.1",
@@ -11679,7 +12045,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 27.0.2",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.2",
@@ -11724,7 +12090,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 27.0.3",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.3",
@@ -11769,7 +12135,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.0",
@@ -11814,7 +12180,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28-rc1",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -11861,7 +12227,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28-rc2",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -11908,7 +12274,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28.0.1",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.1",
@@ -11953,7 +12319,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28.0.2",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.2",
@@ -11998,7 +12364,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28.0.3",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.3",
@@ -12043,7 +12409,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.0",
@@ -12088,7 +12454,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29-rc1",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -12135,7 +12501,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29-rc2",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -12182,7 +12548,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29-rc3",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -12229,7 +12595,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29.0.1",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.1",
@@ -12274,7 +12640,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29.0.2",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.2",
@@ -12319,7 +12685,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29.0.3",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.3",
@@ -12364,7 +12730,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 30",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.0",
@@ -12409,7 +12775,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 30.0.1",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.1",
@@ -12454,7 +12820,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 30.0.2",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.2",
@@ -12499,7 +12865,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 30.0.3",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.3",
@@ -12537,7 +12903,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 31",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/31.0.0",
@@ -12575,7 +12941,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 32",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/32.0.0",
@@ -12613,7 +12979,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 32.1-rc1",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/32.1.0-rc1",
@@ -12652,7 +13018,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.0",
@@ -12690,7 +13056,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.1",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.1",
@@ -12728,7 +13094,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.2",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.2",
@@ -12766,7 +13132,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.3",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.3",
@@ -12804,7 +13170,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0",
@@ -12842,7 +13208,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc1",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc1",
@@ -12881,7 +13247,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc2",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc2",
@@ -12920,7 +13286,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc3",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc3",
@@ -12976,6 +13342,44 @@
           }
         }
       },
+      "35.0.0": {
+        "archives": [
+          {
+            "os": "linux",
+            "sha1": "2cfaa0bbb2336e9ec18ed3ecea84fa2e2af607bc",
+            "size": 61958799,
+            "url": "https://dl.google.com/android/repository/build-tools_r35_linux.zip"
+          },
+          {
+            "os": "windows",
+            "sha1": "af059bb67cf7786f45ee0db85e2d24985df1b4b6",
+            "size": 59878107,
+            "url": "https://dl.google.com/android/repository/build-tools_r35_windows.zip"
+          },
+          {
+            "os": "macosx",
+            "sha1": "93ab8ce91230e067b5add4bfa79919c52b27f072",
+            "size": 76857898,
+            "url": "https://dl.google.com/android/repository/build-tools_r35_macosx.zip"
+          }
+        ],
+        "displayName": "Android SDK Build-Tools 35",
+        "last-available-day": 19954,
+        "license": "android-sdk-license",
+        "name": "build-tools",
+        "path": "build-tools/35.0.0",
+        "revision": "35.0.0",
+        "revision-details": {
+          "major:0": "35",
+          "micro:2": "0",
+          "minor:1": "0"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
       "35.0.0-rc1": {
         "archives": [
           {
@@ -12998,7 +13402,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc1",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc1",
@@ -13037,7 +13441,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc2",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc2",
@@ -13053,6 +13457,84 @@
             "xsi:type": "ns5:genericDetailsType"
           }
         }
+      },
+      "35.0.0-rc3": {
+        "archives": [
+          {
+            "os": "linux",
+            "sha1": "25a13fd75a525385d77864f5470db9c1c48b5a40",
+            "size": 62746687,
+            "url": "https://dl.google.com/android/repository/build-tools_r35-rc3_linux.zip"
+          },
+          {
+            "os": "windows",
+            "sha1": "f04f402d7d92edc14502e7b94034d1a1695ac12e",
+            "size": 59812048,
+            "url": "https://dl.google.com/android/repository/build-tools_r35-rc3_windows.zip"
+          },
+          {
+            "os": "macosx",
+            "sha1": "f0d2a565d3634d2fd7a22838eafad792e8538c0a",
+            "size": 78263822,
+            "url": "https://dl.google.com/android/repository/build-tools_r35-rc3_macosx.zip"
+          }
+        ],
+        "displayName": "Android SDK Build-Tools 35-rc3",
+        "last-available-day": 19954,
+        "license": "android-sdk-preview-license",
+        "name": "build-tools",
+        "path": "build-tools/35.0.0-rc3",
+        "revision": "35.0.0-rc3",
+        "revision-details": {
+          "major:0": "35",
+          "micro:2": "0",
+          "minor:1": "0",
+          "preview:3": "3"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
+      "35.0.0-rc4": {
+        "archives": [
+          {
+            "os": "linux",
+            "sha1": "08049ed693a2ba9bf6b9fa0edec897abac9f85ed",
+            "size": 61882448,
+            "url": "https://dl.google.com/android/repository/build-tools_r35-rc4_linux.zip"
+          },
+          {
+            "os": "windows",
+            "sha1": "e08195bf5ce51105aca15f9eba758fceeb7b4b5d",
+            "size": 59901374,
+            "url": "https://dl.google.com/android/repository/build-tools_r35-rc4_windows.zip"
+          },
+          {
+            "os": "macosx",
+            "sha1": "d9ce6ae1b0d720d7c2abd6510843c881f9d65188",
+            "size": 76832786,
+            "url": "https://dl.google.com/android/repository/build-tools_r35-rc4_macosx.zip"
+          }
+        ],
+        "displayName": "Android SDK Build-Tools 35-rc4",
+        "last-available-day": 19954,
+        "license": "android-sdk-preview-license",
+        "name": "build-tools",
+        "path": "build-tools/35.0.0-rc4",
+        "revision": "35.0.0-rc4",
+        "revision-details": {
+          "major:0": "35",
+          "micro:2": "0",
+          "minor:1": "0",
+          "preview:3": "4"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
       }
     },
     "cmake": {
@@ -13078,7 +13560,7 @@
           }
         ],
         "displayName": "CMake 3.10.2.4988404",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.10.2.4988404",
@@ -13116,7 +13598,7 @@
           }
         ],
         "displayName": "CMake 3.18.1",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.18.1",
@@ -13154,7 +13636,7 @@
           }
         ],
         "displayName": "CMake 3.22.1",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.22.1",
@@ -13192,7 +13674,7 @@
           }
         ],
         "displayName": "CMake 3.6.4111459",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.6.4111459",
@@ -13232,7 +13714,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/1.0",
@@ -13269,7 +13751,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/10.0",
@@ -13344,7 +13826,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/11.0",
@@ -13457,7 +13939,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/12.0",
@@ -13532,7 +14014,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/13.0",
@@ -13569,7 +14051,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/13.0-rc01",
@@ -13607,7 +14089,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/14.0-alpha01",
@@ -13623,6 +14105,44 @@
           }
         }
       },
+      "16.0-rc01": {
+        "archives": [
+          {
+            "os": "linux",
+            "sha1": "818d632f1d727edaecd4ff94aa5f86b5a8a129a6",
+            "size": 165618743,
+            "url": "https://dl.google.com/android/repository/commandlinetools-linux-12172612_latest.zip"
+          },
+          {
+            "os": "macosx",
+            "sha1": "8c7e4cc8fa9b2594ab8b56343bf56618ebdf04b9",
+            "size": 143967294,
+            "url": "https://dl.google.com/android/repository/commandlinetools-mac-12172612_latest.zip"
+          },
+          {
+            "os": "windows",
+            "sha1": "b2ae4d96dca0f10358a041adc9b79eedf399779b",
+            "size": 143481957,
+            "url": "https://dl.google.com/android/repository/commandlinetools-win-12172612_latest.zip"
+          }
+        ],
+        "displayName": "Android SDK Command-line Tools",
+        "last-available-day": 19954,
+        "license": "android-sdk-preview-license",
+        "name": "cmdline-tools",
+        "path": "cmdline-tools/16.0-alpha01",
+        "revision": "16.0-rc01",
+        "revision-details": {
+          "major:0": "16",
+          "minor:1": "0",
+          "preview:2": "01"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
       "2.0": {
         "archives": [
           {
@@ -13645,7 +14165,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "obsolete": "true",
@@ -13683,7 +14203,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/2.1",
@@ -13720,7 +14240,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/3.0",
@@ -13757,7 +14277,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/4.0",
@@ -13794,7 +14314,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/5.0",
@@ -13831,7 +14351,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/6.0",
@@ -13868,7 +14388,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/7.0",
@@ -13905,7 +14425,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/8.0",
@@ -13942,7 +14462,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/9.0",
@@ -14599,6 +15119,82 @@
           }
         }
       },
+      "34.2.16": {
+        "archives": [
+          {
+            "os": "linux",
+            "sha1": "fe7a96bf6fbe7b026555dd7f76b713f22a07ec8b",
+            "size": 292750827,
+            "url": "https://dl.google.com/android/repository/emulator-linux_x64-12038310.zip"
+          },
+          {
+            "os": "macosx",
+            "sha1": "8da9494f5a08c2a04f50aeef543fd32ca8424f12",
+            "size": 387388734,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-12038310.zip"
+          },
+          {
+            "os": "windows",
+            "sha1": "76a5cbca04dc11bc04421e30392e78ab3b744d33",
+            "size": 412503831,
+            "url": "https://dl.google.com/android/repository/emulator-windows_x64-12038310.zip"
+          }
+        ],
+        "displayName": "Android Emulator",
+        "last-available-day": 19954,
+        "license": "android-sdk-license",
+        "name": "emulator",
+        "path": "emulator",
+        "revision": "34.2.16",
+        "revision-details": {
+          "major:0": "34",
+          "micro:2": "16",
+          "minor:1": "2"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
+      "35.1.19": {
+        "archives": [
+          {
+            "os": "linux",
+            "sha1": "728fb67266a7648aee58c1f4eaadeb8781c646d8",
+            "size": 295185796,
+            "url": "https://dl.google.com/android/repository/emulator-linux_x64-12171648.zip"
+          },
+          {
+            "os": "macosx",
+            "sha1": "a7c61d2f057186e54f41e0573f5cb5659daca9c4",
+            "size": 390781280,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-12171648.zip"
+          },
+          {
+            "os": "windows",
+            "sha1": "a954a95bf3f49907ea8e3b4dbeda8f963394540c",
+            "size": 420058404,
+            "url": "https://dl.google.com/android/repository/emulator-windows_x64-12171648.zip"
+          }
+        ],
+        "displayName": "Android Emulator",
+        "last-available-day": 19954,
+        "license": "android-sdk-license",
+        "name": "emulator",
+        "path": "emulator",
+        "revision": "35.1.19",
+        "revision-details": {
+          "major:0": "35",
+          "micro:2": "19",
+          "minor:1": "1"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
       "35.1.2": {
         "archives": [
           {
@@ -14712,6 +15308,44 @@
             "xsi:type": "ns5:genericDetailsType"
           }
         }
+      },
+      "35.2.5": {
+        "archives": [
+          {
+            "os": "linux",
+            "sha1": "cc22b6fb2d6dbb17f436af29364929aba5f776ae",
+            "size": 301992613,
+            "url": "https://dl.google.com/android/repository/emulator-linux_x64-12205771.zip"
+          },
+          {
+            "os": "macosx",
+            "sha1": "32e32d993b1af0c4c93a3aed775baeed881e0ce7",
+            "size": 399727915,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-12205771.zip"
+          },
+          {
+            "os": "windows",
+            "sha1": "739dd017682373c745ec60189d2cb52be016181d",
+            "size": 426685873,
+            "url": "https://dl.google.com/android/repository/emulator-windows_x64-12205771.zip"
+          }
+        ],
+        "displayName": "Android Emulator",
+        "last-available-day": 19954,
+        "license": "android-sdk-preview-license",
+        "name": "emulator",
+        "path": "emulator",
+        "revision": "35.2.5",
+        "revision-details": {
+          "major:0": "35",
+          "micro:2": "5",
+          "minor:1": "2"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
       }
     },
     "extras": {
@@ -14737,7 +15371,7 @@
           }
         ],
         "displayName": "Android Auto Desktop Head Unit Emulator",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "extras",
         "path": "extras/google/auto",
@@ -14774,7 +15408,7 @@
           }
         ],
         "displayName": "Android Auto Desktop Head Unit Emulator",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "extras",
         "path": "extras/google/auto",
@@ -14820,7 +15454,7 @@
           }
         },
         "displayName": "NDK (Side by side) 16.1.4479499",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/16.1.4479499",
@@ -14865,7 +15499,7 @@
           }
         },
         "displayName": "NDK (Side by side) 17.2.4988734",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/17.2.4988734",
@@ -14910,7 +15544,7 @@
           }
         },
         "displayName": "NDK (Side by side) 18.1.5063045",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/18.1.5063045",
@@ -14955,7 +15589,7 @@
           }
         },
         "displayName": "NDK (Side by side) 19.0.5232133",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk",
         "obsolete": "true",
@@ -15001,7 +15635,7 @@
           }
         },
         "displayName": "NDK (Side by side) 19.2.5345600",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/19.2.5345600",
@@ -15046,7 +15680,7 @@
           }
         },
         "displayName": "NDK (Side by side) 20.0.5392854",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "obsolete": "true",
@@ -15093,7 +15727,7 @@
           }
         },
         "displayName": "NDK (Side by side) 20.0.5471264",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "obsolete": "true",
@@ -15140,7 +15774,7 @@
           }
         },
         "displayName": "NDK (Side by side) 20.0.5594570",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/20.0.5594570",
@@ -15185,7 +15819,7 @@
           }
         },
         "displayName": "NDK (Side by side) 20.1.5948944",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/20.1.5948944",
@@ -15230,7 +15864,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.0.6011959",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.0.6011959",
@@ -15276,7 +15910,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.0.6113669",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.0.6113669",
@@ -15321,7 +15955,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.1.6210238",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6210238",
@@ -15367,7 +16001,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.1.6273396",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6273396",
@@ -15413,7 +16047,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.1.6352462",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.1.6352462",
@@ -15458,7 +16092,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.1.6363665",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6363665",
@@ -15504,7 +16138,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.2.6472646",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.2.6472646",
@@ -15549,7 +16183,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.3.6528147",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.3.6528147",
@@ -15594,7 +16228,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.4.7075529",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.4.7075529",
@@ -15639,7 +16273,7 @@
           }
         },
         "displayName": "NDK (Side by side) 22.0.6917172",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/22.0.6917172",
@@ -15685,7 +16319,7 @@
           }
         },
         "displayName": "NDK (Side by side) 22.0.7026061",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/22.0.7026061",
@@ -15730,7 +16364,7 @@
           }
         },
         "displayName": "NDK (Side by side) 22.1.7171670",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/22.1.7171670",
@@ -15775,7 +16409,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7123448",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7123448",
@@ -15821,7 +16455,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7196353",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7196353",
@@ -15867,7 +16501,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7272597",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7272597",
@@ -15913,7 +16547,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7344513",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7344513",
@@ -15959,7 +16593,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7421159",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7421159",
@@ -16005,7 +16639,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7530507",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7530507",
@@ -16051,7 +16685,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7599858",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.0.7599858",
@@ -16096,7 +16730,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.1.7779620",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.1.7779620",
@@ -16141,7 +16775,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.2.8568313",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.2.8568313",
@@ -16186,7 +16820,7 @@
           }
         },
         "displayName": "NDK (Side by side) 24.0.7856742",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.7856742",
@@ -16232,7 +16866,7 @@
           }
         },
         "displayName": "NDK (Side by side) 24.0.7956693",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.7956693",
@@ -16278,7 +16912,7 @@
           }
         },
         "displayName": "NDK (Side by side) 24.0.8079956",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.8079956",
@@ -16324,7 +16958,7 @@
           }
         },
         "displayName": "NDK (Side by side) 24.0.8215888",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/24.0.8215888",
@@ -16369,7 +17003,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8151533",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8151533",
@@ -16415,7 +17049,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8221429",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8221429",
@@ -16461,7 +17095,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8355429",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8355429",
@@ -16507,7 +17141,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8528842",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8528842",
@@ -16553,7 +17187,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8775105",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.0.8775105",
@@ -16598,7 +17232,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.1.8937393",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.1.8937393",
@@ -16643,7 +17277,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.2.9519653",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.2.9519653",
@@ -16688,7 +17322,7 @@
           }
         },
         "displayName": "NDK (Side by side) 26.0.10404224",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/26.0.10404224",
@@ -16727,7 +17361,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.0.10636728",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/26.0.10636728",
@@ -16766,7 +17400,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.0.10792818",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.0.10792818",
@@ -16804,7 +17438,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.1.10909125",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.1.10909125",
@@ -16842,7 +17476,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.2.11394342",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.2.11394342",
@@ -16880,7 +17514,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.3.11579264",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.3.11579264",
@@ -16895,6 +17529,122 @@
             "xsi:type": "ns5:genericDetailsType"
           }
         }
+      },
+      "27.0.11718014-rc1": {
+        "archives": [
+          {
+            "os": "linux",
+            "sha1": "35a78f7544ccc72d8438d8ea2feb7f252a062abe",
+            "size": 658958615,
+            "url": "https://dl.google.com/android/repository/android-ndk-r27-beta1-linux.zip"
+          },
+          {
+            "os": "macosx",
+            "sha1": "0206d7e1c4255c40acc691fad8bf943f055e627e",
+            "size": 841636299,
+            "url": "https://dl.google.com/android/repository/android-ndk-r27-beta1-darwin.zip"
+          },
+          {
+            "os": "windows",
+            "sha1": "147b5b333cc57875e34b88ccd29efbe58963264d",
+            "size": 785017110,
+            "url": "https://dl.google.com/android/repository/android-ndk-r27-beta1-windows.zip"
+          }
+        ],
+        "displayName": "NDK (Side by side) 27.0.11718014",
+        "last-available-day": 19954,
+        "license": "android-sdk-preview-license",
+        "name": "ndk",
+        "path": "ndk/27.0.11718014",
+        "revision": "27.0.11718014-rc1",
+        "revision-details": {
+          "major:0": "27",
+          "micro:2": "11718014",
+          "minor:1": "0",
+          "preview:3": "1"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
+      "27.0.11902837-rc2": {
+        "archives": [
+          {
+            "os": "linux",
+            "sha1": "93103e182405b9d7757231a1d9dad58937a6374b",
+            "size": 662398163,
+            "url": "https://dl.google.com/android/repository/android-ndk-r27-beta2-linux.zip"
+          },
+          {
+            "os": "macosx",
+            "sha1": "48af6bb62dbfff2f68b39cf118494ebd5ba3b8ad",
+            "size": 836162827,
+            "url": "https://dl.google.com/android/repository/android-ndk-r27-beta2-darwin.zip"
+          },
+          {
+            "os": "windows",
+            "sha1": "30f4103bc32fd28a5b93bb610db0130cfe9ff125",
+            "size": 781461627,
+            "url": "https://dl.google.com/android/repository/android-ndk-r27-beta2-windows.zip"
+          }
+        ],
+        "displayName": "NDK (Side by side) 27.0.11902837",
+        "last-available-day": 19954,
+        "license": "android-sdk-preview-license",
+        "name": "ndk",
+        "path": "ndk/27.0.11902837",
+        "revision": "27.0.11902837-rc2",
+        "revision-details": {
+          "major:0": "27",
+          "micro:2": "11902837",
+          "minor:1": "0",
+          "preview:3": "2"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
+      "27.0.12077973": {
+        "archives": [
+          {
+            "os": "linux",
+            "sha1": "5e5cd517bdb98d7e0faf2c494a3041291e71bdcc",
+            "size": 663957918,
+            "url": "https://dl.google.com/android/repository/android-ndk-r27-linux.zip"
+          },
+          {
+            "os": "macosx",
+            "sha1": "1a4a8c39c018430ff170657fc1673d895f5e4570",
+            "size": 836135405,
+            "url": "https://dl.google.com/android/repository/android-ndk-r27-darwin.zip"
+          },
+          {
+            "os": "windows",
+            "sha1": "0ea2756e6815356831bda3af358cce4cdb6a981e",
+            "size": 781482169,
+            "url": "https://dl.google.com/android/repository/android-ndk-r27-windows.zip"
+          }
+        ],
+        "displayName": "NDK (Side by side) 27.0.12077973",
+        "last-available-day": 19954,
+        "license": "android-sdk-license",
+        "name": "ndk",
+        "path": "ndk/27.0.12077973",
+        "revision": "27.0.12077973",
+        "revision-details": {
+          "major:0": "27",
+          "micro:2": "12077973",
+          "minor:1": "0"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
       }
     },
     "ndk-bundle": {
@@ -16927,7 +17677,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -16972,7 +17722,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -17017,7 +17767,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -17062,7 +17812,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -17108,7 +17858,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -17153,7 +17903,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -17200,7 +17950,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -17247,7 +17997,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -17292,7 +18042,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -17337,7 +18087,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -17383,7 +18133,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -17428,7 +18178,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -17474,7 +18224,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -17520,7 +18270,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -17565,7 +18315,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -17611,7 +18361,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -17656,7 +18406,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -17701,7 +18451,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -17746,7 +18496,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -17792,7 +18542,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -17837,7 +18587,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -17882,7 +18632,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -17928,7 +18678,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -17974,7 +18724,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -18020,7 +18770,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -18254,6 +19004,44 @@
             "xsi:type": "ns5:genericDetailsType"
           }
         }
+      },
+      "35.0.2": {
+        "archives": [
+          {
+            "os": "linux",
+            "sha1": "f6406982a79d67e40b1ca3cb9e5e2cc783c0f232",
+            "size": 7472902,
+            "url": "https://dl.google.com/android/repository/platform-tools_r35.0.2-linux.zip"
+          },
+          {
+            "os": "macosx",
+            "sha1": "f6b3158097ca0e9d6fe2024b790ac68af3f2faf2",
+            "size": 13335867,
+            "url": "https://dl.google.com/android/repository/platform-tools_r35.0.2-darwin.zip"
+          },
+          {
+            "os": "windows",
+            "sha1": "6d204cdff21bce8a39c1d2367084e6174f854c2c",
+            "size": 6700829,
+            "url": "https://dl.google.com/android/repository/platform-tools_r35.0.2-win.zip"
+          }
+        ],
+        "displayName": "Android SDK Platform-Tools",
+        "last-available-day": 19954,
+        "license": "android-sdk-license",
+        "name": "platform-tools",
+        "path": "platform-tools",
+        "revision": "35.0.2",
+        "revision-details": {
+          "major:0": "35",
+          "micro:2": "2",
+          "minor:1": "0"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
       }
     },
     "platforms": {
@@ -18267,7 +19055,7 @@
           }
         ],
         "displayName": "Android SDK Platform 10",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-10",
@@ -18299,7 +19087,7 @@
           }
         ],
         "displayName": "Android SDK Platform 11",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-11",
@@ -18331,7 +19119,7 @@
           }
         ],
         "displayName": "Android SDK Platform 12",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-12",
@@ -18363,7 +19151,7 @@
           }
         ],
         "displayName": "Android SDK Platform 13",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-13",
@@ -18395,7 +19183,7 @@
           }
         ],
         "displayName": "Android SDK Platform 14",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-14",
@@ -18427,7 +19215,7 @@
           }
         ],
         "displayName": "Android SDK Platform 15",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-15",
@@ -18459,7 +19247,7 @@
           }
         ],
         "displayName": "Android SDK Platform 16",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-16",
@@ -18491,7 +19279,7 @@
           }
         ],
         "displayName": "Android SDK Platform 17",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-17",
@@ -18523,7 +19311,7 @@
           }
         ],
         "displayName": "Android SDK Platform 18",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-18",
@@ -18555,7 +19343,7 @@
           }
         ],
         "displayName": "Android SDK Platform 19",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-19",
@@ -18599,7 +19387,7 @@
           }
         ],
         "displayName": "Android SDK Platform 2",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -18632,7 +19420,7 @@
           }
         ],
         "displayName": "Android SDK Platform 20",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-20",
@@ -18664,7 +19452,7 @@
           }
         ],
         "displayName": "Android SDK Platform 21",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-21",
@@ -18696,7 +19484,7 @@
           }
         ],
         "displayName": "Android SDK Platform 22",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-22",
@@ -18728,7 +19516,7 @@
           }
         ],
         "displayName": "Android SDK Platform 23",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-23",
@@ -18760,7 +19548,7 @@
           }
         ],
         "displayName": "Android SDK Platform 24",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-24",
@@ -18792,7 +19580,7 @@
           }
         ],
         "displayName": "Android SDK Platform 25",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-25",
@@ -18824,7 +19612,7 @@
           }
         ],
         "displayName": "Android SDK Platform 26",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-26",
@@ -18856,7 +19644,7 @@
           }
         ],
         "displayName": "Android SDK Platform 27",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-27",
@@ -18888,7 +19676,7 @@
           }
         ],
         "displayName": "Android SDK Platform 28",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-28",
@@ -18920,7 +19708,7 @@
           }
         ],
         "displayName": "Android SDK Platform 29",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-29",
@@ -18964,7 +19752,7 @@
           }
         ],
         "displayName": "Android SDK Platform 3",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -18997,7 +19785,7 @@
           }
         ],
         "displayName": "Android SDK Platform 30",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-30",
@@ -19029,7 +19817,7 @@
           }
         ],
         "displayName": "Android SDK Platform 31",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-31",
@@ -19061,7 +19849,7 @@
           }
         ],
         "displayName": "Android SDK Platform 32",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-32",
@@ -19093,7 +19881,7 @@
           }
         ],
         "displayName": "Android SDK Platform 33-ext5",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-33",
@@ -19124,8 +19912,8 @@
             "url": "https://dl.google.com/android/repository/platform-34-ext7_r02.zip"
           }
         ],
-        "displayName": "Android SDK Platform 34-ext10",
-        "last-available-day": 19823,
+        "displayName": "Android SDK Platform 34-ext12",
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -19141,6 +19929,11 @@
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
+          "layoutlib:1": {
+            "element-attributes": {
+              "api": "15"
+            }
+          },
           "layoutlib:2": {
             "element-attributes": {
               "api": "15"
@@ -19148,6 +19941,36 @@
           }
         }
       },
+      "35": {
+        "archives": [
+          {
+            "os": "all",
+            "sha1": "c84ed39cecaeec13bc06c67639fcf86734013d98",
+            "size": 64281654,
+            "url": "https://dl.google.com/android/repository/platform-35_r01.zip"
+          }
+        ],
+        "displayName": "Android SDK Platform 35",
+        "last-available-day": 19954,
+        "license": "android-sdk-license",
+        "name": "platforms",
+        "path": "platforms/android-35",
+        "revision": "35",
+        "revision-details": {
+          "major:0": "1"
+        },
+        "type-details": {
+          "api-level:0": "35",
+          "element-attributes": {
+            "xsi:type": "ns11:platformDetailsType"
+          },
+          "layoutlib:1": {
+            "element-attributes": {
+              "api": "15"
+            }
+          }
+        }
+      },
       "4": {
         "archives": [
           {
@@ -19170,7 +19993,7 @@
           }
         ],
         "displayName": "Android SDK Platform 4",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -19215,7 +20038,7 @@
           }
         ],
         "displayName": "Android SDK Platform 5",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -19260,7 +20083,7 @@
           }
         ],
         "displayName": "Android SDK Platform 6",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -19293,7 +20116,7 @@
           }
         ],
         "displayName": "Android SDK Platform 7",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-7",
@@ -19325,7 +20148,7 @@
           }
         ],
         "displayName": "Android SDK Platform 8",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-8",
@@ -19357,7 +20180,7 @@
           }
         ],
         "displayName": "Android SDK Platform 9",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-9",
@@ -19389,7 +20212,7 @@
           }
         ],
         "displayName": "Android SDK Platform TiramisuPrivacySandbox",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-TiramisuPrivacySandbox",
@@ -19420,7 +20243,7 @@
           }
         ],
         "displayName": "Android SDK Platform UpsideDownCake",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -19452,7 +20275,7 @@
           }
         ],
         "displayName": "Android SDK Platform UpsideDownCakePrivacySandbox",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-UpsideDownCakePrivacySandbox",
@@ -19477,19 +20300,19 @@
         "archives": [
           {
             "os": "all",
-            "sha1": "b95f5a8a2bb908f8d13b6f874ab622e194c5aa20",
-            "size": 64097940,
-            "url": "https://dl.google.com/android/repository/platform-VanillaIceCream_r02.zip"
+            "sha1": "593df928592daf8e8b904a1680f54be715b32e98",
+            "size": 64462100,
+            "url": "https://dl.google.com/android/repository/platform-VanillaIceCream_r04.zip"
           }
         ],
         "displayName": "Android SDK Platform VanillaIceCream",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-VanillaIceCream",
         "revision": "VanillaIceCream",
         "revision-details": {
-          "major:0": "2"
+          "major:0": "4"
         },
         "type-details": {
           "api-level:0": "34",
@@ -19564,7 +20387,7 @@
           }
         ],
         "displayName": "Layout Inspector image server for API S",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "skiaparser",
         "path": "skiaparser/2",
@@ -19600,7 +20423,7 @@
           }
         ],
         "displayName": "Layout Inspector image server for API 31-35",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "skiaparser",
         "path": "skiaparser/3",
@@ -19636,7 +20459,7 @@
           }
         ],
         "displayName": "Layout Inspector image server for API 29-30",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "skiaparser",
         "path": "skiaparser/1",
@@ -19662,7 +20485,7 @@
           }
         ],
         "displayName": "Sources for Android 14",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "sources",
         "obsolete": "true",
@@ -19690,7 +20513,7 @@
           }
         ],
         "displayName": "Sources for Android 15",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-15",
@@ -19717,7 +20540,7 @@
           }
         ],
         "displayName": "Sources for Android 16",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-16",
@@ -19744,7 +20567,7 @@
           }
         ],
         "displayName": "Sources for Android 17",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-17",
@@ -19771,7 +20594,7 @@
           }
         ],
         "displayName": "Sources for Android 18",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-18",
@@ -19798,7 +20621,7 @@
           }
         ],
         "displayName": "Sources for Android 19",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-19",
@@ -19825,7 +20648,7 @@
           }
         ],
         "displayName": "Sources for Android 20",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-20",
@@ -19852,7 +20675,7 @@
           }
         ],
         "displayName": "Sources for Android 21",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-21",
@@ -19879,7 +20702,7 @@
           }
         ],
         "displayName": "Sources for Android 22",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-22",
@@ -19906,7 +20729,7 @@
           }
         ],
         "displayName": "Sources for Android 23",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-23",
@@ -19933,7 +20756,7 @@
           }
         ],
         "displayName": "Sources for Android 24",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-24",
@@ -19960,7 +20783,7 @@
           }
         ],
         "displayName": "Sources for Android 25",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-25",
@@ -19987,7 +20810,7 @@
           }
         ],
         "displayName": "Sources for Android 26",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-26",
@@ -20014,7 +20837,7 @@
           }
         ],
         "displayName": "Sources for Android 27",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-27",
@@ -20041,7 +20864,7 @@
           }
         ],
         "displayName": "Sources for Android 28",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-28",
@@ -20068,7 +20891,7 @@
           }
         ],
         "displayName": "Sources for Android 29",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-29",
@@ -20095,7 +20918,7 @@
           }
         ],
         "displayName": "Sources for Android 30",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-30",
@@ -20122,7 +20945,7 @@
           }
         ],
         "displayName": "Sources for Android 31",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-31",
@@ -20149,7 +20972,7 @@
           }
         ],
         "displayName": "Sources for Android 32",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-32",
@@ -20176,7 +20999,7 @@
           }
         ],
         "displayName": "Sources for Android 33",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-33",
@@ -20203,7 +21026,7 @@
           }
         ],
         "displayName": "Sources for Android 34",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-34",
@@ -20219,6 +21042,33 @@
             "xsi:type": "ns11:sourceDetailsType"
           }
         }
+      },
+      "35": {
+        "archives": [
+          {
+            "os": "all",
+            "sha1": "c2770115a5f5ad787c8b298b93687a27eebb85b9",
+            "size": 48616636,
+            "url": "https://dl.google.com/android/repository/source-35_r01.zip"
+          }
+        ],
+        "displayName": "Sources for Android 35",
+        "last-available-day": 19954,
+        "license": "android-sdk-license",
+        "name": "sources",
+        "path": "sources/android-35",
+        "revision": "35",
+        "revision-details": {
+          "major:0": "1"
+        },
+        "type-details": {
+          "api-level:0": "35",
+          "codename:1": {
+          },
+          "element-attributes": {
+            "xsi:type": "ns11:sourceDetailsType"
+          }
+        }
       }
     },
     "tools": {
@@ -20267,7 +21117,7 @@
           }
         },
         "displayName": "Android SDK Tools",
-        "last-available-day": 19823,
+        "last-available-day": 19954,
         "license": "android-sdk-license",
         "name": "tools",
         "obsolete": "true",
