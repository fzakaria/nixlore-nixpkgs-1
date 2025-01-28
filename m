From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kazumi: 1.5.1 -> 1.5.4
Date: Tue, 28 Jan 2025 21:21:31 +0000
Message-ID: <377626.patch.bac390a1ecc1@nixpkgs.nixlore.dev>
In-Reply-To: <377626@nixpkgs.nixlore.dev>
References: <377626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377626/commits/bac390a1ecc13f036318f02c99ac04bd5241337b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kazumi/package.nix       |   4 +-
 pkgs/by-name/ka/kazumi/pubspec.lock.json | 142 ++++++-----------------
 2 files changed, 38 insertions(+), 108 deletions(-)

diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
index 754717e56b92..dea6fd9658b6 100644
--- a/pkgs/by-name/ka/kazumi/package.nix
+++ b/pkgs/by-name/ka/kazumi/package.nix
@@ -14,13 +14,13 @@
 }:
 flutter327.buildFlutterApplication rec {
   pname = "kazumi";
-  version = "1.5.1";
+  version = "1.5.4";
 
   src = fetchFromGitHub {
     owner = "Predidit";
     repo = "Kazumi";
     tag = version;
-    hash = "sha256-JEVZptPD3PZqaIRmzYAaz6HHfNQqAQX6F/K/5bnLyl4=";
+    hash = "sha256-OVMJnSaIL0mm+Uf8tnGkbszYcQxf4vl9B+RwQVvzHbA=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
diff --git a/pkgs/by-name/ka/kazumi/pubspec.lock.json b/pkgs/by-name/ka/kazumi/pubspec.lock.json
index 2bbf3398e8b7..92f08ffb0c3c 100644
--- a/pkgs/by-name/ka/kazumi/pubspec.lock.json
+++ b/pkgs/by-name/ka/kazumi/pubspec.lock.json
@@ -16,16 +16,6 @@
       "source": "sdk",
       "version": "0.3.3"
     },
-    "adaptive_theme": {
-      "dependency": "direct main",
-      "description": {
-        "name": "adaptive_theme",
-        "sha256": "f4ee609b464e5efc68131d9d15ba9aa1de4e3b5ede64be17781c6e19a52d637d",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "3.6.0"
-    },
     "analyzer": {
       "dependency": "transitive",
       "description": {
@@ -220,11 +210,11 @@
       "dependency": "direct main",
       "description": {
         "name": "canvas_danmaku",
-        "sha256": "25bb2dd9a3f46cc47a926a7a3aacca461ae8c6290e9d44767cddc0f9ac4f9c91",
+        "sha256": "a6761973c72328c3872fa288d0a943bf3675238a30913cf9cd0155d9b7cea9ca",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.5"
+      "version": "0.2.6"
     },
     "card_settings_ui": {
       "dependency": "direct main",
@@ -467,6 +457,16 @@
       "source": "hosted",
       "version": "0.0.8"
     },
+    "dynamic_color": {
+      "dependency": "direct main",
+      "description": {
+        "name": "dynamic_color",
+        "sha256": "eae98052fa6e2826bdac3dd2e921c6ce2903be15c6b7f8b6d8a5d49b5086298d",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.7.0"
+    },
     "expressions": {
       "dependency": "transitive",
       "description": {
@@ -593,11 +593,11 @@
       "dependency": "direct dev",
       "description": {
         "name": "flutter_native_splash",
-        "sha256": "1152ab0067ca5a2ebeb862fe0a762057202cceb22b7e62692dcbabf6483891bb",
+        "sha256": "7062602e0dbd29141fb8eb19220b5871ca650be5197ab9c1f193a28b17537bc7",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.3"
+      "version": "2.4.4"
     },
     "flutter_plugin_android_lifecycle": {
       "dependency": "transitive",
@@ -712,7 +712,7 @@
       "version": "2.0.1"
     },
     "html": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "html",
         "sha256": "1fc58edeaec4307368c60d59b7e15b9d658b57d7f3125098b6294153c75337ec",
@@ -882,7 +882,7 @@
       "version": "0.12.16+1"
     },
     "material_color_utilities": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "material_color_utilities",
         "sha256": "f7142bb1154231d7ea5f96bc7bde4bda2a0945d2806bb11670e30b850d56bdec",
@@ -896,7 +896,7 @@
       "description": {
         "path": "media_kit",
         "ref": "main",
-        "resolved-ref": "ba7c156ad59e55d69f9c8a5c74300f1bb7034c60",
+        "resolved-ref": "a83334c55010a526c592ee16e6ce581b4ca65f1d",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -907,7 +907,7 @@
       "description": {
         "path": "libs/android/media_kit_libs_android_video",
         "ref": "main",
-        "resolved-ref": "ba7c156ad59e55d69f9c8a5c74300f1bb7034c60",
+        "resolved-ref": "a83334c55010a526c592ee16e6ce581b4ca65f1d",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -918,7 +918,7 @@
       "description": {
         "path": "libs/ios/media_kit_libs_ios_video",
         "ref": "main",
-        "resolved-ref": "ba7c156ad59e55d69f9c8a5c74300f1bb7034c60",
+        "resolved-ref": "a83334c55010a526c592ee16e6ce581b4ca65f1d",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -929,7 +929,7 @@
       "description": {
         "path": "libs/linux/media_kit_libs_linux",
         "ref": "main",
-        "resolved-ref": "ba7c156ad59e55d69f9c8a5c74300f1bb7034c60",
+        "resolved-ref": "a83334c55010a526c592ee16e6ce581b4ca65f1d",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -940,7 +940,7 @@
       "description": {
         "path": "libs/macos/media_kit_libs_macos_video",
         "ref": "main",
-        "resolved-ref": "ba7c156ad59e55d69f9c8a5c74300f1bb7034c60",
+        "resolved-ref": "a83334c55010a526c592ee16e6ce581b4ca65f1d",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -951,7 +951,7 @@
       "description": {
         "path": "libs/universal/media_kit_libs_video",
         "ref": "main",
-        "resolved-ref": "ba7c156ad59e55d69f9c8a5c74300f1bb7034c60",
+        "resolved-ref": "a83334c55010a526c592ee16e6ce581b4ca65f1d",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -962,7 +962,7 @@
       "description": {
         "path": "libs/windows/media_kit_libs_windows_video",
         "ref": "main",
-        "resolved-ref": "ba7c156ad59e55d69f9c8a5c74300f1bb7034c60",
+        "resolved-ref": "a83334c55010a526c592ee16e6ce581b4ca65f1d",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -973,7 +973,7 @@
       "description": {
         "path": "media_kit_video",
         "ref": "main",
-        "resolved-ref": "ba7c156ad59e55d69f9c8a5c74300f1bb7034c60",
+        "resolved-ref": "a83334c55010a526c592ee16e6ce581b4ca65f1d",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1093,11 +1093,11 @@
       "dependency": "transitive",
       "description": {
         "name": "package_info_plus",
-        "sha256": "70c421fe9d9cc1a9a7f3b05ae56befd469fe4f8daa3b484823141a55442d858d",
+        "sha256": "739e0a5c3c4055152520fa321d0645ee98e932718b4c8efeeb51451968fe0790",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.1.2"
+      "version": "8.1.3"
     },
     "package_info_plus_platform_interface": {
       "dependency": "transitive",
@@ -1110,7 +1110,7 @@
       "version": "3.0.2"
     },
     "path": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "path",
         "sha256": "087ce49c3f0dc39180befefc60fdb4acd8f8620e5682fe2476afd0b3688bb4af",
@@ -1220,7 +1220,7 @@
       "version": "1.5.1"
     },
     "provider": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "provider",
         "sha256": "c8a055ee5ce3fd98d6fc872478b03823ffdb448699c6ebdbbc71d59b596fd48c",
@@ -1303,31 +1303,31 @@
       "dependency": "transitive",
       "description": {
         "name": "screen_brightness_android",
-        "sha256": "74455f9901ab8a1a45c9097b83855dbbb7498110cc2bc249cb5a86570dd1cf7c",
+        "sha256": "ff9141bed547db02233e7dd88f990ab01973a0c8a8c04ddb855c7b072f33409a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.0"
+      "version": "2.1.0"
     },
     "screen_brightness_ios": {
       "dependency": "transitive",
       "description": {
         "name": "screen_brightness_ios",
-        "sha256": "caee02b34e0089b138a7aee35c461bd2d7c78446dd417f07613def192598ca08",
+        "sha256": "bfd9bfd0ac852e7aa170e7e356cc27195b2a75037b72c8c6336cf6fb2115cffb",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.0"
+      "version": "2.1.1"
     },
     "screen_brightness_platform_interface": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "screen_brightness_platform_interface",
-        "sha256": "321e9455b0057e3647fd37700931e063739d94a8aa1b094f98133c01cb56c27b",
+        "sha256": "737bd47b57746bc4291cab1b8a5843ee881af499514881b0247ec77447ee769c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.0"
+      "version": "2.1.0"
     },
     "screen_pixel": {
       "dependency": "direct main",
@@ -1399,76 +1399,6 @@
       "source": "hosted",
       "version": "1.24.0"
     },
-    "shared_preferences": {
-      "dependency": "transitive",
-      "description": {
-        "name": "shared_preferences",
-        "sha256": "95f9997ca1fb9799d494d0cb2a780fd7be075818d59f00c43832ed112b158a82",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.3.3"
-    },
-    "shared_preferences_android": {
-      "dependency": "transitive",
-      "description": {
-        "name": "shared_preferences_android",
-        "sha256": "7f172d1b06de5da47b6264c2692ee2ead20bbbc246690427cdb4fc301cd0c549",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.3.4"
-    },
-    "shared_preferences_foundation": {
-      "dependency": "transitive",
-      "description": {
-        "name": "shared_preferences_foundation",
-        "sha256": "07e050c7cd39bad516f8d64c455f04508d09df104be326d8c02551590a0d513d",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.5.3"
-    },
-    "shared_preferences_linux": {
-      "dependency": "transitive",
-      "description": {
-        "name": "shared_preferences_linux",
-        "sha256": "580abfd40f415611503cae30adf626e6656dfb2f0cee8f465ece7b6defb40f2f",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.4.1"
-    },
-    "shared_preferences_platform_interface": {
-      "dependency": "transitive",
-      "description": {
-        "name": "shared_preferences_platform_interface",
-        "sha256": "57cbf196c486bc2cf1f02b85784932c6094376284b3ad5779d1b1c6c6a816b80",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.4.1"
-    },
-    "shared_preferences_web": {
-      "dependency": "transitive",
-      "description": {
-        "name": "shared_preferences_web",
-        "sha256": "d2ca4132d3946fec2184261726b355836a82c33d7d5b67af32692aff18a4684e",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.4.2"
-    },
-    "shared_preferences_windows": {
-      "dependency": "transitive",
-      "description": {
-        "name": "shared_preferences_windows",
-        "sha256": "94ef0f72b2d71bc3e700e025db3710911bd51a71cefb65cc609dd0d9a982e3c1",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.4.1"
-    },
     "shelf": {
       "dependency": "transitive",
       "description": {
@@ -2069,6 +1999,6 @@
   },
   "sdks": {
     "dart": ">=3.5.0 <4.0.0",
-    "flutter": ">=3.27.1"
+    "flutter": ">=3.27.3"
   }
 }
