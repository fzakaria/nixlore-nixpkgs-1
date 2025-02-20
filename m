From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] localsend: 1.16.1 -> 1.17.0
Date: Thu, 20 Feb 2025 20:25:51 +0000
Message-ID: <383751.patch.69c09ae8881a@nixpkgs.nixlore.dev>
In-Reply-To: <383751@nixpkgs.nixlore.dev>
References: <383751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383751/commits/69c09ae8881a20325b3324a4de5738eadc56e8a6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/localsend/package.nix       |   6 +-
 pkgs/by-name/lo/localsend/pubspec.lock.json | 142 ++++++++++++--------
 2 files changed, 89 insertions(+), 59 deletions(-)

diff --git a/pkgs/by-name/lo/localsend/package.nix b/pkgs/by-name/lo/localsend/package.nix
index 3b7c25d55682..dd13d61ac6b9 100644
--- a/pkgs/by-name/lo/localsend/package.nix
+++ b/pkgs/by-name/lo/localsend/package.nix
@@ -14,7 +14,7 @@
 
 let
   pname = "localsend";
-  version = "1.16.1";
+  version = "1.17.0";
 
   linux = flutter324.buildFlutterApplication rec {
     inherit pname version;
@@ -23,7 +23,7 @@ let
       owner = "localsend";
       repo = "localsend";
       tag = "v${version}";
-      hash = "sha256-9nW1cynvRgX565ZupR+ogfDH9Qem+LQH4XZupVsrEWo=";
+      hash = "sha256-1xMzlIcGEJ58laSM48bCKMxzHQ36eUHD5Mac0O1dnXk=";
     };
 
     sourceRoot = "${src.name}/app";
@@ -95,7 +95,7 @@ let
 
     src = fetchurl {
       url = "https://github.com/localsend/localsend/releases/download/v${version}/LocalSend-${version}.dmg";
-      hash = "sha256-kgq3AoypDdRwk9bKa1zjUJo4tHHUbDZIg0G0Rk9S3n4=";
+      hash = "sha256-/fGkLuE+uf3WrpTcWIOYHooJWZ51i94j9uZ3xPq1yTw=";
     };
 
     nativeBuildInputs = [
diff --git a/pkgs/by-name/lo/localsend/pubspec.lock.json b/pkgs/by-name/lo/localsend/pubspec.lock.json
index 4e26c81d4063..90bd3e2b7e34 100644
--- a/pkgs/by-name/lo/localsend/pubspec.lock.json
+++ b/pkgs/by-name/lo/localsend/pubspec.lock.json
@@ -170,11 +170,11 @@
       "dependency": "direct dev",
       "description": {
         "name": "build_runner",
-        "sha256": "dd09dd4e2b078992f42aac7f1a622f01882a8492fef08486b27ddde929c19f04",
+        "sha256": "028819cfb90051c6b5440c7e574d1896f8037e3c96cf17aaeb054c9311cfbf4d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.12"
+      "version": "2.4.13"
     },
     "build_runner_core": {
       "dependency": "transitive",
@@ -309,11 +309,11 @@
       "dependency": "transitive",
       "description": {
         "name": "coverage",
-        "sha256": "88b0fddbe4c92910fefc09cc0248f5e7f0cd23e450ded4c28f16ab8ee8f83268",
+        "sha256": "4b03e11f6d5b8f6e5bb5e9f7889a56fe6c5cbe942da5378ea4d4d7f73ef9dfe5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.10.0"
+      "version": "1.11.0"
     },
     "cross_file": {
       "dependency": "transitive",
@@ -429,11 +429,11 @@
       "dependency": "direct main",
       "description": {
         "name": "device_info_plus",
-        "sha256": "c4af09051b4f0508f6c1dc0a5c085bf014d5c9a4a0678ce1799c2b4d716387a0",
+        "sha256": "f545ffbadee826f26f2e1a0f0cbd667ae9a6011cc0f77c0f8f00a969655e6e95",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "11.1.0"
+      "version": "11.1.1"
     },
     "device_info_plus_platform_interface": {
       "dependency": "transitive",
@@ -459,11 +459,11 @@
       "dependency": "transitive",
       "description": {
         "name": "extended_image",
-        "sha256": "69d4299043334ecece679996e47d0b0891cd8c29d8da0034868443506f1d9a78",
+        "sha256": "613875dc319f17546ea07499b5f0774755709a19a36dfde812e5eda9eb7a5c8c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.3.1"
+      "version": "9.0.7"
     },
     "extended_image_library": {
       "dependency": "transitive",
@@ -509,11 +509,11 @@
       "dependency": "direct main",
       "description": {
         "name": "file_picker",
-        "sha256": "aac85f20436608e01a6ffd1fdd4e746a7f33c93a2c83752e626bdfaea139b877",
+        "sha256": "16dc141db5a2ccc6520ebb6a2eb5945b1b09e95085c021d9f914f8ded7f1465c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.1.3"
+      "version": "8.1.4"
     },
     "file_selector": {
       "dependency": "direct main",
@@ -529,11 +529,11 @@
       "dependency": "transitive",
       "description": {
         "name": "file_selector_android",
-        "sha256": "ec439df07c4999faad319ce8ad9e971795c2f1d7132ad5a793b9370a863c6128",
+        "sha256": "934850f9702b0f9031bc331a306e7bebc62f894a6e5ca6c0681c7af17e7afb50",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.5.1+10"
+      "version": "0.5.1+11"
     },
     "file_selector_ios": {
       "dependency": "transitive",
@@ -549,11 +549,11 @@
       "dependency": "transitive",
       "description": {
         "name": "file_selector_linux",
-        "sha256": "712ce7fab537ba532c8febdb1a8f167b32441e74acd68c3ccb2e36dcb52c4ab2",
+        "sha256": "b2b91daf8a68ecfa4a01b778a6f52edef9b14ecd506e771488ea0f2e0784198b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.9.3"
+      "version": "0.9.3+1"
     },
     "file_selector_macos": {
       "dependency": "transitive",
@@ -661,11 +661,11 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_markdown",
-        "sha256": "f0e599ba89c9946c8e051780f0ec99aba4ba15895e0380a7ab68f420046fc44e",
+        "sha256": "999a4e3cb3e1532a971c86d6c73a480264f6a687959d4887cb4e2990821827e4",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.4+1"
+      "version": "0.7.4+2"
     },
     "flutter_plugin_android_lifecycle": {
       "dependency": "transitive",
@@ -681,11 +681,11 @@
       "dependency": "transitive",
       "description": {
         "name": "flutter_rust_bridge",
-        "sha256": "5fe868d3cb8cbc4d83091748552e03f00ccfa41b8e44691bc382611f831d5f8b",
+        "sha256": "3292ad6085552987b8b3b9a7e5805567f4013372d302736b702801acb001ee00",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.5.1"
+      "version": "2.7.1"
     },
     "flutter_test": {
       "dependency": "transitive",
@@ -730,7 +730,7 @@
       "version": "2.3.0"
     },
     "glob": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "glob",
         "sha256": "0e7014b3b7d4dac1ca4d6114f82bf1782ee86745b9b42a92c9289c23d8a0ab63",
@@ -829,8 +829,18 @@
       "source": "hosted",
       "version": "4.0.2"
     },
-    "image": {
+    "http_profile": {
       "dependency": "transitive",
+      "description": {
+        "name": "http_profile",
+        "sha256": "7e679e355b09aaee2ab5010915c932cce3f2d1c11c3b2dc177891687014ffa78",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.1.0"
+    },
+    "image": {
+      "dependency": "direct main",
       "description": {
         "name": "image",
         "sha256": "f31d52537dc417fdcde36088fdf11d191026fd5e4fae742491ebd40e5a8bea7d",
@@ -943,11 +953,11 @@
       "dependency": "transitive",
       "description": {
         "name": "in_app_purchase_android",
-        "sha256": "81507c7cacc6fc45e7980f887d53566b2847ac02859d0156f171f5056c2dd1b7",
+        "sha256": "fa1befc0e25374d16ca532154546503f25a865ed6e7ea5641f4f2b75b092d669",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.3.6+11"
+      "version": "0.3.6+12"
     },
     "in_app_purchase_platform_interface": {
       "dependency": "transitive",
@@ -963,11 +973,11 @@
       "dependency": "transitive",
       "description": {
         "name": "in_app_purchase_storekit",
-        "sha256": "96cfa71121f4294079586a2fab7363b01bdb4c3381d9b397012c2580b391281d",
+        "sha256": "b9bc8b812d8f120463758bacc4716c34af0a422d9634612ebe0fee7b262b46ae",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.3.18+3"
+      "version": "0.3.20+1"
     },
     "intl": {
       "dependency": "direct main",
@@ -1069,6 +1079,16 @@
       "source": "hosted",
       "version": "5.0.0"
     },
+    "local_hero": {
+      "dependency": "direct main",
+      "description": {
+        "name": "local_hero",
+        "sha256": "5c85451dd51ecd0e8d3656775fac9a6db82f296f200d9931217186d34fed6089",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.3.0"
+    },
     "logging": {
       "dependency": "direct main",
       "description": {
@@ -1169,6 +1189,16 @@
       "source": "hosted",
       "version": "5.4.4"
     },
+    "moform": {
+      "dependency": "direct main",
+      "description": {
+        "name": "moform",
+        "sha256": "4ef955b2422b0c7c676128b398e417b191647b6a1259d3928000a9a40c63f571",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.2.5"
+    },
     "nanoid2": {
       "dependency": "direct main",
       "description": {
@@ -1193,11 +1223,11 @@
       "dependency": "direct main",
       "description": {
         "name": "network_info_plus",
-        "sha256": "89bad7bf9614e78716f0f86c905fe2a850dbdcc00c377968d5260c49c2c6f2eb",
+        "sha256": "bf9e39e523e9951d741868dc33ac386b0bc24301e9b7c8a7d60dbc34879150a8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.1.0"
+      "version": "6.1.1"
     },
     "network_info_plus_platform_interface": {
       "dependency": "transitive",
@@ -1303,11 +1333,11 @@
       "dependency": "direct main",
       "description": {
         "name": "package_info_plus",
-        "sha256": "df3eb3e0aed5c1107bb0fdb80a8e82e778114958b1c5ac5644fb1ac9cae8a998",
+        "sha256": "da8d9ac8c4b1df253d1a328b7bf01ae77ef132833479ab40763334db13b91cce",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.1.0"
+      "version": "8.1.1"
     },
     "package_info_plus_platform_interface": {
       "dependency": "transitive",
@@ -1444,11 +1474,11 @@
       "dependency": "transitive",
       "description": {
         "name": "permission_handler_html",
-        "sha256": "af26edbbb1f2674af65a8f4b56e1a6f526156bc273d0e65dd8075fab51c78851",
+        "sha256": "38f000e83355abb3392140f6bc3030660cfaef189e1f87824facb76300b4ff24",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.1.3+2"
+      "version": "0.1.3+5"
     },
     "permission_handler_platform_interface": {
       "dependency": "transitive",
@@ -1485,11 +1515,11 @@
       "dependency": "transitive",
       "description": {
         "name": "photo_manager",
-        "sha256": "f5ef2618870e9a50d8bfeb81a02c242d580ae8614bd5ea9e1b80dbb7e49d4260",
+        "sha256": "ebe91591ec4148ddb4864352b2612a9c9e70c02384d27c8672d8ab604c7021e6",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.6.1"
+      "version": "3.6.2"
     },
     "photo_manager_image_provider": {
       "dependency": "transitive",
@@ -1625,11 +1655,11 @@
       "dependency": "direct dev",
       "description": {
         "name": "refena_inspector",
-        "sha256": "c7c93884392493dd6a0ef8762eaaf6a45a64480b11f22f48b8547ef52916496b",
+        "sha256": "717a19f70d9667e2459fd8dfd6a72b1306bd2c04bfc255bada4f2eb429ca4757",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.2"
+      "version": "2.0.3"
     },
     "refena_inspector_client": {
       "dependency": "direct main",
@@ -1645,11 +1675,11 @@
       "dependency": "direct main",
       "description": {
         "name": "rhttp",
-        "sha256": "92fb57dea6338370efe1e4e2101e8b521f91f15bc60ef6908469b4392dd9803a",
+        "sha256": "3deabc6c3384b4efa252dfb4a5059acc6530117fdc1b10f5f67ff9768c9af75a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.9.1"
+      "version": "0.10.0"
     },
     "routerino": {
       "dependency": "direct main",
@@ -1765,21 +1795,21 @@
       "dependency": "direct main",
       "description": {
         "name": "shared_preferences",
-        "sha256": "746e5369a43170c25816cc472ee016d3a66bc13fcf430c0bc41ad7b4b2922051",
+        "sha256": "846849e3e9b68f3ef4b60c60cf4b3e02e9321bc7f4d8c4692cf87ffa82fc8a3a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.3.2"
+      "version": "2.5.2"
     },
     "shared_preferences_android": {
       "dependency": "transitive",
       "description": {
         "name": "shared_preferences_android",
-        "sha256": "3b9febd815c9ca29c9e3520d50ec32f49157711e143b7a4ca039eb87e8ade5ab",
+        "sha256": "a768fc8ede5f0c8e6150476e14f38e2417c0864ca36bb4582be8e21925a03c22",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.3.3"
+      "version": "2.4.6"
     },
     "shared_preferences_foundation": {
       "dependency": "transitive",
@@ -1901,31 +1931,31 @@
       "dependency": "direct main",
       "description": {
         "name": "slang",
-        "sha256": "b04db2dbaf927b28600a2f8a272a3bf2ae309556dcc5d6beb02d66af0be39e4c",
+        "sha256": "4cdc3d8f4b384dbc56d94c87a5371d4a584460d82a74e18247ec690a0e369ff2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.1.0"
+      "version": "4.4.0"
     },
     "slang_build_runner": {
       "dependency": "direct dev",
       "description": {
         "name": "slang_build_runner",
-        "sha256": "6338653769ab088ad222e84b1f382fffb867a9a3ead802960aa4d0ab45a62f5f",
+        "sha256": "2111b409ca65b0adf33db02f21cbe05eb557af920edc71038e2133657ed451c4",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.1.0"
+      "version": "4.4.0"
     },
     "slang_flutter": {
       "dependency": "direct main",
       "description": {
         "name": "slang_flutter",
-        "sha256": "59988f37bb8b50d96ee46832a8a389036c0da26c04b1b1d4aa6690c00f70eccf",
+        "sha256": "819637a23348adbc4f4e8faee3f274d8908f9af31d57bf1e277cd730b14bacde",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.1.0"
+      "version": "4.4.0"
     },
     "source_gen": {
       "dependency": "transitive",
@@ -2071,11 +2101,11 @@
       "dependency": "transitive",
       "description": {
         "name": "time",
-        "sha256": "ad8e018a6c9db36cb917a031853a1aae49467a93e0d464683e029537d848c221",
+        "sha256": "370572cf5d1e58adcb3e354c47515da3f7469dac3a95b447117e728e7be6f461",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.4"
+      "version": "2.1.5"
     },
     "timing": {
       "dependency": "transitive",
@@ -2161,11 +2191,11 @@
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_linux",
-        "sha256": "e2b9622b4007f97f504cd64c0128309dfb978ae66adbe944125ed9e1750f06af",
+        "sha256": "4e9ba368772369e3e08f231d2301b4ef72b9ff87c31192ef471b380ef29a4935",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.2.0"
+      "version": "3.2.1"
     },
     "url_launcher_macos": {
       "dependency": "transitive",
@@ -2231,11 +2261,11 @@
       "dependency": "transitive",
       "description": {
         "name": "vector_graphics_compiler",
-        "sha256": "26d520739b7c6b5d2a2b3274427874a8390831fd4cd5bb8cfbd7d913477d3a2e",
+        "sha256": "ab9ff38fc771e9ee1139320adbe3d18a60327370c218c60752068ebee4b49ab1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.14"
+      "version": "1.1.15"
     },
     "vector_math": {
       "dependency": "transitive",
@@ -2271,11 +2301,11 @@
       "dependency": "transitive",
       "description": {
         "name": "video_player_avfoundation",
-        "sha256": "cd5ab8a8bc0eab65ab0cea40304097edc46da574c8c1ecdee96f28cd8ef3792f",
+        "sha256": "0b146e5d82e886ff43e5a46c6bcbe390761b802864a6e2503eb612d69a405dfa",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.6.2"
+      "version": "2.6.3"
     },
     "video_player_platform_interface": {
       "dependency": "transitive",
@@ -2391,11 +2421,11 @@
       "dependency": "direct main",
       "description": {
         "name": "wechat_assets_picker",
-        "sha256": "c7d925dfe0f94666a35d4a9791f6dfcb6ff137eb040057adbddd1638f50e65c2",
+        "sha256": "65104fff598394fcf1c9a75a8a65a7aa9687485534b44d6e85275774d015df45",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.3.3"
+      "version": "9.5.0"
     },
     "wechat_picker_library": {
       "dependency": "transitive",
