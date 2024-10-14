From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidenv: update package set
Date: Mon, 14 Oct 2024 02:23:12 +0000
Message-ID: <348405.patch.3d35c67bd42c@nixpkgs.nixlore.dev>
In-Reply-To: <348405@nixpkgs.nixlore.dev>
References: <348405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348405/commits/3d35c67bd42cfecc36d5b0cbdb96b33ded041cb7
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../androidenv/compose-android-packages.nix   |    4 +-
 .../mobile/androidenv/examples/shell.nix      |    4 +-
 pkgs/development/mobile/androidenv/repo.json  | 1776 +++++++++++------
 3 files changed, 1191 insertions(+), 593 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
index ff9e591330ba..44c15c8123b3 100644
--- a/pkgs/development/mobile/androidenv/compose-android-packages.nix
+++ b/pkgs/development/mobile/androidenv/compose-android-packages.nix
@@ -7,7 +7,7 @@
 , platformToolsVersion ? "35.0.2"
 , buildToolsVersions ? [ "35.0.0" ]
 , includeEmulator ? false
-, emulatorVersion ? "35.1.4"
+, emulatorVersion ? "35.4.1"
 , platformVersions ? []
 , includeSources ? false
 , includeSystemImages ? false
@@ -15,7 +15,7 @@
 , abiVersions ? [ "x86" "x86_64" "armeabi-v7a" "arm64-v8a" ]
 , cmakeVersions ? [ ]
 , includeNDK ? false
-, ndkVersion ? "27.0.12077973"
+, ndkVersion ? "27.2.12479018"
 , ndkVersions ? [ndkVersion]
 , useGoogleAPIs ? false
 , useGoogleTVAddOns ? false
diff --git a/pkgs/development/mobile/androidenv/examples/shell.nix b/pkgs/development/mobile/androidenv/examples/shell.nix
index 7f08389e7e31..30608f0c8a56 100644
--- a/pkgs/development/mobile/androidenv/examples/shell.nix
+++ b/pkgs/development/mobile/androidenv/examples/shell.nix
@@ -29,9 +29,9 @@ let
       platformTools = "35.0.2";
       buildTools = "35.0.0";
       ndk = [
-        "27.0.12077973"
+        "27.2.12479018"
       ];
-      cmake = "3.6.4111459";
+      cmake = "3.30.5";
       emulator = "35.1.4";
     };
 
diff --git a/pkgs/development/mobile/androidenv/repo.json b/pkgs/development/mobile/androidenv/repo.json
index 82f7c5f48404..c25dc6552fad 100644
--- a/pkgs/development/mobile/androidenv/repo.json
+++ b/pkgs/development/mobile/androidenv/repo.json
@@ -11,7 +11,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-10",
@@ -64,7 +64,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-11",
@@ -110,7 +110,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-12",
@@ -161,7 +161,7 @@
           }
         ],
         "displayName": "Google TV Addon",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-googletv-license",
         "name": "google_tv_addon",
         "path": "add-ons/addon-google_tv_addon-google-12",
@@ -198,7 +198,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-13",
@@ -249,7 +249,7 @@
           }
         ],
         "displayName": "Google TV Addon",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-googletv-license",
         "name": "google_tv_addon",
         "path": "add-ons/addon-google_tv_addon-google-13",
@@ -286,7 +286,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-14",
@@ -339,7 +339,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-15",
@@ -399,7 +399,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-16",
@@ -459,7 +459,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-17",
@@ -519,7 +519,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-18",
@@ -579,7 +579,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-19",
@@ -639,7 +639,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-21",
@@ -699,7 +699,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-22",
@@ -759,7 +759,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-23",
@@ -819,7 +819,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-24",
@@ -879,7 +879,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-25",
@@ -939,7 +939,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-3",
@@ -985,7 +985,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-4",
@@ -1031,7 +1031,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-5",
@@ -1077,7 +1077,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-6",
@@ -1123,7 +1123,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-7",
@@ -1169,7 +1169,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-8",
@@ -1215,7 +1215,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-9",
@@ -1262,7 +1262,7 @@
         }
       ],
       "displayName": "Android Support Repository",
-      "last-available-day": 19954,
+      "last-available-day": 20044,
       "license": "android-sdk-license",
       "name": "extras-android-m2repository",
       "path": "extras/android/m2repository",
@@ -1292,7 +1292,7 @@
         }
       ],
       "displayName": "Android Emulator hypervisor driver (installer)",
-      "last-available-day": 19954,
+      "last-available-day": 20044,
       "license": "android-sdk-license",
       "name": "extras-google-Android_Emulator_Hypervisor_Driver",
       "path": "extras/google/Android_Emulator_Hypervisor_Driver",
@@ -1322,7 +1322,7 @@
         }
       ],
       "displayName": "Google AdMob Ads SDK",
-      "last-available-day": 19954,
+      "last-available-day": 20044,
       "license": "android-sdk-license",
       "name": "extras-google-admob_ads_sdk",
       "path": "extras/google/admob_ads_sdk",
@@ -1350,7 +1350,7 @@
         }
       ],
       "displayName": "Google Analytics App Tracking SDK",
-      "last-available-day": 19954,
+      "last-available-day": 20044,
       "license": "android-sdk-license",
       "name": "extras-google-analytics_sdk_v2",
       "path": "extras/google/analytics_sdk_v2",
@@ -1378,7 +1378,7 @@
         }
       ],
       "displayName": "Google Cloud Messaging for Android Library",
-      "last-available-day": 19954,
+      "last-available-day": 20044,
       "license": "android-sdk-license",
       "name": "extras-google-gcm",
       "path": "extras/google/gcm",
@@ -1413,7 +1413,7 @@
         }
       },
       "displayName": "Google Play services",
-      "last-available-day": 19954,
+      "last-available-day": 20044,
       "license": "android-sdk-license",
       "name": "extras-google-google_play_services",
       "path": "extras/google/google_play_services",
@@ -1441,7 +1441,7 @@
         }
       ],
       "displayName": "Google Play services for Froyo",
-      "last-available-day": 19954,
+      "last-available-day": 20044,
       "license": "android-sdk-license",
       "name": "extras-google-google_play_services_froyo",
       "path": "extras/google/google_play_services_froyo",
@@ -1469,7 +1469,7 @@
         }
       ],
       "displayName": "Google Play Instant Development SDK",
-      "last-available-day": 19954,
+      "last-available-day": 20044,
       "license": "android-sdk-license",
       "name": "extras-google-instantapps",
       "path": "extras/google/instantapps",
@@ -1506,7 +1506,7 @@
         }
       },
       "displayName": "Google Repository",
-      "last-available-day": 19954,
+      "last-available-day": 20044,
       "license": "android-sdk-license",
       "name": "extras-google-m2repository",
       "path": "extras/google/m2repository",
@@ -1534,7 +1534,7 @@
         }
       ],
       "displayName": "Google Play APK Expansion library",
-      "last-available-day": 19954,
+      "last-available-day": 20044,
       "license": "android-sdk-license",
       "name": "extras-google-market_apk_expansion",
       "path": "extras/google/market_apk_expansion",
@@ -1562,7 +1562,7 @@
         }
       ],
       "displayName": "Google Play Licensing Library",
-      "last-available-day": 19954,
+      "last-available-day": 20044,
       "license": "android-sdk-license",
       "name": "extras-google-market_licensing",
       "path": "extras/google/market_licensing",
@@ -1591,7 +1591,7 @@
         }
       ],
       "displayName": "Android Auto API Simulators",
-      "last-available-day": 19954,
+      "last-available-day": 20044,
       "license": "android-sdk-license",
       "name": "extras-google-simulators",
       "path": "extras/google/simulators",
@@ -1619,7 +1619,7 @@
         }
       ],
       "displayName": "Google USB Driver",
-      "last-available-day": 19954,
+      "last-available-day": 20044,
       "license": "android-sdk-license",
       "name": "extras-google-usb_driver",
       "path": "extras/google/usb_driver",
@@ -1647,7 +1647,7 @@
         }
       ],
       "displayName": "Google Web Driver",
-      "last-available-day": 19954,
+      "last-available-day": 20044,
       "license": "android-sdk-license",
       "name": "extras-google-webdriver",
       "path": "extras/google/webdriver",
@@ -2316,7 +2316,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-10-default-armeabi-v7a",
           "path": "system-images/android-10/default/armeabi-v7a",
@@ -2354,7 +2354,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-10-default-x86",
           "path": "system-images/android-10/default/x86",
@@ -2394,7 +2394,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-10-google_apis-armeabi-v7a",
           "path": "system-images/android-10/google_apis/armeabi-v7a",
@@ -2435,7 +2435,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-10-google_apis-x86",
           "path": "system-images/android-10/google_apis/x86",
@@ -2473,7 +2473,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-14-default-armeabi-v7a",
           "path": "system-images/android-14/default/armeabi-v7a",
@@ -2515,7 +2515,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-15-default-armeabi-v7a",
           "path": "system-images/android-15/default/armeabi-v7a",
@@ -2553,7 +2553,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-15-default-x86",
           "path": "system-images/android-15/default/x86",
@@ -2593,7 +2593,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-15-google_apis-armeabi-v7a",
           "path": "system-images/android-15/google_apis/armeabi-v7a",
@@ -2634,7 +2634,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-15-google_apis-x86",
           "path": "system-images/android-15/google_apis/x86",
@@ -2679,7 +2679,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-16-default-armeabi-v7a",
           "path": "system-images/android-16/default/armeabi-v7a",
@@ -2710,7 +2710,7 @@
             }
           ],
           "displayName": "MIPS System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "mips-android-sysimage-license",
           "name": "system-image-16-default-mips",
           "path": "system-images/android-16/default/mips",
@@ -2748,7 +2748,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-16-default-x86",
           "path": "system-images/android-16/default/x86",
@@ -2788,7 +2788,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-16-google_apis-armeabi-v7a",
           "path": "system-images/android-16/google_apis/armeabi-v7a",
@@ -2829,7 +2829,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-16-google_apis-x86",
           "path": "system-images/android-16/google_apis/x86",
@@ -2874,7 +2874,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-17-default-armeabi-v7a",
           "path": "system-images/android-17/default/armeabi-v7a",
@@ -2905,7 +2905,7 @@
             }
           ],
           "displayName": "MIPS System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "mips-android-sysimage-license",
           "name": "system-image-17-default-mips",
           "path": "system-images/android-17/default/mips",
@@ -2943,7 +2943,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-17-default-x86",
           "path": "system-images/android-17/default/x86",
@@ -2986,7 +2986,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-17-google_apis-armeabi-v7a",
           "path": "system-images/android-17/google_apis/armeabi-v7a",
@@ -3027,7 +3027,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-17-google_apis-x86",
           "path": "system-images/android-17/google_apis/x86",
@@ -3072,7 +3072,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-18-default-armeabi-v7a",
           "path": "system-images/android-18/default/armeabi-v7a",
@@ -3110,7 +3110,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-18-default-x86",
           "path": "system-images/android-18/default/x86",
@@ -3150,7 +3150,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-18-google_apis-armeabi-v7a",
           "path": "system-images/android-18/google_apis/armeabi-v7a",
@@ -3191,7 +3191,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-18-google_apis-x86",
           "path": "system-images/android-18/google_apis/x86",
@@ -3236,7 +3236,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-19-default-armeabi-v7a",
           "path": "system-images/android-19/default/armeabi-v7a",
@@ -3274,7 +3274,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-19-default-x86",
           "path": "system-images/android-19/default/x86",
@@ -3314,7 +3314,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-19-google_apis-armeabi-v7a",
           "path": "system-images/android-19/google_apis/armeabi-v7a",
@@ -3355,7 +3355,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-19-google_apis-x86",
           "path": "system-images/android-19/google_apis/x86",
@@ -3393,7 +3393,7 @@
             }
           ],
           "displayName": "Android TV ARM EABI v7a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-21-android-tv-armeabi-v7a",
           "path": "system-images/android-21/android-tv/armeabi-v7a",
@@ -3423,7 +3423,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-21-android-tv-x86",
           "path": "system-images/android-21/android-tv/x86",
@@ -3455,7 +3455,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-21-default-arm64-v8a",
           "path": "system-images/android-21/default/arm64-v8a",
@@ -3493,7 +3493,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-21-default-armeabi-v7a",
           "path": "system-images/android-21/default/armeabi-v7a",
@@ -3531,7 +3531,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-21-default-x86",
           "path": "system-images/android-21/default/x86",
@@ -3569,7 +3569,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-21-default-x86_64",
           "path": "system-images/android-21/default/x86_64",
@@ -3602,7 +3602,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-arm64-v8a",
           "path": "system-images/android-21/google_apis/arm64-v8a",
@@ -3643,7 +3643,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-armeabi-v7a",
           "path": "system-images/android-21/google_apis/armeabi-v7a",
@@ -3684,7 +3684,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-x86",
           "path": "system-images/android-21/google_apis/x86",
@@ -3725,7 +3725,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-x86_64",
           "path": "system-images/android-21/google_apis/x86_64",
@@ -3763,7 +3763,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-22-android-tv-x86",
           "path": "system-images/android-22/android-tv/x86",
@@ -3795,7 +3795,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-22-default-arm64-v8a",
           "path": "system-images/android-22/default/arm64-v8a",
@@ -3833,7 +3833,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-22-default-armeabi-v7a",
           "path": "system-images/android-22/default/armeabi-v7a",
@@ -3871,7 +3871,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-22-default-x86",
           "path": "system-images/android-22/default/x86",
@@ -3909,7 +3909,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-22-default-x86_64",
           "path": "system-images/android-22/default/x86_64",
@@ -3942,7 +3942,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-arm64-v8a",
           "path": "system-images/android-22/google_apis/arm64-v8a",
@@ -3983,7 +3983,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-armeabi-v7a",
           "path": "system-images/android-22/google_apis/armeabi-v7a",
@@ -4024,7 +4024,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-x86",
           "path": "system-images/android-22/google_apis/x86",
@@ -4065,7 +4065,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-x86_64",
           "path": "system-images/android-22/google_apis/x86_64",
@@ -4103,7 +4103,7 @@
             }
           ],
           "displayName": "Android TV ARM EABI v7a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-23-android-tv-armeabi-v7a",
           "path": "system-images/android-23/android-tv/armeabi-v7a",
@@ -4140,7 +4140,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-23-android-tv-x86",
           "path": "system-images/android-23/android-tv/x86",
@@ -4172,7 +4172,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-23-default-arm64-v8a",
           "path": "system-images/android-23/default/arm64-v8a",
@@ -4210,7 +4210,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-23-default-armeabi-v7a",
           "path": "system-images/android-23/default/armeabi-v7a",
@@ -4248,7 +4248,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-23-default-x86",
           "path": "system-images/android-23/default/x86",
@@ -4286,7 +4286,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-23-default-x86_64",
           "path": "system-images/android-23/default/x86_64",
@@ -4319,7 +4319,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-arm64-v8a",
           "path": "system-images/android-23/google_apis/arm64-v8a",
@@ -4360,7 +4360,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-armeabi-v7a",
           "path": "system-images/android-23/google_apis/armeabi-v7a",
@@ -4401,7 +4401,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-x86",
           "path": "system-images/android-23/google_apis/x86",
@@ -4442,7 +4442,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-x86_64",
           "path": "system-images/android-23/google_apis/x86_64",
@@ -4487,7 +4487,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-24-android-tv-x86",
           "path": "system-images/android-24/android-tv/x86",
@@ -4519,7 +4519,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-24-default-arm64-v8a",
           "path": "system-images/android-24/default/arm64-v8a",
@@ -4557,7 +4557,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-24-default-armeabi-v7a",
           "path": "system-images/android-24/default/armeabi-v7a",
@@ -4595,7 +4595,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-24-default-x86",
           "path": "system-images/android-24/default/x86",
@@ -4633,7 +4633,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-24-default-x86_64",
           "path": "system-images/android-24/default/x86_64",
@@ -4673,7 +4673,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-arm64-v8a",
           "path": "system-images/android-24/google_apis/arm64-v8a",
@@ -4714,7 +4714,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-x86",
           "path": "system-images/android-24/google_apis/x86",
@@ -4755,7 +4755,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-x86_64",
           "path": "system-images/android-24/google_apis/x86_64",
@@ -4798,7 +4798,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis_playstore-x86",
           "path": "system-images/android-24/google_apis_playstore/x86",
@@ -4843,7 +4843,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-25-android-tv-x86",
           "path": "system-images/android-25/android-tv/x86",
@@ -4882,7 +4882,7 @@
             }
           },
           "displayName": "Android Wear ARM EABI v7a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-25-android-wear-armeabi-v7a",
           "path": "system-images/android-25/android-wear/armeabi-v7a",
@@ -4919,7 +4919,7 @@
             }
           },
           "displayName": "Android Wear Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-25-android-wear-x86",
           "path": "system-images/android-25/android-wear/x86",
@@ -4951,7 +4951,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-25-default-arm64-v8a",
           "path": "system-images/android-25/default/arm64-v8a",
@@ -4989,7 +4989,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-25-default-x86",
           "path": "system-images/android-25/default/x86",
@@ -5027,7 +5027,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-25-default-x86_64",
           "path": "system-images/android-25/default/x86_64",
@@ -5060,7 +5060,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-arm64-v8a",
           "path": "system-images/android-25/google_apis/arm64-v8a",
@@ -5101,7 +5101,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-armeabi-v7a",
           "path": "system-images/android-25/google_apis/armeabi-v7a",
@@ -5142,7 +5142,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-x86",
           "path": "system-images/android-25/google_apis/x86",
@@ -5183,7 +5183,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-x86_64",
           "path": "system-images/android-25/google_apis/x86_64",
@@ -5226,7 +5226,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis_playstore-x86",
           "path": "system-images/android-25/google_apis_playstore/x86",
@@ -5286,7 +5286,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-preview-license",
           "name": "system-image-26-android-tv-x86",
           "path": "system-images/android-26/android-tv/x86",
@@ -5325,7 +5325,7 @@
             }
           },
           "displayName": "Android Wear Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-26-android-wear-x86",
           "path": "system-images/android-26/android-wear/x86",
@@ -5369,7 +5369,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-26-default-arm64-v8a",
           "path": "system-images/android-26/default/arm64-v8a",
@@ -5406,7 +5406,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-26-default-x86",
           "path": "system-images/android-26/default/x86",
@@ -5443,7 +5443,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-26-default-x86_64",
           "path": "system-images/android-26/default/x86_64",
@@ -5487,7 +5487,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-arm64-v8a",
           "path": "system-images/android-26/google_apis/arm64-v8a",
@@ -5543,7 +5543,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-x86",
           "path": "system-images/android-26/google_apis/x86",
@@ -5599,7 +5599,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-x86_64",
           "path": "system-images/android-26/google_apis/x86_64",
@@ -5657,7 +5657,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-preview-license",
           "name": "system-image-26-google_apis_playstore-x86",
           "path": "system-images/android-26/google_apis_playstore/x86",
@@ -5702,7 +5702,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-preview-license",
           "name": "system-image-27-android-tv-x86",
           "path": "system-images/android-27/android-tv/x86",
@@ -5746,7 +5746,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-27-default-arm64-v8a",
           "path": "system-images/android-27/default/arm64-v8a",
@@ -5783,7 +5783,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-27-default-x86",
           "path": "system-images/android-27/default/x86",
@@ -5820,7 +5820,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-27-default-x86_64",
           "path": "system-images/android-27/default/x86_64",
@@ -5864,7 +5864,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis-arm64-v8a",
           "path": "system-images/android-27/google_apis/arm64-v8a",
@@ -5920,7 +5920,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis-x86",
           "path": "system-images/android-27/google_apis/x86",
@@ -5978,7 +5978,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis_playstore-x86",
           "path": "system-images/android-27/google_apis_playstore/x86",
@@ -6023,7 +6023,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-android-tv-x86",
           "path": "system-images/android-28/android-tv/x86",
@@ -6062,7 +6062,7 @@
             }
           },
           "displayName": "Wear OS Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-28-android-wear-x86",
           "path": "system-images/android-28/android-wear/x86",
@@ -6106,7 +6106,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-28-default-arm64-v8a",
           "path": "system-images/android-28/default/arm64-v8a",
@@ -6136,7 +6136,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-default-x86",
           "path": "system-images/android-28/default/x86",
@@ -6166,7 +6166,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-default-x86_64",
           "path": "system-images/android-28/default/x86_64",
@@ -6210,7 +6210,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis-arm64-v8a",
           "path": "system-images/android-28/google_apis/arm64-v8a",
@@ -6266,7 +6266,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-28-google_apis-x86",
           "path": "system-images/android-28/google_apis/x86",
@@ -6322,7 +6322,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis-x86_64",
           "path": "system-images/android-28/google_apis/x86_64",
@@ -6370,7 +6370,7 @@
             }
           },
           "displayName": "Google ARM64-V8a Play ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-28-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-28/google_apis_playstore/arm64-v8a",
@@ -6426,7 +6426,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis_playstore-x86",
           "path": "system-images/android-28/google_apis_playstore/x86",
@@ -6482,7 +6482,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis_playstore-x86_64",
           "path": "system-images/android-28/google_apis_playstore/x86_64",
@@ -6542,7 +6542,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-preview-license",
           "name": "system-image-29-android-tv-x86",
           "path": "system-images/android-29/android-tv/x86",
@@ -6574,7 +6574,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-29-default-arm64-v8a",
           "path": "system-images/android-29/default/arm64-v8a",
@@ -6628,7 +6628,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-29-default-x86",
           "path": "system-images/android-29/default/x86",
@@ -6682,7 +6682,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-29-default-x86_64",
           "path": "system-images/android-29/default/x86_64",
@@ -6726,7 +6726,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-29-google_apis-arm64-v8a",
           "path": "system-images/android-29/google_apis/arm64-v8a",
@@ -6772,7 +6772,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis-x86",
           "path": "system-images/android-29/google_apis/x86",
@@ -6818,7 +6818,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis-x86_64",
           "path": "system-images/android-29/google_apis/x86_64",
@@ -6872,7 +6872,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-29-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-29/google_apis_playstore/arm64-v8a",
@@ -6940,7 +6940,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis_playstore-x86",
           "path": "system-images/android-29/google_apis_playstore/x86",
@@ -7008,7 +7008,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis_playstore-x86_64",
           "path": "system-images/android-29/google_apis_playstore/x86_64",
@@ -7068,7 +7068,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-preview-license",
           "name": "system-image-30-android-tv-x86",
           "path": "system-images/android-30/android-tv/x86",
@@ -7107,7 +7107,7 @@
             }
           },
           "displayName": "Wear OS 3 ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-30-android-wear-arm64-v8a",
           "path": "system-images/android-30/android-wear/arm64-v8a",
@@ -7144,7 +7144,7 @@
             }
           },
           "displayName": "Wear OS 3 Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-30-android-wear-x86",
           "path": "system-images/android-30/android-wear/x86",
@@ -7176,7 +7176,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-30-default-arm64-v8a",
           "path": "system-images/android-30/default/arm64-v8a",
@@ -7218,7 +7218,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-30-default-x86_64",
           "path": "system-images/android-30/default/x86_64",
@@ -7262,7 +7262,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis-arm64-v8a",
           "path": "system-images/android-30/google_apis/arm64-v8a",
@@ -7318,7 +7318,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-30-google_apis-x86",
           "path": "system-images/android-30/google_apis/x86",
@@ -7374,7 +7374,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-30-google_apis-x86_64",
           "path": "system-images/android-30/google_apis/x86_64",
@@ -7428,7 +7428,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-30/google_apis_playstore/arm64-v8a",
@@ -7496,7 +7496,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-30-google_apis_playstore-x86",
           "path": "system-images/android-30/google_apis_playstore/x86",
@@ -7564,7 +7564,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis_playstore-x86_64",
           "path": "system-images/android-30/google_apis_playstore/x86_64",
@@ -7624,7 +7624,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-31-android-tv-arm64-v8a",
           "path": "system-images/android-31/android-tv/arm64-v8a",
@@ -7676,7 +7676,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-31-android-tv-x86",
           "path": "system-images/android-31/android-tv/x86",
@@ -7720,7 +7720,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-31-default-arm64-v8a",
           "path": "system-images/android-31/default/arm64-v8a",
@@ -7762,7 +7762,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-31-default-x86_64",
           "path": "system-images/android-31/default/x86_64",
@@ -7816,7 +7816,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis-arm64-v8a",
           "path": "system-images/android-31/google_apis/arm64-v8a",
@@ -7872,7 +7872,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-preview-license",
           "name": "system-image-31-google_apis-x86_64",
           "path": "system-images/android-31/google_apis/x86_64",
@@ -7936,7 +7936,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-31/google_apis_playstore/arm64-v8a",
@@ -7992,7 +7992,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis_playstore-x86_64",
           "path": "system-images/android-31/google_apis_playstore/x86_64",
@@ -8042,7 +8042,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-32-default-arm64-v8a",
           "path": "system-images/android-32/default/arm64-v8a",
@@ -8084,7 +8084,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-32-default-x86_64",
           "path": "system-images/android-32/default/x86_64",
@@ -8138,7 +8138,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-32-google_apis-arm64-v8a",
           "path": "system-images/android-32/google_apis/arm64-v8a",
@@ -8194,7 +8194,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-google_apis-x86_64",
           "path": "system-images/android-32/google_apis/x86_64",
@@ -8258,7 +8258,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-32-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-32/google_apis_playstore/arm64-v8a",
@@ -8326,7 +8326,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-google_apis_playstore-x86_64",
           "path": "system-images/android-32/google_apis_playstore/x86_64",
@@ -8386,7 +8386,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-33-android-tv-arm64-v8a",
           "path": "system-images/android-33/android-tv/arm64-v8a",
@@ -8438,7 +8438,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-33-android-tv-x86",
           "path": "system-images/android-33/android-tv/x86",
@@ -8464,9 +8464,9 @@
           "archives": [
             {
               "os": "all",
-              "sha1": "949a8b23b3abb217ad2f710bbffe58d4b81dd8db",
-              "size": 1063091901,
-              "url": "https://dl.google.com/android/repository/sys-img/android-wear/arm64-v8a-33_r03.zip"
+              "sha1": "9ef3b7a4fd76e7633e4b0616e535d9c5806140ce",
+              "size": 1063145250,
+              "url": "https://dl.google.com/android/repository/sys-img/android-wear/arm64-v8a-33_r04.zip"
             }
           ],
           "dependencies": {
@@ -8477,8 +8477,8 @@
             }
           },
           "displayName": "Wear OS 4 ARM 64 v8a System Image",
-          "last-available-day": 19954,
-          "license": "android-sdk-preview-license",
+          "last-available-day": 20044,
+          "license": "android-sdk-license",
           "name": "system-image-33-android-wear-arm64-v8a",
           "path": "system-images/android-33/android-wear/arm64-v8a",
           "revision": "33-android-wear-arm64-v8a",
@@ -8501,9 +8501,9 @@
           "archives": [
             {
               "os": "all",
-              "sha1": "94de5073c7078126614d8b7510aa4adde4327dd5",
-              "size": 1100218729,
-              "url": "https://dl.google.com/android/repository/sys-img/android-wear/x86_64-33_r03.zip"
+              "sha1": "250b8682cc0a4430c8963f2927a097296856fe22",
+              "size": 1100277497,
+              "url": "https://dl.google.com/android/repository/sys-img/android-wear/x86_64-33_r04.zip"
             }
           ],
           "dependencies": {
@@ -8514,8 +8514,8 @@
             }
           },
           "displayName": "Wear OS 4 Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
-          "license": "android-sdk-preview-license",
+          "last-available-day": 20044,
+          "license": "android-sdk-license",
           "name": "system-image-33-android-wear-x86_64",
           "path": "system-images/android-33/android-wear/x86_64",
           "revision": "33-android-wear-x86_64",
@@ -8558,7 +8558,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-33-default-arm64-v8a",
           "path": "system-images/android-33/default/arm64-v8a",
@@ -8600,7 +8600,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-33-default-x86_64",
           "path": "system-images/android-33/default/x86_64",
@@ -8626,9 +8626,9 @@
           "archives": [
             {
               "os": "all",
-              "sha1": "8143bc8b517db20f1f34dd5d93a021b131d73720",
-              "size": 1751160645,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-33_r16.zip"
+              "sha1": "47516ccb88230c42965940a929f51053562ee351",
+              "size": 1761582980,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-33_r17.zip"
             }
           ],
           "dependencies": {
@@ -8654,13 +8654,13 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33-google_apis-arm64-v8a",
           "path": "system-images/android-33/google_apis/arm64-v8a",
           "revision": "33-google_apis-arm64-v8a",
           "revision-details": {
-            "major:0": "16"
+            "major:0": "17"
           },
           "type-details": {
             "abi:3": "arm64-v8a",
@@ -8682,9 +8682,9 @@
           "archives": [
             {
               "os": "all",
-              "sha1": "a18ba5146f8a10e6f3c1d45df4a8d22c68306ee3",
-              "size": 1697603005,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-33_r16.zip"
+              "sha1": "2b96f5bd5c79bfe1cc645e70b3e630b5755d9711",
+              "size": 1707857511,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-33_r17.zip"
             }
           ],
           "dependencies": {
@@ -8710,13 +8710,13 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-33-google_apis-x86_64",
           "path": "system-images/android-33/google_apis/x86_64",
           "revision": "33-google_apis-x86_64",
           "revision-details": {
-            "major:0": "16"
+            "major:0": "17"
           },
           "type-details": {
             "abi:3": "x86_64",
@@ -8738,17 +8738,23 @@
       "google_apis_playstore": {
         "arm64-v8a": {
           "archives": [
+            {
+              "os": "all",
+              "sha1": "e6adbdead6a9282fdb2bd471691bb13c9208dfdd",
+              "size": 1712020800,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-33-ext5_r02.zip"
+            },
             {
               "os": "macosx",
-              "sha1": "51169278b759ce1f347a235497729bf5b558ecb2",
-              "size": 1475820733,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-33_r01-darwin_ext05.zip"
+              "sha1": "26e68d896f560d9abfa293dd7499bc020d3b38ba",
+              "size": 1474557980,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-33_r01-darwin.zip"
             },
             {
               "os": "linux",
-              "sha1": "51169278b759ce1f347a235497729bf5b558ecb2",
-              "size": 1475820733,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-33_r01-linux_ext05.zip"
+              "sha1": "26e68d896f560d9abfa293dd7499bc020d3b38ba",
+              "size": 1474557980,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-33_r01-linux.zip"
             }
           ],
           "dependencies": {
@@ -8774,13 +8780,13 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-33/google_apis_playstore/arm64-v8a",
           "revision": "33-google_apis_playstore-arm64-v8a",
           "revision-details": {
-            "major:0": "7"
+            "major:0": "9"
           },
           "type-details": {
             "abi:3": "arm64-v8a",
@@ -8802,9 +8808,9 @@
           "archives": [
             {
               "os": "all",
-              "sha1": "e80584a2c9f8ba863a3fa961efc6d8866650f2eb",
-              "size": 1479931636,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-33_r01_ext05.zip"
+              "sha1": "b74ad29a35dab4ac19e9b2a5cf3ccd0d1952b97d",
+              "size": 1668794037,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-33-ext5_r02.zip"
             }
           ],
           "dependencies": {
@@ -8830,13 +8836,13 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-33-google_apis_playstore-x86_64",
           "path": "system-images/android-33/google_apis_playstore/x86_64",
           "revision": "33-google_apis_playstore-x86_64",
           "revision-details": {
-            "major:0": "7"
+            "major:0": "9"
           },
           "type-details": {
             "abi:3": "x86_64",
@@ -8890,7 +8896,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-34-android-tv-arm64-v8a",
           "path": "system-images/android-34/android-tv/arm64-v8a",
@@ -8942,7 +8948,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-34-android-tv-x86",
           "path": "system-images/android-34/android-tv/x86",
@@ -8968,13 +8974,13 @@
           "archives": [
             {
               "os": "all",
-              "sha1": "29a733a9e6d89a70f26dabff7525edc657be6b07",
-              "size": 1215167945,
+              "sha1": "0352eee45f1e738b10a64b547a1f51d6d3baee42",
+              "size": 1215167643,
               "url": "https://dl.google.com/android/repository/sys-img/android-wear/arm64-v8a-34_r01.zip"
             }
           ],
           "displayName": "Wear OS 5 ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-34-android-wear-arm64-v8a",
           "path": "system-images/android-34/android-wear/arm64-v8a",
@@ -8998,13 +9004,13 @@
           "archives": [
             {
               "os": "all",
-              "sha1": "851c223ddf735d692d3cca96fdffa4c1f7ca4316",
-              "size": 1209506837,
+              "sha1": "9062ebd4ea15d324c2ae14d0e938d7a768f3e190",
+              "size": 1209508768,
               "url": "https://dl.google.com/android/repository/sys-img/android-wear/x86_64-34_r01.zip"
             }
           ],
           "displayName": "Wear OS 5 Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-34-android-wear-x86_64",
           "path": "system-images/android-34/android-wear/x86_64",
@@ -9048,7 +9054,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-34-default-arm64-v8a",
           "path": "system-images/android-34/default/arm64-v8a",
@@ -9090,7 +9096,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-34-default-x86_64",
           "path": "system-images/android-34/default/x86_64",
@@ -9144,7 +9150,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34-google_apis-arm64-v8a",
           "path": "system-images/android-34/google_apis/arm64-v8a",
@@ -9200,7 +9206,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-34-google_apis-x86_64",
           "path": "system-images/android-34/google_apis/x86_64",
@@ -9270,7 +9276,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-34-ext12/google_apis_playstore/arm64-v8a",
@@ -9327,7 +9333,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-34-google_apis_playstore-x86_64",
           "path": "system-images/android-34-ext12/google_apis_playstore/x86_64",
@@ -9355,24 +9361,86 @@
       }
     },
     "35": {
+      "default": {
+        "arm64-v8a": {
+          "archives": [
+            {
+              "os": "all",
+              "sha1": "2026a06409db630b56711afdbffb457c1dbaed49",
+              "size": 769099654,
+              "url": "https://dl.google.com/android/repository/sys-img/android/arm64-v8a-35_r02.zip"
+            }
+          ],
+          "displayName": "ARM 64 v8a System Image",
+          "last-available-day": 20044,
+          "license": "android-sdk-license",
+          "name": "system-image-35-default-arm64-v8a",
+          "path": "system-images/android-35/default/arm64-v8a",
+          "revision": "35-default-arm64-v8a",
+          "revision-details": {
+            "major:0": "2"
+          },
+          "type-details": {
+            "abi:2": "arm64-v8a",
+            "api-level:0": "35",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "tag:1": {
+              "display:1": "Default Android System Image",
+              "id:0": "default"
+            }
+          }
+        },
+        "x86_64": {
+          "archives": [
+            {
+              "os": "all",
+              "sha1": "2d857d170c0d1b827149565da34b3383e5306f7f",
+              "size": 782404023,
+              "url": "https://dl.google.com/android/repository/sys-img/android/x86_64-35_r02.zip"
+            }
+          ],
+          "displayName": "Intel x86_64 Atom System Image",
+          "last-available-day": 20044,
+          "license": "android-sdk-license",
+          "name": "system-image-35-default-x86_64",
+          "path": "system-images/android-35/default/x86_64",
+          "revision": "35-default-x86_64",
+          "revision-details": {
+            "major:0": "2"
+          },
+          "type-details": {
+            "abi:2": "x86_64",
+            "api-level:0": "35",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "tag:1": {
+              "display:1": "Default Android System Image",
+              "id:0": "default"
+            }
+          }
+        }
+      },
       "google_apis": {
         "arm64-v8a": {
           "archives": [
             {
               "os": "all",
-              "sha1": "4bb0111ce3e386f40337c652c0230524d97a05ae",
-              "size": 1766503283,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-35_r07.zip"
+              "sha1": "50b337d09eff0540022d24e5097f6df29407e7c1",
+              "size": 1776920399,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-35_r08.zip"
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-google_apis-arm64-v8a",
           "path": "system-images/android-35/google_apis/arm64-v8a",
           "revision": "35-google_apis-arm64-v8a",
           "revision-details": {
-            "major:0": "7"
+            "major:0": "8"
           },
           "type-details": {
             "abi:3": "arm64-v8a",
@@ -9394,19 +9462,19 @@
           "archives": [
             {
               "os": "all",
-              "sha1": "febd4186e0d234d60fecd50a37aaabf07bac6605",
-              "size": 1689421014,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-35_r07.zip"
+              "sha1": "d79169884cabc6680cb29d32c2112ad46c858c1b",
+              "size": 1736662833,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-35_r08.zip"
             }
           ],
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-35-google_apis-x86_64",
           "path": "system-images/android-35/google_apis/x86_64",
           "revision": "35-google_apis-x86_64",
           "revision-details": {
-            "major:0": "7"
+            "major:0": "8"
           },
           "type-details": {
             "abi:3": "x86_64",
@@ -9430,19 +9498,19 @@
           "archives": [
             {
               "os": "all",
-              "sha1": "ecb2b9dbedda0e8aca02b23bc069c462499731ce",
-              "size": 1776691122,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-35_r07.zip"
+              "sha1": "595117128cc21ab3166589577cf3e475b71324a5",
+              "size": 1787155551,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-35_r08.zip"
             }
           ],
-          "displayName": "Google Play Experimental 16k Page Size ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "displayName": "Google Play ARM 64 v8a System Image",
+          "last-available-day": 20044,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-google_apis_playstore-arm64-v8a",
-          "path": "system-images/android-35/google_apis_playstore_ps16k/arm64-v8a",
+          "path": "system-images/android-35/google_apis_playstore/arm64-v8a",
           "revision": "35-google_apis_playstore-arm64-v8a",
           "revision-details": {
-            "major:0": "3"
+            "major:0": "8"
           },
           "type-details": {
             "abi:3": "arm64-v8a",
@@ -9451,7 +9519,7 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": "Google APIs PlayStore",
+              "display:1": "Google Play",
               "id:0": "google_apis_playstore"
             },
             "vendor:2": {
@@ -9464,19 +9532,19 @@
           "archives": [
             {
               "os": "all",
-              "sha1": "b06db9ec697e40e2acd301653ff76bb6b2abe1d8",
-              "size": 1714146193,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-35_r07.zip"
+              "sha1": "e19acb15b1bec2a605bc9138d131f8bad6cdcdfb",
+              "size": 1760942015,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-35_r08.zip"
             }
           ],
-          "displayName": "Google Play Experimental 16k Page Size Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "displayName": "Google Play Intel x86_64 Atom System Image",
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-35-google_apis_playstore-x86_64",
-          "path": "system-images/android-35/google_apis_playstore_ps16k/x86_64",
+          "path": "system-images/android-35/google_apis_playstore/x86_64",
           "revision": "35-google_apis_playstore-x86_64",
           "revision-details": {
-            "major:0": "3"
+            "major:0": "8"
           },
           "type-details": {
             "abi:3": "x86_64",
@@ -9485,7 +9553,7 @@
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:1": {
-              "display:1": "Google APIs PlayStore",
+              "display:1": "Google Play",
               "id:0": "google_apis_playstore"
             },
             "vendor:2": {
@@ -9500,19 +9568,19 @@
           "archives": [
             {
               "os": "all",
-              "sha1": "bcb011c34aa3ae9f198b5adf728430d5c0cafc25",
-              "size": 1522862879,
-              "url": "https://dl.google.com/android/repository/sys-img/page_size_16kb/arm64-v8a-ps16k-35_r03.zip"
+              "sha1": "66982460c4c50e5fd9d99554e383ab85894b306c",
+              "size": 1588344212,
+              "url": "https://dl.google.com/android/repository/sys-img/page_size_16kb/arm64-v8a-playstore-ps16k-35_r04.zip"
             }
           ],
-          "displayName": "Pre-Release 16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "displayName": "Pre-Release 16 KB Page Size Google Play ARM 64 v8a System Image",
+          "last-available-day": 20044,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-page_size_16kb-arm64-v8a",
-          "path": "system-images/android-35/google_apis_ps16k/arm64-v8a",
+          "path": "system-images/android-35/google_apis_playstore_ps16k/arm64-v8a",
           "revision": "35-page_size_16kb-arm64-v8a",
           "revision-details": {
-            "major:0": "3"
+            "major:0": "4"
           },
           "type-details": {
             "abi:3": "arm64-v8a",
@@ -9534,19 +9602,19 @@
           "archives": [
             {
               "os": "all",
-              "sha1": "e5ba89f23ee36ec6c46bd06df332ab876f123b13",
-              "size": 1444723260,
-              "url": "https://dl.google.com/android/repository/sys-img/page_size_16kb/x86_64-ps16k-35_r03.zip"
+              "sha1": "e55983d82ca960439cbec45303eae6242171ad76",
+              "size": 1507200471,
+              "url": "https://dl.google.com/android/repository/sys-img/page_size_16kb/x86_64-playstore-ps16k-35_r04.zip"
             }
           ],
-          "displayName": "Pre-Release 16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "displayName": "Pre-Release 16 KB Page Size Google Play ARM Intel x86_64 Atom System Image",
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-35-page_size_16kb-x86_64",
-          "path": "system-images/android-35/google_apis_ps16k/x86_64",
+          "path": "system-images/android-35/google_apis_playstore_ps16k/x86_64",
           "revision": "35-page_size_16kb-x86_64",
           "revision-details": {
-            "major:0": "3"
+            "major:0": "4"
           },
           "type-details": {
             "abi:3": "x86_64",
@@ -9590,7 +9658,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-TiramisuPrivacySandbox-google_apis-arm64-v8a",
           "path": "system-images/android-TiramisuPrivacySandbox/google_apis/arm64-v8a",
@@ -9637,7 +9705,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-license",
           "name": "system-image-TiramisuPrivacySandbox-google_apis-x86_64",
           "path": "system-images/android-TiramisuPrivacySandbox/google_apis/x86_64",
@@ -9702,7 +9770,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-TiramisuPrivacySandbox-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-TiramisuPrivacySandbox/google_apis_playstore/arm64-v8a",
@@ -9759,7 +9827,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-preview-license",
           "name": "system-image-TiramisuPrivacySandbox-google_apis_playstore-x86_64",
           "path": "system-images/android-TiramisuPrivacySandbox/google_apis_playstore/x86_64",
@@ -10046,7 +10114,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-UpsideDownCakePrivacySandbox-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-UpsideDownCakePrivacySandbox/google_apis_playstore/arm64-v8a",
@@ -10103,7 +10171,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20044,
           "license": "android-sdk-preview-license",
           "name": "system-image-UpsideDownCakePrivacySandbox-google_apis_playstore-x86_64",
           "path": "system-images/android-UpsideDownCakePrivacySandbox/google_apis_playstore/x86_64",
@@ -10142,7 +10210,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20010,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-VanillaIceCream-google_apis-arm64-v8a",
           "path": "system-images/android-VanillaIceCream/google_apis/arm64-v8a",
@@ -10178,7 +10246,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20010,
           "license": "android-sdk-license",
           "name": "system-image-VanillaIceCream-google_apis-x86_64",
           "path": "system-images/android-VanillaIceCream/google_apis/x86_64",
@@ -10216,7 +10284,7 @@
             }
           ],
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20010,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-VanillaIceCream-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-VanillaIceCream/google_apis_playstore/arm64-v8a",
@@ -10252,7 +10320,7 @@
             }
           ],
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20010,
           "license": "android-sdk-license",
           "name": "system-image-VanillaIceCream-google_apis_playstore-x86_64",
           "path": "system-images/android-VanillaIceCream/google_apis_playstore/x86_64",
@@ -10290,7 +10358,7 @@
             }
           ],
           "displayName": "Pre-Release 16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20010,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-VanillaIceCream-page_size_16kb-arm64-v8a",
           "path": "system-images/android-VanillaIceCream/google_apis_ps16k/arm64-v8a",
@@ -10325,7 +10393,7 @@
             }
           ],
           "displayName": "Pre-Release 16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
+          "last-available-day": 20010,
           "license": "android-sdk-license",
           "name": "system-image-VanillaIceCream-page_size_16kb-x86_64",
           "path": "system-images/android-VanillaIceCream/google_apis_ps16k/x86_64",
@@ -10410,7 +10478,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 17",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -10456,7 +10524,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 18.0.1",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -10502,7 +10570,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 18.1",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -10548,7 +10616,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 18.1.1",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -10594,7 +10662,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -10640,7 +10708,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19.0.1",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -10686,7 +10754,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19.0.2",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -10732,7 +10800,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19.0.3",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -10778,7 +10846,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19.1",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/19.1.0",
@@ -10823,7 +10891,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 20",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/20.0.0",
@@ -10868,7 +10936,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -10914,7 +10982,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.0.1",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -10960,7 +11028,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.0.2",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -11006,7 +11074,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.1",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -11052,7 +11120,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.1.1",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -11098,7 +11166,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.1.2",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/21.1.2",
@@ -11143,7 +11211,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 22",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -11189,7 +11257,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 22.0.1",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/22.0.1",
@@ -11234,7 +11302,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 23",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -11280,7 +11348,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 23.0.1",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.1",
@@ -11325,7 +11393,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 23.0.2",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.2",
@@ -11370,7 +11438,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 23.0.3",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.3",
@@ -11415,7 +11483,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 24",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.0",
@@ -11460,7 +11528,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 24.0.1",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.1",
@@ -11505,7 +11573,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 24.0.2",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.2",
@@ -11550,7 +11618,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 24.0.3",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.3",
@@ -11595,7 +11663,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 25",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.0",
@@ -11640,7 +11708,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 25.0.1",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.1",
@@ -11685,7 +11753,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 25.0.2",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.2",
@@ -11730,7 +11798,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 25.0.3",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.3",
@@ -11775,7 +11843,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 26",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.0",
@@ -11820,7 +11888,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 26.0.1",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.1",
@@ -11865,7 +11933,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 26.0.2",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.2",
@@ -11910,7 +11978,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 26.0.3",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.3",
@@ -11955,7 +12023,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 27",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.0",
@@ -12000,7 +12068,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 27.0.1",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.1",
@@ -12045,7 +12113,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 27.0.2",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.2",
@@ -12090,7 +12158,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 27.0.3",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.3",
@@ -12135,7 +12203,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.0",
@@ -12180,7 +12248,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28-rc1",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -12227,7 +12295,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28-rc2",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -12274,7 +12342,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28.0.1",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.1",
@@ -12319,7 +12387,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28.0.2",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.2",
@@ -12364,7 +12432,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28.0.3",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.3",
@@ -12409,7 +12477,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.0",
@@ -12454,7 +12522,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29-rc1",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -12501,7 +12569,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29-rc2",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -12548,7 +12616,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29-rc3",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -12595,7 +12663,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29.0.1",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.1",
@@ -12640,7 +12708,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29.0.2",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.2",
@@ -12685,7 +12753,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29.0.3",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.3",
@@ -12730,7 +12798,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 30",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.0",
@@ -12775,7 +12843,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 30.0.1",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.1",
@@ -12820,7 +12888,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 30.0.2",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.2",
@@ -12865,7 +12933,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 30.0.3",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.3",
@@ -12903,7 +12971,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 31",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/31.0.0",
@@ -12941,7 +13009,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 32",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/32.0.0",
@@ -12979,7 +13047,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 32.1-rc1",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/32.1.0-rc1",
@@ -13018,7 +13086,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.0",
@@ -13056,7 +13124,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.1",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.1",
@@ -13094,7 +13162,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.2",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.2",
@@ -13132,7 +13200,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.3",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.3",
@@ -13170,7 +13238,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0",
@@ -13208,7 +13276,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc1",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc1",
@@ -13247,7 +13315,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc2",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc2",
@@ -13286,7 +13354,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc3",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc3",
@@ -13364,7 +13432,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0",
@@ -13402,7 +13470,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc1",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc1",
@@ -13441,7 +13509,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc2",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc2",
@@ -13480,7 +13548,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc3",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc3",
@@ -13519,7 +13587,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc4",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc4",
@@ -13560,7 +13628,7 @@
           }
         ],
         "displayName": "CMake 3.10.2.4988404",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.10.2.4988404",
@@ -13598,7 +13666,7 @@
           }
         ],
         "displayName": "CMake 3.18.1",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.18.1",
@@ -13636,7 +13704,7 @@
           }
         ],
         "displayName": "CMake 3.22.1",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.22.1",
@@ -13652,76 +13720,75 @@
           }
         }
       },
-      "3.6.4111459": {
+      "3.30.3": {
         "archives": [
           {
-            "os": "macosx",
-            "sha1": "c9b02d630079783c6d67cb91488b622cfcd9765c",
-            "size": 12295830,
-            "url": "https://dl.google.com/android/repository/cmake-3.6.4111459-darwin-x86_64.zip"
+            "os": "linux",
+            "sha1": "dc0d803d79b66eb7aa4b12b3056db5734ec1841f",
+            "size": 29565700,
+            "url": "https://dl.google.com/android/repository/cmake-3.30.3-linux.zip"
           },
           {
-            "os": "linux",
-            "sha1": "71c539b9c33f0943e9ad6251fea0b161c0b70782",
-            "size": 13980243,
-            "url": "https://dl.google.com/android/repository/cmake-3.6.4111459-linux-x86_64.zip"
+            "os": "macosx",
+            "sha1": "99ee0e31ad78ca5d50fa68fa203543adbe49f412",
+            "size": 41486046,
+            "url": "https://dl.google.com/android/repository/cmake-3.30.3-darwin.zip"
           },
           {
             "os": "windows",
-            "sha1": "4c4730dc3f399b2fa9ab701112d2c439368a59a5",
-            "size": 10428915,
-            "url": "https://dl.google.com/android/repository/cmake-3.6.4111459-windows-x86_64.zip"
+            "sha1": "e25190d483d169ca8522ca4e15412188183b1d02",
+            "size": 19897608,
+            "url": "https://dl.google.com/android/repository/cmake-3.30.3-windows.zip"
           }
         ],
-        "displayName": "CMake 3.6.4111459",
-        "last-available-day": 19954,
+        "displayName": "CMake 3.30.3",
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "cmake",
-        "path": "cmake/3.6.4111459",
-        "revision": "3.6.4111459",
+        "path": "cmake/3.30.3",
+        "revision": "3.30.3",
         "revision-details": {
           "major:0": "3",
-          "micro:2": "4111459",
-          "minor:1": "6"
+          "micro:2": "3",
+          "minor:1": "30"
         },
         "type-details": {
           "element-attributes": {
             "xsi:type": "ns5:genericDetailsType"
           }
         }
-      }
-    },
-    "cmdline-tools": {
-      "1.0": {
+      },
+      "3.30.4": {
         "archives": [
           {
             "os": "linux",
-            "sha1": "6ffc5bd72db2c755f9b374ed829202262a6d8aaf",
-            "size": 81680508,
-            "url": "https://dl.google.com/android/repository/commandlinetools-linux-6200805_latest.zip"
+            "sha1": "b7d4287a46737718d88611655608d567fcc07c1e",
+            "size": 29566348,
+            "url": "https://dl.google.com/android/repository/cmake-3.30.4-linux.zip"
           },
           {
             "os": "macosx",
-            "sha1": "23f803c07e392bb769507c88b23c2c7868cc7a6f",
-            "size": 81680498,
-            "url": "https://dl.google.com/android/repository/commandlinetools-mac-6200805_latest.zip"
+            "sha1": "73e4d81d4ee1917e9b56ea6f35764c1861a52c45",
+            "size": 41484902,
+            "url": "https://dl.google.com/android/repository/cmake-3.30.4-darwin.zip"
           },
           {
             "os": "windows",
-            "sha1": "a863da8763de2febeb7429e7894fb65a092609db",
-            "size": 81665410,
-            "url": "https://dl.google.com/android/repository/commandlinetools-win-6200805_latest.zip"
+            "sha1": "c4ed0e13447b94ddf548f67c6faac7e5ac878fb8",
+            "size": 19898645,
+            "url": "https://dl.google.com/android/repository/cmake-3.30.4-windows.zip"
           }
         ],
-        "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19954,
+        "displayName": "CMake 3.30.4",
+        "last-available-day": 20044,
         "license": "android-sdk-license",
-        "name": "cmdline-tools",
-        "path": "cmdline-tools/1.0",
-        "revision": "1.0",
+        "name": "cmake",
+        "path": "cmake/3.30.4",
+        "revision": "3.30.4",
         "revision-details": {
-          "major:0": "1",
-          "minor:1": "0"
+          "major:0": "3",
+          "micro:2": "4",
+          "minor:1": "30"
         },
         "type-details": {
           "element-attributes": {
@@ -13729,36 +13796,37 @@
           }
         }
       },
-      "10.0": {
+      "3.30.5": {
         "archives": [
           {
             "os": "linux",
-            "sha1": "a787f0c35d3970f2ad634f7d91a2e7bc49e2c7f5",
-            "size": 138733165,
-            "url": "https://dl.google.com/android/repository/commandlinetools-linux-9862592_latest.zip"
+            "sha1": "c999a37fa18cb3e24dc003386cffe1d86add91b5",
+            "size": 29566687,
+            "url": "https://dl.google.com/android/repository/cmake-3.30.5-linux.zip"
           },
           {
             "os": "macosx",
-            "sha1": "2a0c97c8d9b11f9a64be0a7058bcdbf1aaab9910",
-            "size": 138733149,
-            "url": "https://dl.google.com/android/repository/commandlinetools-mac-9862592_latest.zip"
+            "sha1": "3a7d78b52bdb455d9f041b1e521fc3e0dcbaef29",
+            "size": 41485176,
+            "url": "https://dl.google.com/android/repository/cmake-3.30.5-darwin.zip"
           },
           {
             "os": "windows",
-            "sha1": "5a03c5ce16f4c99ffe7bded82798b01b07a79bc0",
-            "size": 138709020,
-            "url": "https://dl.google.com/android/repository/commandlinetools-win-9862592_latest.zip"
+            "sha1": "308c94365edb2760f38eef8f745e313e36908a18",
+            "size": 19898983,
+            "url": "https://dl.google.com/android/repository/cmake-3.30.5-windows.zip"
           }
         ],
-        "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19954,
+        "displayName": "CMake 3.30.5",
+        "last-available-day": 20044,
         "license": "android-sdk-license",
-        "name": "cmdline-tools",
-        "path": "cmdline-tools/10.0",
-        "revision": "10.0",
+        "name": "cmake",
+        "path": "cmake/3.30.5",
+        "revision": "3.30.5",
         "revision-details": {
-          "major:0": "10",
-          "minor:1": "0"
+          "major:0": "3",
+          "micro:2": "5",
+          "minor:1": "30"
         },
         "type-details": {
           "element-attributes": {
@@ -13766,25 +13834,177 @@
           }
         }
       },
-      "10.0-rc04": {
+      "3.31.0": {
         "archives": [
           {
             "os": "linux",
-            "sha1": "fe41906d2ce82df4cde74fe258e0ccdb283de60a",
-            "size": 138718717,
-            "url": "https://dl.google.com/android/repository/commandlinetools-linux-9645777_latest.zip"
+            "sha1": "13b9505857aa3bbfc1d80ec6b587e3ba2d2929f3",
+            "size": 30452943,
+            "url": "https://dl.google.com/android/repository/cmake-3.31.0-linux.zip"
           },
           {
             "os": "macosx",
-            "sha1": "021540982a843ae2c9b4e0a5c2034b29681b4f70",
-            "size": 138718701,
-            "url": "https://dl.google.com/android/repository/commandlinetools-mac-9645777_latest.zip"
+            "sha1": "d20697c5eb256dff2d29d52440e9cfe0f973538f",
+            "size": 42747441,
+            "url": "https://dl.google.com/android/repository/cmake-3.31.0-darwin.zip"
           },
           {
             "os": "windows",
-            "sha1": "9c3877a2926c1e73af981964b0f4381a6d68fb21",
-            "size": 138694572,
-            "url": "https://dl.google.com/android/repository/commandlinetools-win-9645777_latest.zip"
+            "sha1": "39fa0e1898861bdef2da13f7b19ad0d0be5dac83",
+            "size": 20441934,
+            "url": "https://dl.google.com/android/repository/cmake-3.31.0-windows.zip"
+          }
+        ],
+        "displayName": "CMake 3.31.0",
+        "last-available-day": 20044,
+        "license": "android-sdk-license",
+        "name": "cmake",
+        "path": "cmake/3.31.0",
+        "revision": "3.31.0",
+        "revision-details": {
+          "major:0": "3",
+          "micro:2": "0",
+          "minor:1": "31"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
+      "3.6.4111459": {
+        "archives": [
+          {
+            "os": "macosx",
+            "sha1": "c9b02d630079783c6d67cb91488b622cfcd9765c",
+            "size": 12295830,
+            "url": "https://dl.google.com/android/repository/cmake-3.6.4111459-darwin-x86_64.zip"
+          },
+          {
+            "os": "linux",
+            "sha1": "71c539b9c33f0943e9ad6251fea0b161c0b70782",
+            "size": 13980243,
+            "url": "https://dl.google.com/android/repository/cmake-3.6.4111459-linux-x86_64.zip"
+          },
+          {
+            "os": "windows",
+            "sha1": "4c4730dc3f399b2fa9ab701112d2c439368a59a5",
+            "size": 10428915,
+            "url": "https://dl.google.com/android/repository/cmake-3.6.4111459-windows-x86_64.zip"
+          }
+        ],
+        "displayName": "CMake 3.6.4111459",
+        "last-available-day": 20044,
+        "license": "android-sdk-license",
+        "name": "cmake",
+        "path": "cmake/3.6.4111459",
+        "revision": "3.6.4111459",
+        "revision-details": {
+          "major:0": "3",
+          "micro:2": "4111459",
+          "minor:1": "6"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      }
+    },
+    "cmdline-tools": {
+      "1.0": {
+        "archives": [
+          {
+            "os": "linux",
+            "sha1": "6ffc5bd72db2c755f9b374ed829202262a6d8aaf",
+            "size": 81680508,
+            "url": "https://dl.google.com/android/repository/commandlinetools-linux-6200805_latest.zip"
+          },
+          {
+            "os": "macosx",
+            "sha1": "23f803c07e392bb769507c88b23c2c7868cc7a6f",
+            "size": 81680498,
+            "url": "https://dl.google.com/android/repository/commandlinetools-mac-6200805_latest.zip"
+          },
+          {
+            "os": "windows",
+            "sha1": "a863da8763de2febeb7429e7894fb65a092609db",
+            "size": 81665410,
+            "url": "https://dl.google.com/android/repository/commandlinetools-win-6200805_latest.zip"
+          }
+        ],
+        "displayName": "Android SDK Command-line Tools",
+        "last-available-day": 20044,
+        "license": "android-sdk-license",
+        "name": "cmdline-tools",
+        "path": "cmdline-tools/1.0",
+        "revision": "1.0",
+        "revision-details": {
+          "major:0": "1",
+          "minor:1": "0"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
+      "10.0": {
+        "archives": [
+          {
+            "os": "linux",
+            "sha1": "a787f0c35d3970f2ad634f7d91a2e7bc49e2c7f5",
+            "size": 138733165,
+            "url": "https://dl.google.com/android/repository/commandlinetools-linux-9862592_latest.zip"
+          },
+          {
+            "os": "macosx",
+            "sha1": "2a0c97c8d9b11f9a64be0a7058bcdbf1aaab9910",
+            "size": 138733149,
+            "url": "https://dl.google.com/android/repository/commandlinetools-mac-9862592_latest.zip"
+          },
+          {
+            "os": "windows",
+            "sha1": "5a03c5ce16f4c99ffe7bded82798b01b07a79bc0",
+            "size": 138709020,
+            "url": "https://dl.google.com/android/repository/commandlinetools-win-9862592_latest.zip"
+          }
+        ],
+        "displayName": "Android SDK Command-line Tools",
+        "last-available-day": 20044,
+        "license": "android-sdk-license",
+        "name": "cmdline-tools",
+        "path": "cmdline-tools/10.0",
+        "revision": "10.0",
+        "revision-details": {
+          "major:0": "10",
+          "minor:1": "0"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
+      "10.0-rc04": {
+        "archives": [
+          {
+            "os": "linux",
+            "sha1": "fe41906d2ce82df4cde74fe258e0ccdb283de60a",
+            "size": 138718717,
+            "url": "https://dl.google.com/android/repository/commandlinetools-linux-9645777_latest.zip"
+          },
+          {
+            "os": "macosx",
+            "sha1": "021540982a843ae2c9b4e0a5c2034b29681b4f70",
+            "size": 138718701,
+            "url": "https://dl.google.com/android/repository/commandlinetools-mac-9645777_latest.zip"
+          },
+          {
+            "os": "windows",
+            "sha1": "9c3877a2926c1e73af981964b0f4381a6d68fb21",
+            "size": 138694572,
+            "url": "https://dl.google.com/android/repository/commandlinetools-win-9645777_latest.zip"
           }
         ],
         "displayName": "Android SDK Command-line Tools",
@@ -13826,7 +14046,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/11.0",
@@ -13939,7 +14159,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/12.0",
@@ -14014,7 +14234,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/13.0",
@@ -14051,7 +14271,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/13.0-rc01",
@@ -14089,7 +14309,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/14.0-alpha01",
@@ -14105,6 +14325,43 @@
           }
         }
       },
+      "16.0": {
+        "archives": [
+          {
+            "os": "linux",
+            "sha1": "47e61d3bb57b5e907a74f225a767a767a8b4d7a5",
+            "size": 165618711,
+            "url": "https://dl.google.com/android/repository/commandlinetools-linux-12266719_latest.zip"
+          },
+          {
+            "os": "macosx",
+            "sha1": "b2fb3e403104bf342be7abf0631c23e30559d222",
+            "size": 143967391,
+            "url": "https://dl.google.com/android/repository/commandlinetools-mac-12266719_latest.zip"
+          },
+          {
+            "os": "windows",
+            "sha1": "32787c10f55911fd109848906b1275723e79f659",
+            "size": 143481958,
+            "url": "https://dl.google.com/android/repository/commandlinetools-win-12266719_latest.zip"
+          }
+        ],
+        "displayName": "Android SDK Command-line Tools",
+        "last-available-day": 20044,
+        "license": "android-sdk-license",
+        "name": "cmdline-tools",
+        "path": "cmdline-tools/16.0",
+        "revision": "16.0",
+        "revision-details": {
+          "major:0": "16",
+          "minor:1": "0"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
       "16.0-rc01": {
         "archives": [
           {
@@ -14127,7 +14384,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/16.0-alpha01",
@@ -14165,7 +14422,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "obsolete": "true",
@@ -14203,7 +14460,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/2.1",
@@ -14240,7 +14497,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/3.0",
@@ -14277,7 +14534,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/4.0",
@@ -14314,7 +14571,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/5.0",
@@ -14351,7 +14608,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/6.0",
@@ -14388,7 +14645,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/7.0",
@@ -14425,7 +14682,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/8.0",
@@ -14462,7 +14719,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/9.0",
@@ -15309,37 +15566,227 @@
           }
         }
       },
-      "35.2.5": {
+      "35.2.10": {
+        "archives": [
+          {
+            "os": "linux",
+            "sha1": "41dd213d120f727d8c3840347d234b135793ba10",
+            "size": 294827850,
+            "url": "https://dl.google.com/android/repository/emulator-linux_x64-12414864.zip"
+          },
+          {
+            "os": "macosx",
+            "sha1": "94766a74c1d9336bf64b1d1e9e57e9e565460c74",
+            "size": 389168291,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-12414864.zip"
+          },
+          {
+            "os": "windows",
+            "sha1": "c7d1b505e9b3ffcc2c13599c687d7ea7442646b4",
+            "size": 419372875,
+            "url": "https://dl.google.com/android/repository/emulator-windows_x64-12414864.zip"
+          }
+        ],
+        "displayName": "Android Emulator",
+        "last-available-day": 20044,
+        "license": "android-sdk-license",
+        "name": "emulator",
+        "path": "emulator",
+        "revision": "35.2.10",
+        "revision-details": {
+          "major:0": "35",
+          "micro:2": "10",
+          "minor:1": "2"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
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
+      },
+      "35.2.9": {
+        "archives": [
+          {
+            "os": "linux",
+            "sha1": "6ab58894c31c565fbbd96873efb8c3ed79e36776",
+            "size": 294831945,
+            "url": "https://dl.google.com/android/repository/emulator-linux_x64-12367951.zip"
+          },
+          {
+            "os": "macosx",
+            "sha1": "2363b6db3b940ab5d917eb3d916398c6b04ef457",
+            "size": 389172812,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-12367951.zip"
+          },
+          {
+            "os": "windows",
+            "sha1": "4496d5eeb986de4579684be499d211184de60377",
+            "size": 419376188,
+            "url": "https://dl.google.com/android/repository/emulator-windows_x64-12367951.zip"
+          }
+        ],
+        "displayName": "Android Emulator",
+        "last-available-day": 20010,
+        "license": "android-sdk-license",
+        "name": "emulator",
+        "path": "emulator",
+        "revision": "35.2.9",
+        "revision-details": {
+          "major:0": "35",
+          "micro:2": "9",
+          "minor:1": "2"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
+      "35.3.4": {
+        "archives": [
+          {
+            "os": "linux",
+            "sha1": "0adb3cc91b713de6ac09ecb908fa031b8150c595",
+            "size": 301455675,
+            "url": "https://dl.google.com/android/repository/emulator-linux_x64-12425988.zip"
+          },
+          {
+            "os": "macosx",
+            "sha1": "66d62d136cc9bd1edd9e57411f9e82a2d2c5bcd7",
+            "size": 397906413,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-12425988.zip"
+          },
+          {
+            "os": "windows",
+            "sha1": "3e24c167024acf7ec5a213b789e58b45f1dd92d3",
+            "size": 426124026,
+            "url": "https://dl.google.com/android/repository/emulator-windows_x64-12425988.zip"
+          }
+        ],
+        "displayName": "Android Emulator",
+        "last-available-day": 20010,
+        "license": "android-sdk-preview-license",
+        "name": "emulator",
+        "path": "emulator",
+        "revision": "35.3.4",
+        "revision-details": {
+          "major:0": "35",
+          "micro:2": "4",
+          "minor:1": "3"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
+      "35.3.9": {
+        "archives": [
+          {
+            "os": "linux",
+            "sha1": "b7c8b4ecf0b0ccead3d97aeeb954cafcbdd51dc5",
+            "size": 297018503,
+            "url": "https://dl.google.com/android/repository/emulator-linux_x64-12594403.zip"
+          },
+          {
+            "os": "macosx",
+            "sha1": "1b9285a035c37139cbab3ad720a427853de0ac82",
+            "size": 392171095,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-12594403.zip"
+          },
+          {
+            "os": "windows",
+            "sha1": "21c1a3e980d7df5f01dcdb2b0bdbaa721dceb41f",
+            "size": 419749876,
+            "url": "https://dl.google.com/android/repository/emulator-windows_x64-12594403.zip"
+          }
+        ],
+        "displayName": "Android Emulator",
+        "last-available-day": 20044,
+        "license": "android-sdk-license",
+        "name": "emulator",
+        "path": "emulator",
+        "revision": "35.3.9",
+        "revision-details": {
+          "major:0": "35",
+          "micro:2": "9",
+          "minor:1": "3"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
+      "35.4.1": {
         "archives": [
           {
             "os": "linux",
-            "sha1": "cc22b6fb2d6dbb17f436af29364929aba5f776ae",
-            "size": 301992613,
-            "url": "https://dl.google.com/android/repository/emulator-linux_x64-12205771.zip"
+            "sha1": "78b032087f09843f461b4fa16628abdbd17699b0",
+            "size": 304166648,
+            "url": "https://dl.google.com/android/repository/emulator-linux_x64-12623485.zip"
           },
           {
             "os": "macosx",
-            "sha1": "32e32d993b1af0c4c93a3aed775baeed881e0ce7",
-            "size": 399727915,
-            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-12205771.zip"
+            "sha1": "eb0c6d730993b0362febbf11dbfcd2663deb977c",
+            "size": 401498442,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-12623485.zip"
           },
           {
             "os": "windows",
-            "sha1": "739dd017682373c745ec60189d2cb52be016181d",
-            "size": 426685873,
-            "url": "https://dl.google.com/android/repository/emulator-windows_x64-12205771.zip"
+            "sha1": "06abda8da7b3b85d6e611c856037f200c9ea3bce",
+            "size": 426925475,
+            "url": "https://dl.google.com/android/repository/emulator-windows_x64-12623485.zip"
           }
         ],
         "displayName": "Android Emulator",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "emulator",
         "path": "emulator",
-        "revision": "35.2.5",
+        "revision": "35.4.1",
         "revision-details": {
           "major:0": "35",
-          "micro:2": "5",
-          "minor:1": "2"
+          "micro:2": "1",
+          "minor:1": "4"
         },
         "type-details": {
           "element-attributes": {
@@ -15371,7 +15818,7 @@
           }
         ],
         "displayName": "Android Auto Desktop Head Unit Emulator",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "extras",
         "path": "extras/google/auto",
@@ -15408,7 +15855,7 @@
           }
         ],
         "displayName": "Android Auto Desktop Head Unit Emulator",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "extras",
         "path": "extras/google/auto",
@@ -15454,7 +15901,7 @@
           }
         },
         "displayName": "NDK (Side by side) 16.1.4479499",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/16.1.4479499",
@@ -15499,7 +15946,7 @@
           }
         },
         "displayName": "NDK (Side by side) 17.2.4988734",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/17.2.4988734",
@@ -15544,7 +15991,7 @@
           }
         },
         "displayName": "NDK (Side by side) 18.1.5063045",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/18.1.5063045",
@@ -15589,7 +16036,7 @@
           }
         },
         "displayName": "NDK (Side by side) 19.0.5232133",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk",
         "obsolete": "true",
@@ -15635,7 +16082,7 @@
           }
         },
         "displayName": "NDK (Side by side) 19.2.5345600",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/19.2.5345600",
@@ -15680,7 +16127,7 @@
           }
         },
         "displayName": "NDK (Side by side) 20.0.5392854",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "obsolete": "true",
@@ -15727,7 +16174,7 @@
           }
         },
         "displayName": "NDK (Side by side) 20.0.5471264",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "obsolete": "true",
@@ -15774,7 +16221,7 @@
           }
         },
         "displayName": "NDK (Side by side) 20.0.5594570",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/20.0.5594570",
@@ -15819,7 +16266,7 @@
           }
         },
         "displayName": "NDK (Side by side) 20.1.5948944",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/20.1.5948944",
@@ -15864,7 +16311,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.0.6011959",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.0.6011959",
@@ -15910,7 +16357,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.0.6113669",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.0.6113669",
@@ -15955,7 +16402,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.1.6210238",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6210238",
@@ -16001,7 +16448,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.1.6273396",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6273396",
@@ -16047,7 +16494,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.1.6352462",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.1.6352462",
@@ -16092,7 +16539,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.1.6363665",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6363665",
@@ -16138,7 +16585,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.2.6472646",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.2.6472646",
@@ -16183,7 +16630,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.3.6528147",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.3.6528147",
@@ -16228,7 +16675,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.4.7075529",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.4.7075529",
@@ -16273,7 +16720,7 @@
           }
         },
         "displayName": "NDK (Side by side) 22.0.6917172",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/22.0.6917172",
@@ -16319,7 +16766,7 @@
           }
         },
         "displayName": "NDK (Side by side) 22.0.7026061",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/22.0.7026061",
@@ -16364,7 +16811,7 @@
           }
         },
         "displayName": "NDK (Side by side) 22.1.7171670",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/22.1.7171670",
@@ -16409,7 +16856,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7123448",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7123448",
@@ -16455,7 +16902,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7196353",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7196353",
@@ -16501,7 +16948,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7272597",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7272597",
@@ -16547,7 +16994,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7344513",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7344513",
@@ -16593,7 +17040,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7421159",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7421159",
@@ -16639,7 +17086,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7530507",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7530507",
@@ -16685,7 +17132,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7599858",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.0.7599858",
@@ -16730,7 +17177,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.1.7779620",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.1.7779620",
@@ -16775,7 +17222,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.2.8568313",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.2.8568313",
@@ -16820,7 +17267,7 @@
           }
         },
         "displayName": "NDK (Side by side) 24.0.7856742",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.7856742",
@@ -16866,7 +17313,7 @@
           }
         },
         "displayName": "NDK (Side by side) 24.0.7956693",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.7956693",
@@ -16912,7 +17359,7 @@
           }
         },
         "displayName": "NDK (Side by side) 24.0.8079956",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.8079956",
@@ -16958,7 +17405,7 @@
           }
         },
         "displayName": "NDK (Side by side) 24.0.8215888",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/24.0.8215888",
@@ -17003,7 +17450,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8151533",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8151533",
@@ -17049,7 +17496,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8221429",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8221429",
@@ -17095,7 +17542,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8355429",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8355429",
@@ -17141,7 +17588,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8528842",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8528842",
@@ -17187,7 +17634,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8775105",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.0.8775105",
@@ -17232,7 +17679,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.1.8937393",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.1.8937393",
@@ -17277,7 +17724,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.2.9519653",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.2.9519653",
@@ -17322,7 +17769,7 @@
           }
         },
         "displayName": "NDK (Side by side) 26.0.10404224",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/26.0.10404224",
@@ -17361,7 +17808,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.0.10636728",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/26.0.10636728",
@@ -17400,7 +17847,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.0.10792818",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.0.10792818",
@@ -17438,7 +17885,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.1.10909125",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.1.10909125",
@@ -17476,7 +17923,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.2.11394342",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.2.11394342",
@@ -17514,7 +17961,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.3.11579264",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.3.11579264",
@@ -17552,7 +17999,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.0.11718014",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/27.0.11718014",
@@ -17591,7 +18038,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.0.11902837",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/27.0.11902837",
@@ -17630,7 +18077,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.0.12077973",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.0.12077973",
@@ -17645,6 +18092,121 @@
             "xsi:type": "ns5:genericDetailsType"
           }
         }
+      },
+      "27.1.12297006": {
+        "archives": [
+          {
+            "os": "linux",
+            "sha1": "6fc476b2e57d7c01ac0c95817746b927035b9749",
+            "size": 663976775,
+            "url": "https://dl.google.com/android/repository/android-ndk-r27b-linux.zip"
+          },
+          {
+            "os": "macosx",
+            "sha1": "c70c9791b0d258858678f6df31c4319140e2926e",
+            "size": 836151734,
+            "url": "https://dl.google.com/android/repository/android-ndk-r27b-darwin.zip"
+          },
+          {
+            "os": "windows",
+            "sha1": "3bb7efc850cd0af7707854b7e0d5c3b6a7153703",
+            "size": 781495902,
+            "url": "https://dl.google.com/android/repository/android-ndk-r27b-windows.zip"
+          }
+        ],
+        "displayName": "NDK (Side by side) 27.1.12297006",
+        "last-available-day": 20044,
+        "license": "android-sdk-license",
+        "name": "ndk",
+        "path": "ndk/27.1.12297006",
+        "revision": "27.1.12297006",
+        "revision-details": {
+          "major:0": "27",
+          "micro:2": "12297006",
+          "minor:1": "1"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
+      "27.2.12479018": {
+        "archives": [
+          {
+            "os": "linux",
+            "sha1": "090e8083a715fdb1a3e402d0763c388abb03fb4e",
+            "size": 663987688,
+            "url": "https://dl.google.com/android/repository/android-ndk-r27c-linux.zip"
+          },
+          {
+            "os": "macosx",
+            "sha1": "0217c10ffbec496bb9fbfbb3c6fc2477c6b77297",
+            "size": 836128272,
+            "url": "https://dl.google.com/android/repository/android-ndk-r27c-darwin.zip"
+          },
+          {
+            "os": "windows",
+            "sha1": "ac5f7762764b1f15341094e148ad4f847d050c38",
+            "size": 781511249,
+            "url": "https://dl.google.com/android/repository/android-ndk-r27c-windows.zip"
+          }
+        ],
+        "displayName": "NDK (Side by side) 27.2.12479018",
+        "last-available-day": 20044,
+        "license": "android-sdk-license",
+        "name": "ndk",
+        "path": "ndk/27.2.12479018",
+        "revision": "27.2.12479018",
+        "revision-details": {
+          "major:0": "27",
+          "micro:2": "12479018",
+          "minor:1": "2"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
+      "28.0.12433566-rc1": {
+        "archives": [
+          {
+            "os": "linux",
+            "sha1": "92dd6d941340624c4fc702ebc7e7cbd6faeb703d",
+            "size": 626833250,
+            "url": "https://dl.google.com/android/repository/android-ndk-r28-beta1-linux.zip"
+          },
+          {
+            "os": "macosx",
+            "sha1": "768dde1389e3245ca5a8a8151161b6d1ee60c78d",
+            "size": 810429167,
+            "url": "https://dl.google.com/android/repository/android-ndk-r28-beta1-darwin.zip"
+          },
+          {
+            "os": "windows",
+            "sha1": "97328457d44dceae79f1cf488684419e0fec851a",
+            "size": 746848976,
+            "url": "https://dl.google.com/android/repository/android-ndk-r28-beta1-windows.zip"
+          }
+        ],
+        "displayName": "NDK (Side by side) 28.0.12433566",
+        "last-available-day": 20044,
+        "license": "android-sdk-preview-license",
+        "name": "ndk",
+        "path": "ndk/28.0.12433566",
+        "revision": "28.0.12433566-rc1",
+        "revision-details": {
+          "major:0": "28",
+          "micro:2": "12433566",
+          "minor:1": "0",
+          "preview:3": "1"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
       }
     },
     "ndk-bundle": {
@@ -17677,7 +18239,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -17722,7 +18284,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -17767,7 +18329,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -17812,7 +18374,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -17858,7 +18420,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -17903,7 +18465,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -17950,7 +18512,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -17997,7 +18559,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -18042,7 +18604,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -18087,7 +18649,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -18133,7 +18695,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -18178,7 +18740,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -18224,7 +18786,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -18270,7 +18832,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -18315,7 +18877,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -18361,7 +18923,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -18406,7 +18968,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -18451,7 +19013,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -18496,7 +19058,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -18542,7 +19104,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -18587,7 +19149,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -18632,7 +19194,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -18678,7 +19240,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -18724,7 +19286,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -18770,7 +19332,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -19027,7 +19589,7 @@
           }
         ],
         "displayName": "Android SDK Platform-Tools",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platform-tools",
         "path": "platform-tools",
@@ -19055,7 +19617,7 @@
           }
         ],
         "displayName": "Android SDK Platform 10",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-10",
@@ -19087,7 +19649,7 @@
           }
         ],
         "displayName": "Android SDK Platform 11",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-11",
@@ -19119,7 +19681,7 @@
           }
         ],
         "displayName": "Android SDK Platform 12",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-12",
@@ -19151,7 +19713,7 @@
           }
         ],
         "displayName": "Android SDK Platform 13",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-13",
@@ -19183,7 +19745,7 @@
           }
         ],
         "displayName": "Android SDK Platform 14",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-14",
@@ -19215,7 +19777,7 @@
           }
         ],
         "displayName": "Android SDK Platform 15",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-15",
@@ -19247,7 +19809,7 @@
           }
         ],
         "displayName": "Android SDK Platform 16",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-16",
@@ -19279,7 +19841,7 @@
           }
         ],
         "displayName": "Android SDK Platform 17",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-17",
@@ -19311,7 +19873,7 @@
           }
         ],
         "displayName": "Android SDK Platform 18",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-18",
@@ -19343,7 +19905,7 @@
           }
         ],
         "displayName": "Android SDK Platform 19",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-19",
@@ -19387,7 +19949,7 @@
           }
         ],
         "displayName": "Android SDK Platform 2",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -19420,7 +19982,7 @@
           }
         ],
         "displayName": "Android SDK Platform 20",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-20",
@@ -19452,7 +20014,7 @@
           }
         ],
         "displayName": "Android SDK Platform 21",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-21",
@@ -19484,7 +20046,7 @@
           }
         ],
         "displayName": "Android SDK Platform 22",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-22",
@@ -19516,7 +20078,7 @@
           }
         ],
         "displayName": "Android SDK Platform 23",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-23",
@@ -19548,7 +20110,7 @@
           }
         ],
         "displayName": "Android SDK Platform 24",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-24",
@@ -19580,7 +20142,7 @@
           }
         ],
         "displayName": "Android SDK Platform 25",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-25",
@@ -19612,7 +20174,7 @@
           }
         ],
         "displayName": "Android SDK Platform 26",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-26",
@@ -19644,7 +20206,7 @@
           }
         ],
         "displayName": "Android SDK Platform 27",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-27",
@@ -19676,7 +20238,7 @@
           }
         ],
         "displayName": "Android SDK Platform 28",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-28",
@@ -19708,7 +20270,7 @@
           }
         ],
         "displayName": "Android SDK Platform 29",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-29",
@@ -19752,7 +20314,7 @@
           }
         ],
         "displayName": "Android SDK Platform 3",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -19785,7 +20347,7 @@
           }
         ],
         "displayName": "Android SDK Platform 30",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-30",
@@ -19817,7 +20379,7 @@
           }
         ],
         "displayName": "Android SDK Platform 31",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-31",
@@ -19849,7 +20411,7 @@
           }
         ],
         "displayName": "Android SDK Platform 32",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-32",
@@ -19881,7 +20443,7 @@
           }
         ],
         "displayName": "Android SDK Platform 33-ext5",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-33",
@@ -19913,7 +20475,7 @@
           }
         ],
         "displayName": "Android SDK Platform 34-ext12",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -19951,7 +20513,7 @@
           }
         ],
         "displayName": "Android SDK Platform 35",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-35",
@@ -19993,7 +20555,7 @@
           }
         ],
         "displayName": "Android SDK Platform 4",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -20038,7 +20600,7 @@
           }
         ],
         "displayName": "Android SDK Platform 5",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -20083,7 +20645,7 @@
           }
         ],
         "displayName": "Android SDK Platform 6",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -20116,7 +20678,7 @@
           }
         ],
         "displayName": "Android SDK Platform 7",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-7",
@@ -20148,7 +20710,7 @@
           }
         ],
         "displayName": "Android SDK Platform 8",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-8",
@@ -20180,7 +20742,7 @@
           }
         ],
         "displayName": "Android SDK Platform 9",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-9",
@@ -20212,7 +20774,7 @@
           }
         ],
         "displayName": "Android SDK Platform TiramisuPrivacySandbox",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-TiramisuPrivacySandbox",
@@ -20243,7 +20805,7 @@
           }
         ],
         "displayName": "Android SDK Platform UpsideDownCake",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -20275,7 +20837,7 @@
           }
         ],
         "displayName": "Android SDK Platform UpsideDownCakePrivacySandbox",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-UpsideDownCakePrivacySandbox",
@@ -20306,7 +20868,7 @@
           }
         ],
         "displayName": "Android SDK Platform VanillaIceCream",
-        "last-available-day": 19954,
+        "last-available-day": 20010,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-VanillaIceCream",
@@ -20387,7 +20949,7 @@
           }
         ],
         "displayName": "Layout Inspector image server for API S",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "skiaparser",
         "path": "skiaparser/2",
@@ -20423,7 +20985,7 @@
           }
         ],
         "displayName": "Layout Inspector image server for API 31-35",
-        "last-available-day": 19954,
+        "last-available-day": 20010,
         "license": "android-sdk-license",
         "name": "skiaparser",
         "path": "skiaparser/3",
@@ -20437,6 +20999,42 @@
           }
         }
       },
+      "5": {
+        "archives": [
+          {
+            "os": "linux",
+            "sha1": "f1f9acd490c2a94402fa5fc0a548f529acab91b1",
+            "size": 9059335,
+            "url": "https://dl.google.com/android/repository/skiaparser-12616120-linux-x64.zip"
+          },
+          {
+            "os": "macosx",
+            "sha1": "d320af2c33979fce796d436e6e68351a9d1a02d2",
+            "size": 2932763,
+            "url": "https://dl.google.com/android/repository/skiaparser-12616120-darwin-x64.zip"
+          },
+          {
+            "os": "windows",
+            "sha1": "afd28844313af84f7245cef5d5be8d9a9de848e1",
+            "size": 2952673,
+            "url": "https://dl.google.com/android/repository/skiaparser-12616120-win-x64.zip"
+          }
+        ],
+        "displayName": "Layout Inspector image server for API 31-36",
+        "last-available-day": 20044,
+        "license": "android-sdk-license",
+        "name": "skiaparser",
+        "path": "skiaparser/3",
+        "revision": "5",
+        "revision-details": {
+          "major:0": "5"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
       "6": {
         "archives": [
           {
@@ -20459,7 +21057,7 @@
           }
         ],
         "displayName": "Layout Inspector image server for API 29-30",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "skiaparser",
         "path": "skiaparser/1",
@@ -20485,7 +21083,7 @@
           }
         ],
         "displayName": "Sources for Android 14",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "sources",
         "obsolete": "true",
@@ -20513,7 +21111,7 @@
           }
         ],
         "displayName": "Sources for Android 15",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-15",
@@ -20540,7 +21138,7 @@
           }
         ],
         "displayName": "Sources for Android 16",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-16",
@@ -20567,7 +21165,7 @@
           }
         ],
         "displayName": "Sources for Android 17",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-17",
@@ -20594,7 +21192,7 @@
           }
         ],
         "displayName": "Sources for Android 18",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-18",
@@ -20621,7 +21219,7 @@
           }
         ],
         "displayName": "Sources for Android 19",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-19",
@@ -20648,7 +21246,7 @@
           }
         ],
         "displayName": "Sources for Android 20",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-20",
@@ -20675,7 +21273,7 @@
           }
         ],
         "displayName": "Sources for Android 21",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-21",
@@ -20702,7 +21300,7 @@
           }
         ],
         "displayName": "Sources for Android 22",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-22",
@@ -20729,7 +21327,7 @@
           }
         ],
         "displayName": "Sources for Android 23",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-23",
@@ -20756,7 +21354,7 @@
           }
         ],
         "displayName": "Sources for Android 24",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-24",
@@ -20783,7 +21381,7 @@
           }
         ],
         "displayName": "Sources for Android 25",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-25",
@@ -20810,7 +21408,7 @@
           }
         ],
         "displayName": "Sources for Android 26",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-26",
@@ -20837,7 +21435,7 @@
           }
         ],
         "displayName": "Sources for Android 27",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-27",
@@ -20864,7 +21462,7 @@
           }
         ],
         "displayName": "Sources for Android 28",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-28",
@@ -20891,7 +21489,7 @@
           }
         ],
         "displayName": "Sources for Android 29",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-29",
@@ -20918,7 +21516,7 @@
           }
         ],
         "displayName": "Sources for Android 30",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-30",
@@ -20945,7 +21543,7 @@
           }
         ],
         "displayName": "Sources for Android 31",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-31",
@@ -20972,7 +21570,7 @@
           }
         ],
         "displayName": "Sources for Android 32",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-32",
@@ -20999,7 +21597,7 @@
           }
         ],
         "displayName": "Sources for Android 33",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-33",
@@ -21026,7 +21624,7 @@
           }
         ],
         "displayName": "Sources for Android 34",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-34",
@@ -21053,7 +21651,7 @@
           }
         ],
         "displayName": "Sources for Android 35",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-35",
@@ -21117,7 +21715,7 @@
           }
         },
         "displayName": "Android SDK Tools",
-        "last-available-day": 19954,
+        "last-available-day": 20044,
         "license": "android-sdk-license",
         "name": "tools",
         "obsolete": "true",
