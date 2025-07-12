From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyflix: 1.0.0 -> 1.4.886
Date: Sat, 12 Jul 2025 21:28:34 +0000
Message-ID: <424683.patch.1970b14eac13@nixpkgs.nixlore.dev>
In-Reply-To: <424683@nixpkgs.nixlore.dev>
References: <424683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424683/commits/1970b14eac134cc1430786c8ceec00d593ffac56
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyflix/package.nix       |  67 +++-
 pkgs/by-name/je/jellyflix/pubspec.lock.json | 408 +++++++++++---------
 2 files changed, 282 insertions(+), 193 deletions(-)

diff --git a/pkgs/by-name/je/jellyflix/package.nix b/pkgs/by-name/je/jellyflix/package.nix
index 5a2b86e90494..15a20de0fa00 100644
--- a/pkgs/by-name/je/jellyflix/package.nix
+++ b/pkgs/by-name/je/jellyflix/package.nix
@@ -1,23 +1,32 @@
 {
   lib,
-  flutter327,
+  stdenv,
+  flutter332,
   fetchFromGitHub,
   makeDesktopItem,
   copyDesktopItems,
+  alsa-lib,
   mpv-unwrapped,
 }:
-flutter327.buildFlutterApplication rec {
+flutter332.buildFlutterApplication rec {
   pname = "jellyflix";
-  version = "1.0.0";
+  version = "1.4.886";
 
   src = fetchFromGitHub {
     owner = "jellyflix-app";
     repo = "jellyflix";
     tag = version;
-    hash = "sha256-jqMjKpUOcL4hElEWM1mrQaoraZPj0aUNt2hGLw39inc=";
+    hash = "sha256-1kQIHUHDRKuJbqrYo40vjmcxSTPEi5uVUSi2MCKk6qA=";
   };
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
+  postPatch = ''
+    substituteInPlace lib/services/api_service.dart \
+      --replace-fail "} on DioException catch (_) {
+          return _.response!.statusCode ?? 400;" "} on DioException catch (e) {
+          return e.response!.statusCode ?? 400;"
+  '';
+
   postInstall = ''
     install -Dm644 $src/assets/icon/icon.png $out/share/icons/hicolor/scalable/apps/jellyflix.png
   '';
@@ -27,21 +36,51 @@ flutter327.buildFlutterApplication rec {
   ];
 
   buildInputs = [
+    alsa-lib
     mpv-unwrapped
   ];
 
-  gitHashes = {
-    filter_list = "sha256-/KgFLeoBTC3yq77esDqXwqP97+BcO3msYKki86OJEj0=";
-    tentacle = "sha256-30a4Vn8wL0TdboSYPm1W+hRqXSsuID0gNOVnNe3KmPE=";
-    media_kit = "sha256-7ER60VqnXN1diIg/y8nuJWgX3N0viWBq0g+2FsGEwFM=";
-    media_kit_video = "sha256-7ER60VqnXN1diIg/y8nuJWgX3N0viWBq0g+2FsGEwFM=";
-    media_kit_libs_video = "sha256-7ER60VqnXN1diIg/y8nuJWgX3N0viWBq0g+2FsGEwFM=";
-    media_kit_libs_android_video = "sha256-7ER60VqnXN1diIg/y8nuJWgX3N0viWBq0g+2FsGEwFM=";
-    media_kit_libs_ios_video = "sha256-7ER60VqnXN1diIg/y8nuJWgX3N0viWBq0g+2FsGEwFM=";
-    media_kit_libs_macos_video = "sha256-7ER60VqnXN1diIg/y8nuJWgX3N0viWBq0g+2FsGEwFM=";
-    media_kit_libs_windows_video = "sha256-7ER60VqnXN1diIg/y8nuJWgX3N0viWBq0g+2FsGEwFM=";
+  customSourceBuilders = {
+    volume_controller =
+      { version, src, ... }:
+      stdenv.mkDerivation {
+        pname = "volume_controller";
+        inherit version src;
+        inherit (src) passthru;
+
+        postPatch = ''
+          substituteInPlace linux/CMakeLists.txt \
+            --replace-fail '# ALSA dependency for volume control' 'find_package(PkgConfig REQUIRED)' \
+            --replace-fail 'find_package(ALSA REQUIRED)' 'pkg_check_modules(ALSA REQUIRED alsa)'
+        '';
+
+        installPhase = ''
+          runHook preInstall
+
+          mkdir $out
+          cp -r ./* $out/
+
+          runHook postInstall
+        '';
+      };
   };
 
+  gitHashes =
+    let
+      media_kit-hash = "sha256-8dIiEeeBQOGST9kGHSp15Cdg377AQeBynbvWPAnGbJc=";
+    in
+    {
+      filter_list = "sha256-cYnsujNMC6n9hZNHcbOevXWh54+jPeuHEUbdt1mDgP8=";
+      tentacle = "sha256-30a4Vn8wL0TdboSYPm1W+hRqXSsuID0gNOVnNe3KmPE=";
+      media_kit = media_kit-hash;
+      media_kit_video = media_kit-hash;
+      media_kit_libs_video = media_kit-hash;
+      media_kit_libs_android_video = media_kit-hash;
+      media_kit_libs_ios_video = media_kit-hash;
+      media_kit_libs_macos_video = media_kit-hash;
+      media_kit_libs_windows_video = media_kit-hash;
+    };
+
   desktopItems = [
     (makeDesktopItem {
       name = "jellyflix";
diff --git a/pkgs/by-name/je/jellyflix/pubspec.lock.json b/pkgs/by-name/je/jellyflix/pubspec.lock.json
index 506219f3e999..598b04d1b91d 100644
--- a/pkgs/by-name/je/jellyflix/pubspec.lock.json
+++ b/pkgs/by-name/je/jellyflix/pubspec.lock.json
@@ -4,27 +4,27 @@
             "dependency": "transitive",
             "description": {
                 "name": "_fe_analyzer_shared",
-                "sha256": "f256b0c0ba6c7577c15e2e4e114755640a875e885099367bf6e012b19314c834",
+                "sha256": "16e298750b6d0af7ce8a3ba7c18c69c3785d11b15ec83f6dcd0ad2a0009b3cab",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "72.0.0"
+            "version": "76.0.0"
         },
         "_macros": {
             "dependency": "transitive",
             "description": "dart",
             "source": "sdk",
-            "version": "0.3.2"
+            "version": "0.3.3"
         },
         "analyzer": {
             "dependency": "transitive",
             "description": {
                 "name": "analyzer",
-                "sha256": "b652861553cd3990d8ed361f7979dc6d7053a9ac8843fa73820ab68ce5410139",
+                "sha256": "1f14db053a8c23e260789e9b0980fa27f2680dd640932cae5e1137cce0e46e1e",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "6.7.0"
+            "version": "6.11.0"
         },
         "analyzer_plugin": {
             "dependency": "transitive",
@@ -40,101 +40,101 @@
             "dependency": "transitive",
             "description": {
                 "name": "archive",
-                "sha256": "6199c74e3db4fbfbd04f66d739e72fe11c8a8957d5f219f1f4482dbde6420b5a",
+                "sha256": "2fde1607386ab523f7a36bb3e7edb43bd58e6edaf2ffb29d8a6d578b297fdbbd",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "4.0.2"
+            "version": "4.0.7"
         },
         "args": {
             "dependency": "transitive",
             "description": {
                 "name": "args",
-                "sha256": "bf9f5caeea8d8fe6721a9c358dd8a5c1947b27f1cfaa18b39c301273594919e6",
+                "sha256": "d0481093c50b1da8910eb0bb301626d4d8eb7284aa739614d2b394ee09e3ea04",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "2.6.0"
+            "version": "2.7.0"
         },
         "async": {
             "dependency": "direct main",
             "description": {
                 "name": "async",
-                "sha256": "947bfcf187f74dbc5e146c9eb9c0f10c9f8b30743e341481c1e2ed3ecc18c20c",
+                "sha256": "758e6d74e971c3e5aceb4110bfd6698efc7f501675bcfe0c775459a8140750eb",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "2.11.0"
+            "version": "2.13.0"
         },
         "boolean_selector": {
             "dependency": "transitive",
             "description": {
                 "name": "boolean_selector",
-                "sha256": "6cfb5af12253eaf2b368f07bacc5a80d1301a071c73360d746b7f2e32d762c66",
+                "sha256": "8aab1771e1243a5063b8b0ff68042d67334e3feab9e95b9490f9a6ebf73b42ea",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "2.1.1"
+            "version": "2.1.2"
         },
         "build": {
             "dependency": "transitive",
             "description": {
                 "name": "build",
-                "sha256": "80184af8b6cb3e5c1c4ec6d8544d27711700bc3e6d2efad04238c7b5290889f0",
+                "sha256": "cef23f1eda9b57566c81e2133d196f8e3df48f244b317368d65c5943d91148f0",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "2.4.1"
+            "version": "2.4.2"
         },
         "build_config": {
             "dependency": "transitive",
             "description": {
                 "name": "build_config",
-                "sha256": "bf80fcfb46a29945b423bd9aad884590fb1dc69b330a4d4700cac476af1708d1",
+                "sha256": "4ae2de3e1e67ea270081eaee972e1bd8f027d459f249e0f1186730784c2e7e33",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "1.1.1"
+            "version": "1.1.2"
         },
         "build_daemon": {
             "dependency": "transitive",
             "description": {
                 "name": "build_daemon",
-                "sha256": "79b2aef6ac2ed00046867ed354c88778c9c0f029df8a20fe10b5436826721ef9",
+                "sha256": "8e928697a82be082206edb0b9c99c5a4ad6bc31c9e9b8b2f291ae65cd4a25daa",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "4.0.2"
+            "version": "4.0.4"
         },
         "build_resolvers": {
             "dependency": "transitive",
             "description": {
                 "name": "build_resolvers",
-                "sha256": "339086358431fa15d7eca8b6a36e5d783728cf025e559b834f4609a1fcfb7b0a",
+                "sha256": "b9e4fda21d846e192628e7a4f6deda6888c36b5b69ba02ff291a01fd529140f0",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "2.4.2"
+            "version": "2.4.4"
         },
         "build_runner": {
             "dependency": "direct dev",
             "description": {
                 "name": "build_runner",
-                "sha256": "028819cfb90051c6b5440c7e574d1896f8037e3c96cf17aaeb054c9311cfbf4d",
+                "sha256": "058fe9dce1de7d69c4b84fada934df3e0153dd000758c4d65964d0166779aa99",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "2.4.13"
+            "version": "2.4.15"
         },
         "build_runner_core": {
             "dependency": "transitive",
             "description": {
                 "name": "build_runner_core",
-                "sha256": "f8126682b87a7282a339b871298cc12009cb67109cfa1614d6436fb0289193e0",
+                "sha256": "22e3aa1c80e0ada3722fe5b63fd43d9c8990759d0a2cf489c8c5d7b2bdebc021",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "7.3.2"
+            "version": "8.0.0"
         },
         "built_collection": {
             "dependency": "direct main",
@@ -150,11 +150,11 @@
             "dependency": "transitive",
             "description": {
                 "name": "built_value",
-                "sha256": "28a712df2576b63c6c005c465989a348604960c0958d28be5303ba9baa841ac2",
+                "sha256": "ea90e81dc4a25a043d9bee692d20ed6d1c4a1662a28c03a96417446c093ed6b4",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "8.9.3"
+            "version": "8.9.5"
         },
         "cached_network_image": {
             "dependency": "direct main",
@@ -190,11 +190,11 @@
             "dependency": "transitive",
             "description": {
                 "name": "characters",
-                "sha256": "04a925763edad70e8443c99234dc3328f442e811f1d8fd1a72f1c8ad0f69a605",
+                "sha256": "f71061c654a3380576a52b451dd5532377954cf9dbd272a78fc8479606670803",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "1.3.0"
+            "version": "1.4.0"
         },
         "checked_yaml": {
             "dependency": "transitive",
@@ -230,11 +230,11 @@
             "dependency": "transitive",
             "description": {
                 "name": "clock",
-                "sha256": "cb6d7f03e1de671e34607e909a7213e31d7752be4fb66a86d29fe1eb14bfb5cf",
+                "sha256": "fddb70d9b5277016c77a80201021d40a2247104d9f4aa7bab7157b7e3f05b84b",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "1.1.1"
+            "version": "1.1.2"
         },
         "code_builder": {
             "dependency": "transitive",
@@ -250,21 +250,21 @@
             "dependency": "transitive",
             "description": {
                 "name": "collection",
-                "sha256": "ee67cb0715911d28db6bf4af1026078bd6f0128b07a5f66fb2ed94ec6783c09a",
+                "sha256": "2f5709ae4d3d59dd8f7cd309b4e023046b57d8a6c82130785d2b0e5868084e76",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "1.18.0"
+            "version": "1.19.1"
         },
         "connectivity_plus": {
             "dependency": "direct main",
             "description": {
                 "name": "connectivity_plus",
-                "sha256": "e0817759ec6d2d8e57eb234e6e57d2173931367a865850c7acea40d4b4f9c27d",
+                "sha256": "051849e2bd7c7b3bc5844ea0d096609ddc3a859890ec3a9ac4a65a2620cc1f99",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "6.1.1"
+            "version": "6.1.4"
         },
         "connectivity_plus_platform_interface": {
             "dependency": "transitive",
@@ -296,6 +296,16 @@
             "source": "hosted",
             "version": "3.0.6"
         },
+        "csslib": {
+            "dependency": "transitive",
+            "description": {
+                "name": "csslib",
+                "sha256": "09bad715f418841f976c77db72d5398dc1253c21fb9c0c7f0b0b985860b2d58e",
+                "url": "https://pub.dev"
+            },
+            "source": "hosted",
+            "version": "1.0.2"
+        },
         "custom_lint": {
             "dependency": "direct dev",
             "description": {
@@ -330,21 +340,21 @@
             "dependency": "transitive",
             "description": {
                 "name": "dart_style",
-                "sha256": "7856d364b589d1f08986e140938578ed36ed948581fbc3bc9aef1805039ac5ab",
+                "sha256": "7306ab8a2359a48d22310ad823521d723acfed60ee1f7e37388e8986853b6820",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "2.3.7"
+            "version": "2.3.8"
         },
         "dbus": {
             "dependency": "transitive",
             "description": {
                 "name": "dbus",
-                "sha256": "365c771ac3b0e58845f39ec6deebc76e3276aa9922b0cc60840712094d9047ac",
+                "sha256": "79e0c23480ff85dc68de79e2cd6334add97e48f7f4865d17686dd6ea81a47e8c",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "0.7.10"
+            "version": "0.7.11"
         },
         "device_info_plus": {
             "dependency": "direct main",
@@ -370,51 +380,51 @@
             "dependency": "direct main",
             "description": {
                 "name": "dio",
-                "sha256": "5598aa796bbf4699afd5c67c0f5f6e2ed542afc956884b9cd58c306966efc260",
+                "sha256": "253a18bbd4851fecba42f7343a1df3a9a4c1d31a2c1b37e221086b4fa8c8dbc9",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "5.7.0"
+            "version": "5.8.0+1"
         },
         "dio_web_adapter": {
             "dependency": "transitive",
             "description": {
                 "name": "dio_web_adapter",
-                "sha256": "33259a9276d6cea88774a0000cfae0d861003497755969c92faa223108620dc8",
+                "sha256": "7586e476d70caecaf1686d21eee7247ea43ef5c345eab9e0cc3583ff13378d78",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "2.0.0"
+            "version": "2.1.1"
         },
         "dots_indicator": {
             "dependency": "direct main",
             "description": {
                 "name": "dots_indicator",
-                "sha256": "58b6a365744aa62aa1b70c4ea29e5106fbe064f5edaf7e9652e9b856edbfd9bb",
+                "sha256": "2a53e0321a3f0d87e38ef30f6e9ff1deb5d6c0e2c5708e057d26cdaa94a95f10",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "3.0.0"
+            "version": "3.1.0"
         },
         "fake_async": {
             "dependency": "transitive",
             "description": {
                 "name": "fake_async",
-                "sha256": "511392330127add0b769b75a987850d136345d9227c6b94c96a04cf4a391bf78",
+                "sha256": "5368f224a74523e8d2e7399ea1638b37aecfca824a3cc4dfdf77bf1fa905ac44",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "1.3.1"
+            "version": "1.3.3"
         },
         "ffi": {
             "dependency": "transitive",
             "description": {
                 "name": "ffi",
-                "sha256": "16ed7b077ef01ad6170a3d0c57caa4a112a38d7a2ed5602e0aca9ca6f3d98da6",
+                "sha256": "289279317b4b16eb2bb7e271abccd4bf84ec9bdcbe999e278a94b804f5630418",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "2.1.3"
+            "version": "2.1.4"
         },
         "file": {
             "dependency": "transitive",
@@ -426,12 +436,22 @@
             "source": "hosted",
             "version": "7.0.1"
         },
+        "file_saver": {
+            "dependency": "direct main",
+            "description": {
+                "name": "file_saver",
+                "sha256": "017a127de686af2d2fbbd64afea97052d95f2a0f87d19d25b87e097407bf9c1e",
+                "url": "https://pub.dev"
+            },
+            "source": "hosted",
+            "version": "0.2.14"
+        },
         "filter_list": {
             "dependency": "direct main",
             "description": {
                 "path": ".",
                 "ref": "HEAD",
-                "resolved-ref": "e0d861d51682f5d6080227b20f201a8f85395377",
+                "resolved-ref": "4a7510a8cc183c7a72973f6bc7b1ba8fda3717fb",
                 "url": "https://github.com/TheAlphamerc/filterlist.git"
             },
             "source": "git",
@@ -477,11 +497,11 @@
             "dependency": "direct main",
             "description": {
                 "name": "flutter_downloader",
-                "sha256": "b6da5495b6258aa7c243d0f0a5281e3430b385bccac11cc508f981e653b25aa6",
+                "sha256": "93a9ddbd561f8a3f5483b4189453fba145a0a1014a88143c96a966296b78a118",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "1.11.8"
+            "version": "1.12.0"
         },
         "flutter_hooks": {
             "dependency": "direct main",
@@ -533,21 +553,21 @@
             "dependency": "direct main",
             "description": {
                 "name": "flutter_secure_storage",
-                "sha256": "1913841ac4c7bf57cd2e05b717e1fbff7841b542962feff827b16525a781b3e4",
+                "sha256": "9cad52d75ebc511adfae3d447d5d13da15a55a92c9410e50f67335b6d21d16ea",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "9.2.3"
+            "version": "9.2.4"
         },
         "flutter_secure_storage_linux": {
             "dependency": "transitive",
             "description": {
                 "name": "flutter_secure_storage_linux",
-                "sha256": "bf7404619d7ab5c0a1151d7c4e802edad8f33535abfbeff2f9e1fe1274e2d705",
+                "sha256": "be76c1d24a97d0b98f8b54bce6b481a380a6590df992d0098f868ad54dc8f688",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "1.2.2"
+            "version": "1.2.3"
         },
         "flutter_secure_storage_macos": {
             "dependency": "transitive",
@@ -601,6 +621,16 @@
             "source": "sdk",
             "version": "0.0.0"
         },
+        "flutter_widget_from_html_core": {
+            "dependency": "direct main",
+            "description": {
+                "name": "flutter_widget_from_html_core",
+                "sha256": "b1048fd119a14762e2361bd057da608148a895477846d6149109b2151d2f7abf",
+                "url": "https://pub.dev"
+            },
+            "source": "hosted",
+            "version": "0.15.2"
+        },
         "freezed_annotation": {
             "dependency": "transitive",
             "description": {
@@ -625,11 +655,11 @@
             "dependency": "transitive",
             "description": {
                 "name": "glob",
-                "sha256": "0e7014b3b7d4dac1ca4d6114f82bf1782ee86745b9b42a92c9289c23d8a0ab63",
+                "sha256": "c3f1ee72c96f8f78935e18aa8cecced9ab132419e8625dc187e1c2408efc20de",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "2.1.2"
+            "version": "2.1.3"
         },
         "go_router": {
             "dependency": "direct main",
@@ -695,21 +725,31 @@
             "dependency": "transitive",
             "description": {
                 "name": "hotreloader",
-                "sha256": "ed56fdc1f3a8ac924e717257621d09e9ec20e308ab6352a73a50a1d7a4d9158e",
+                "sha256": "bc167a1163807b03bada490bfe2df25b0d744df359227880220a5cbd04e5734b",
+                "url": "https://pub.dev"
+            },
+            "source": "hosted",
+            "version": "4.3.0"
+        },
+        "html": {
+            "dependency": "transitive",
+            "description": {
+                "name": "html",
+                "sha256": "6d1264f2dffa1b1101c25a91dff0dc2daee4c18e87cd8538729773c073dbf602",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "4.2.0"
+            "version": "0.15.6"
         },
         "http": {
             "dependency": "transitive",
             "description": {
                 "name": "http",
-                "sha256": "b9c29a161230ee03d3ccf545097fccd9b87a5264228c5d348202e0f0c28f9010",
+                "sha256": "2c11f3f94c687ee9bad77c171151672986360b2b001d109814ee7140b2cf261b",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "1.2.2"
+            "version": "1.4.0"
         },
         "http_multi_server": {
             "dependency": "transitive",
@@ -725,31 +765,31 @@
             "dependency": "transitive",
             "description": {
                 "name": "http_parser",
-                "sha256": "2aa08ce0341cc9b354a498388e30986515406668dbcc4f7c950c3e715496693b",
+                "sha256": "178d74305e7866013777bab2c3d8726205dc5a4dd935297175b19a23a2e66571",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "4.0.2"
+            "version": "4.1.2"
         },
         "image": {
             "dependency": "transitive",
             "description": {
                 "name": "image",
-                "sha256": "8346ad4b5173924b5ddddab782fc7d8a6300178c8b1dc427775405a01701c4a6",
+                "sha256": "4e973fcf4caae1a4be2fa0a13157aa38a8f9cb049db6529aa00b4d71abc4d928",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "4.5.2"
+            "version": "4.5.4"
         },
         "intl": {
             "dependency": "direct main",
             "description": {
                 "name": "intl",
-                "sha256": "d6f56758b7d3014a48af9701c085700aac781a92a87a62b1333b46d8879661cf",
+                "sha256": "3df61194eb431efc39c4ceba583b95633a403f46c9fd341e550ce0bfa50e9aa5",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "0.19.0"
+            "version": "0.20.2"
         },
         "io": {
             "dependency": "transitive",
@@ -765,11 +805,11 @@
             "dependency": "transitive",
             "description": {
                 "name": "js",
-                "sha256": "c1b2e9b5ea78c45e1a0788d29606ba27dc5f71f019f32ca5140f61ef071838cf",
+                "sha256": "53385261521cc4a0c4658fd0ad07a7d14591cf8fc33abbceae306ddb974888dc",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "0.7.1"
+            "version": "0.7.2"
         },
         "json_annotation": {
             "dependency": "transitive",
@@ -785,21 +825,21 @@
             "dependency": "transitive",
             "description": {
                 "name": "leak_tracker",
-                "sha256": "3f87a60e8c63aecc975dda1ceedbc8f24de75f09e4856ea27daf8958f2f0ce05",
+                "sha256": "6bb818ecbdffe216e81182c2f0714a2e62b593f4a4f13098713ff1685dfb6ab0",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "10.0.5"
+            "version": "10.0.9"
         },
         "leak_tracker_flutter_testing": {
             "dependency": "transitive",
             "description": {
                 "name": "leak_tracker_flutter_testing",
-                "sha256": "932549fb305594d82d7183ecd9fa93463e9914e1b67cacc34bc40906594a1806",
+                "sha256": "f8b613e7e6a13ec79cfdc0e97638fddb3ab848452eff057653abd3edba760573",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "3.0.5"
+            "version": "3.0.9"
         },
         "leak_tracker_testing": {
             "dependency": "transitive",
@@ -845,21 +885,31 @@
             "dependency": "transitive",
             "description": {
                 "name": "macros",
-                "sha256": "0acaed5d6b7eab89f63350bccd82119e6c602df0f391260d0e32b5e23db79536",
+                "sha256": "1d9e801cd66f7ea3663c45fc708450db1fa57f988142c64289142c9b7ee80656",
+                "url": "https://pub.dev"
+            },
+            "source": "hosted",
+            "version": "0.1.3-main.0"
+        },
+        "markdown": {
+            "dependency": "direct main",
+            "description": {
+                "name": "markdown",
+                "sha256": "935e23e1ff3bc02d390bad4d4be001208ee92cc217cb5b5a6c19bc14aaa318c1",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "0.1.2-main.4"
+            "version": "7.3.0"
         },
         "matcher": {
             "dependency": "transitive",
             "description": {
                 "name": "matcher",
-                "sha256": "d2323aa2060500f906aa31a895b4030b6da3ebdcc5619d14ce1aada65cd161cb",
+                "sha256": "dc58c723c3c24bf8d3e2d3ad3f2f9d7bd9cf43ec6feaa64181775e60190153f2",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "0.12.16+1"
+            "version": "0.12.17"
         },
         "material_color_utilities": {
             "dependency": "transitive",
@@ -876,29 +926,29 @@
             "description": {
                 "path": "media_kit",
                 "ref": "main",
-                "resolved-ref": "443c5311156d2996abe68bb68c561c9f2494cf23",
+                "resolved-ref": "e95d9f7c75f5c456d05370ced9b0a00db9b5a5d8",
                 "url": "https://github.com/jellyflix-app/media-kit.git"
             },
             "source": "git",
-            "version": "1.1.11"
+            "version": "1.2.0"
         },
         "media_kit_libs_android_video": {
             "dependency": "direct overridden",
             "description": {
                 "path": "libs/android/media_kit_libs_android_video",
                 "ref": "main",
-                "resolved-ref": "443c5311156d2996abe68bb68c561c9f2494cf23",
+                "resolved-ref": "e95d9f7c75f5c456d05370ced9b0a00db9b5a5d8",
                 "url": "https://github.com/jellyflix-app/media-kit.git"
             },
             "source": "git",
-            "version": "1.3.6"
+            "version": "1.3.7"
         },
         "media_kit_libs_ios_video": {
             "dependency": "direct overridden",
             "description": {
                 "path": "libs/ios/media_kit_libs_ios_video",
                 "ref": "main",
-                "resolved-ref": "443c5311156d2996abe68bb68c561c9f2494cf23",
+                "resolved-ref": "e95d9f7c75f5c456d05370ced9b0a00db9b5a5d8",
                 "url": "https://github.com/jellyflix-app/media-kit.git"
             },
             "source": "git",
@@ -908,18 +958,18 @@
             "dependency": "transitive",
             "description": {
                 "name": "media_kit_libs_linux",
-                "sha256": "e186891c31daa6bedab4d74dcdb4e8adfccc7d786bfed6ad81fe24a3b3010310",
+                "sha256": "2b473399a49ec94452c4d4ae51cfc0f6585074398d74216092bf3d54aac37ecf",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "1.1.3"
+            "version": "1.2.1"
         },
         "media_kit_libs_macos_video": {
             "dependency": "direct overridden",
             "description": {
                 "path": "libs/macos/media_kit_libs_macos_video",
                 "ref": "main",
-                "resolved-ref": "443c5311156d2996abe68bb68c561c9f2494cf23",
+                "resolved-ref": "e95d9f7c75f5c456d05370ced9b0a00db9b5a5d8",
                 "url": "https://github.com/jellyflix-app/media-kit.git"
             },
             "source": "git",
@@ -930,43 +980,43 @@
             "description": {
                 "path": "libs/universal/media_kit_libs_video",
                 "ref": "main",
-                "resolved-ref": "443c5311156d2996abe68bb68c561c9f2494cf23",
+                "resolved-ref": "e95d9f7c75f5c456d05370ced9b0a00db9b5a5d8",
                 "url": "https://github.com/jellyflix-app/media-kit.git"
             },
             "source": "git",
-            "version": "1.0.5"
+            "version": "1.0.6"
         },
         "media_kit_libs_windows_video": {
             "dependency": "direct overridden",
             "description": {
                 "path": "libs/windows/media_kit_libs_windows_video",
                 "ref": "main",
-                "resolved-ref": "443c5311156d2996abe68bb68c561c9f2494cf23",
+                "resolved-ref": "e95d9f7c75f5c456d05370ced9b0a00db9b5a5d8",
                 "url": "https://github.com/jellyflix-app/media-kit.git"
             },
             "source": "git",
-            "version": "1.0.10"
+            "version": "1.0.11"
         },
         "media_kit_video": {
             "dependency": "direct main",
             "description": {
                 "path": "media_kit_video",
                 "ref": "main",
-                "resolved-ref": "443c5311156d2996abe68bb68c561c9f2494cf23",
+                "resolved-ref": "e95d9f7c75f5c456d05370ced9b0a00db9b5a5d8",
                 "url": "https://github.com/jellyflix-app/media-kit.git"
             },
             "source": "git",
-            "version": "1.2.5"
+            "version": "1.3.0"
         },
         "meta": {
             "dependency": "transitive",
             "description": {
                 "name": "meta",
-                "sha256": "bdb68674043280c3428e9ec998512fb681678676b3c54e773629ffe74419f8c7",
+                "sha256": "e3641ec5d63ebf0d9b41bd43201a66e3fc79a65db5f61fc181f04cd27aab950c",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "1.15.0"
+            "version": "1.16.0"
         },
         "mime": {
             "dependency": "transitive",
@@ -1022,41 +1072,41 @@
             "dependency": "transitive",
             "description": {
                 "name": "package_config",
-                "sha256": "92d4488434b520a62570293fbd33bb556c7d49230791c1b4bbd973baf6d2dc67",
+                "sha256": "f096c55ebb7deb7e384101542bfba8c52696c1b56fca2eb62827989ef2353bbc",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "2.1.1"
+            "version": "2.2.0"
         },
         "package_info_plus": {
             "dependency": "direct main",
             "description": {
                 "name": "package_info_plus",
-                "sha256": "70c421fe9d9cc1a9a7f3b05ae56befd469fe4f8daa3b484823141a55442d858d",
+                "sha256": "7976bfe4c583170d6cdc7077e3237560b364149fcd268b5f53d95a991963b191",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "8.1.2"
+            "version": "8.3.0"
         },
         "package_info_plus_platform_interface": {
             "dependency": "transitive",
             "description": {
                 "name": "package_info_plus_platform_interface",
-                "sha256": "a5ef9986efc7bf772f2696183a3992615baa76c1ffb1189318dd8803778fb05b",
+                "sha256": "6c935fb612dff8e3cc9632c2b301720c77450a126114126ffaafe28d2e87956c",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "3.0.2"
+            "version": "3.2.0"
         },
         "path": {
             "dependency": "transitive",
             "description": {
                 "name": "path",
-                "sha256": "087ce49c3f0dc39180befefc60fdb4acd8f8620e5682fe2476afd0b3688bb4af",
+                "sha256": "75cca69d1490965be98c73ceaea117e8a04dd21217b37b292c9ddbec0d955bc5",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "1.9.0"
+            "version": "1.9.1"
         },
         "path_provider": {
             "dependency": "direct main",
@@ -1072,11 +1122,11 @@
             "dependency": "transitive",
             "description": {
                 "name": "path_provider_android",
-                "sha256": "4adf4fd5423ec60a29506c76581bc05854c55e3a0b72d35bb28d661c9686edf2",
+                "sha256": "d0d310befe2c8ab9e7f393288ccbb11b60c019c6b5afc21973eeee4dda2b35e9",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "2.2.15"
+            "version": "2.2.17"
         },
         "path_provider_foundation": {
             "dependency": "transitive",
@@ -1122,31 +1172,31 @@
             "dependency": "direct main",
             "description": {
                 "name": "permission_handler",
-                "sha256": "18bf33f7fefbd812f37e72091a15575e72d5318854877e0e4035a24ac1113ecb",
+                "sha256": "59adad729136f01ea9e35a48f5d1395e25cba6cea552249ddbe9cf950f5d7849",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "11.3.1"
+            "version": "11.4.0"
         },
         "permission_handler_android": {
             "dependency": "transitive",
             "description": {
                 "name": "permission_handler_android",
-                "sha256": "71bbecfee799e65aff7c744761a57e817e73b738fedf62ab7afd5593da21f9f1",
+                "sha256": "d3971dcdd76182a0c198c096b5db2f0884b0d4196723d21a866fc4cdea057ebc",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "12.0.13"
+            "version": "12.1.0"
         },
         "permission_handler_apple": {
             "dependency": "transitive",
             "description": {
                 "name": "permission_handler_apple",
-                "sha256": "e6f6d73b12438ef13e648c4ae56bd106ec60d17e90a59c4545db6781229082a0",
+                "sha256": "f000131e755c54cf4d84a5d8bd6e4149e262cc31c5a8b1d698de1ac85fa41023",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "9.4.5"
+            "version": "9.4.7"
         },
         "permission_handler_html": {
             "dependency": "transitive",
@@ -1162,11 +1212,11 @@
             "dependency": "transitive",
             "description": {
                 "name": "permission_handler_platform_interface",
-                "sha256": "e9c8eadee926c4532d0305dff94b85bf961f16759c3af791486613152af4b4f9",
+                "sha256": "eb99b295153abce5d683cac8c02e22faab63e50679b937fa1bf67d58bb282878",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "4.2.3"
+            "version": "4.3.0"
         },
         "permission_handler_windows": {
             "dependency": "transitive",
@@ -1182,11 +1232,11 @@
             "dependency": "transitive",
             "description": {
                 "name": "petitparser",
-                "sha256": "c15605cd28af66339f8eb6fbe0e541bfe2d1b72d5825efc6598f3e0a31b9ad27",
+                "sha256": "07c8f0b1913bcde1ff0d26e57ace2f3012ccbf2b204e070290dad3bb22797646",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "6.0.2"
+            "version": "6.1.0"
         },
         "platform": {
             "dependency": "transitive",
@@ -1222,31 +1272,31 @@
             "dependency": "transitive",
             "description": {
                 "name": "posix",
-                "sha256": "a0117dc2167805aa9125b82eee515cc891819bac2f538c83646d355b16f58b9a",
+                "sha256": "f0d7856b6ca1887cfa6d1d394056a296ae33489db914e365e2044fdada449e62",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "6.0.1"
+            "version": "6.0.2"
         },
         "pub_semver": {
             "dependency": "transitive",
             "description": {
                 "name": "pub_semver",
-                "sha256": "7b3cfbf654f3edd0c6298ecd5be782ce997ddf0e00531b9464b55245185bbbbd",
+                "sha256": "5bfcf68ca79ef689f8990d1160781b4bad40a3bd5e5218ad4076ddb7f4081585",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "2.1.5"
+            "version": "2.2.0"
         },
         "pubspec_parse": {
             "dependency": "transitive",
             "description": {
                 "name": "pubspec_parse",
-                "sha256": "81876843eb50dc2e1e5b151792c9a985c5ed2536914115ed04e9c8528f6647b0",
+                "sha256": "0560ba233314abbed0a48a2956f7f022cce7c3e1e73df540277da7544cad4082",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "1.4.0"
+            "version": "1.5.0"
         },
         "quiver": {
             "dependency": "transitive",
@@ -1332,57 +1382,57 @@
             "dependency": "transitive",
             "description": {
                 "name": "screen_brightness_android",
-                "sha256": "74455f9901ab8a1a45c9097b83855dbbb7498110cc2bc249cb5a86570dd1cf7c",
+                "sha256": "6ba1b5812f66c64e9e4892be2d36ecd34210f4e0da8bdec6a2ea34f1aa42683e",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "2.0.0"
+            "version": "2.1.1"
         },
         "screen_brightness_platform_interface": {
             "dependency": "transitive",
             "description": {
                 "name": "screen_brightness_platform_interface",
-                "sha256": "321e9455b0057e3647fd37700931e063739d94a8aa1b094f98133c01cb56c27b",
+                "sha256": "737bd47b57746bc4291cab1b8a5843ee881af499514881b0247ec77447ee769c",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "2.0.0"
+            "version": "2.1.0"
         },
         "shelf": {
             "dependency": "transitive",
             "description": {
                 "name": "shelf",
-                "sha256": "ad29c505aee705f41a4d8963641f91ac4cee3c8fad5947e033390a7bd8180fa4",
+                "sha256": "e7dd780a7ffb623c57850b33f43309312fc863fb6aa3d276a754bb299839ef12",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "1.4.1"
+            "version": "1.4.2"
         },
         "shelf_web_socket": {
             "dependency": "transitive",
             "description": {
                 "name": "shelf_web_socket",
-                "sha256": "cc36c297b52866d203dbf9332263c94becc2fe0ceaa9681d07b6ef9807023b67",
+                "sha256": "3632775c8e90d6c9712f883e633716432a27758216dfb61bd86a8321c0580925",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "2.0.1"
+            "version": "3.0.0"
         },
         "skeletonizer": {
             "dependency": "direct main",
             "description": {
                 "name": "skeletonizer",
-                "sha256": "ff4c36e826efd5288d7a84e7619a6e9be8185d3064cecf101a9133762f3b401b",
+                "sha256": "a9ddf63900947f4c0648372b6e9987bc2b028db9db843376db6767224d166c31",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "0.8.0"
+            "version": "2.0.1"
         },
         "sky_engine": {
             "dependency": "transitive",
             "description": "flutter",
             "source": "sdk",
-            "version": "0.0.99"
+            "version": "0.0.0"
         },
         "source_gen": {
             "dependency": "transitive",
@@ -1408,11 +1458,11 @@
             "dependency": "transitive",
             "description": {
                 "name": "source_span",
-                "sha256": "53e943d4206a5e30df338fd4c6e7a077e02254531b138a15aec3bd143c1a8b3c",
+                "sha256": "254ee5351d6cb365c859e20ee823c3bb479bf4a293c22d17a9f1bf144ce86f7c",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "1.10.0"
+            "version": "1.10.1"
         },
         "sprintf": {
             "dependency": "transitive",
@@ -1428,41 +1478,41 @@
             "dependency": "transitive",
             "description": {
                 "name": "sqflite",
-                "sha256": "2d7299468485dca85efeeadf5d38986909c5eb0cd71fd3db2c2f000e6c9454bb",
+                "sha256": "e2297b1da52f127bc7a3da11439985d9b536f75070f3325e62ada69a5c585d03",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "2.4.1"
+            "version": "2.4.2"
         },
         "sqflite_android": {
             "dependency": "transitive",
             "description": {
                 "name": "sqflite_android",
-                "sha256": "78f489aab276260cdd26676d2169446c7ecd3484bbd5fead4ca14f3ed4dd9ee3",
+                "sha256": "2b3070c5fa881839f8b402ee4a39c1b4d561704d4ebbbcfb808a119bc2a1701b",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "2.4.0"
+            "version": "2.4.1"
         },
         "sqflite_common": {
             "dependency": "transitive",
             "description": {
                 "name": "sqflite_common",
-                "sha256": "761b9740ecbd4d3e66b8916d784e581861fd3c3553eda85e167bc49fdb68f709",
+                "sha256": "84731e8bfd8303a3389903e01fb2141b6e59b5973cacbb0929021df08dddbe8b",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "2.5.4+6"
+            "version": "2.5.5"
         },
         "sqflite_darwin": {
             "dependency": "transitive",
             "description": {
                 "name": "sqflite_darwin",
-                "sha256": "96a698e2bc82bd770a4d6aab00b42396a7c63d9e33513a56945cbccb594c2474",
+                "sha256": "279832e5cde3fe99e8571879498c9211f3ca6391b0d818df4e17d9fff5c6ccb3",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "2.4.1"
+            "version": "2.4.2"
         },
         "sqflite_platform_interface": {
             "dependency": "transitive",
@@ -1478,11 +1528,11 @@
             "dependency": "transitive",
             "description": {
                 "name": "stack_trace",
-                "sha256": "73713990125a6d93122541237550ee3352a2d84baad52d375a4cad2eb9b7ce0b",
+                "sha256": "8b27215b45d22309b5cddda1aa2b19bdfec9df0e765f2de506401c071d38d1b1",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "1.11.1"
+            "version": "1.12.1"
         },
         "state_notifier": {
             "dependency": "transitive",
@@ -1498,11 +1548,11 @@
             "dependency": "transitive",
             "description": {
                 "name": "stream_channel",
-                "sha256": "ba2aa5d8cc609d96bbb2899c28934f9e1af5cddbd60a827822ea467161eb54e7",
+                "sha256": "969e04c80b8bcdf826f8f16579c7b14d780458bd97f56d107d3950fdbeef059d",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "2.1.2"
+            "version": "2.1.4"
         },
         "stream_transform": {
             "dependency": "transitive",
@@ -1518,21 +1568,21 @@
             "dependency": "transitive",
             "description": {
                 "name": "string_scanner",
-                "sha256": "556692adab6cfa87322a115640c11f13cb77b3f076ddcc5d6ae3c20242bedcde",
+                "sha256": "921cd31725b72fe181906c6a94d987c78e3b98c2e205b397ea399d4054872b43",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "1.2.0"
+            "version": "1.4.1"
         },
         "synchronized": {
             "dependency": "transitive",
             "description": {
                 "name": "synchronized",
-                "sha256": "69fe30f3a8b04a0be0c15ae6490fc859a78ef4c43ae2dd5e8a623d45bfcf9225",
+                "sha256": "0669c70faae6270521ee4f05bffd2919892d42d1276e6c495be80174b6bc0ef6",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "3.3.0+3"
+            "version": "3.3.1"
         },
         "tentacle": {
             "dependency": "direct main",
@@ -1549,21 +1599,21 @@
             "dependency": "transitive",
             "description": {
                 "name": "term_glyph",
-                "sha256": "a29248a84fbb7c79282b40b8c72a1209db169a2e0542bce341da992fe1bc7e84",
+                "sha256": "7f554798625ea768a7518313e58f83891c7f5024f88e46e7182a4558850a4b8e",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "1.2.1"
+            "version": "1.2.2"
         },
         "test_api": {
             "dependency": "transitive",
             "description": {
                 "name": "test_api",
-                "sha256": "5b8a98dafc4d5c4c9c72d8b31ab2b23fc13422348d2997120294d3bac86b4ddb",
+                "sha256": "fb31f383e2ee25fbbfe06b40fe21e1e458d14080e3c67e7ba0acfde4df4e0bbd",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "0.7.2"
+            "version": "0.7.4"
         },
         "timing": {
             "dependency": "transitive",
@@ -1639,21 +1689,21 @@
             "dependency": "transitive",
             "description": {
                 "name": "url_launcher_android",
-                "sha256": "6fc2f56536ee873eeb867ad176ae15f304ccccc357848b351f6f0d8d4a40d193",
+                "sha256": "8582d7f6fe14d2652b4c45c9b6c14c0b678c2af2d083a11b604caeba51930d79",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "6.3.14"
+            "version": "6.3.16"
         },
         "url_launcher_ios": {
             "dependency": "transitive",
             "description": {
                 "name": "url_launcher_ios",
-                "sha256": "16a513b6c12bb419304e72ea0ae2ab4fed569920d1c7cb850263fe3acc824626",
+                "sha256": "7f2022359d4c099eea7df3fdf739f7d3d3b9faf3166fb1dd390775176e0b76cb",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "6.3.2"
+            "version": "6.3.3"
         },
         "url_launcher_linux": {
             "dependency": "transitive",
@@ -1689,21 +1739,21 @@
             "dependency": "transitive",
             "description": {
                 "name": "url_launcher_web",
-                "sha256": "772638d3b34c779ede05ba3d38af34657a05ac55b06279ea6edd409e323dca8e",
+                "sha256": "4bd2b7b4dc4d4d0b94e5babfffbca8eac1a126c7f3d6ecbc1a11013faa3abba2",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "2.3.3"
+            "version": "2.4.1"
         },
         "url_launcher_windows": {
             "dependency": "transitive",
             "description": {
                 "name": "url_launcher_windows",
-                "sha256": "44cf3aabcedde30f2dba119a9dea3b0f2672fbe6fa96e85536251d678216b3c4",
+                "sha256": "3284b6d2ac454cf34f114e1d3319866fdd1e19cdc329999057e44ffe936cfa77",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "3.1.3"
+            "version": "3.1.4"
         },
         "uuid": {
             "dependency": "transitive",
@@ -1729,41 +1779,41 @@
             "dependency": "transitive",
             "description": {
                 "name": "vm_service",
-                "sha256": "5c5f338a667b4c644744b661f309fb8080bb94b18a7e91ef1dbd343bed00ed6d",
+                "sha256": "ddfa8d30d89985b96407efce8acbdd124701f96741f2d981ca860662f1c0dc02",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "14.2.5"
+            "version": "15.0.0"
         },
         "volume_controller": {
             "dependency": "transitive",
             "description": {
                 "name": "volume_controller",
-                "sha256": "c71d4c62631305df63b72da79089e078af2659649301807fa746088f365cb48e",
+                "sha256": "d75039e69c0d90e7810bfd47e3eedf29ff8543ea7a10392792e81f9bded7edf5",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "2.0.8"
+            "version": "3.4.0"
         },
         "wakelock_plus": {
             "dependency": "transitive",
             "description": {
                 "name": "wakelock_plus",
-                "sha256": "36c88af0b930121941345306d259ec4cc4ecca3b151c02e3a9e71aede83c615e",
+                "sha256": "a474e314c3e8fb5adef1f9ae2d247e57467ad557fa7483a2b895bc1b421c5678",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "1.2.10"
+            "version": "1.3.2"
         },
         "wakelock_plus_platform_interface": {
             "dependency": "transitive",
             "description": {
                 "name": "wakelock_plus_platform_interface",
-                "sha256": "70e780bc99796e1db82fe764b1e7dcb89a86f1e5b3afb1db354de50f2e41eb7a",
+                "sha256": "e10444072e50dbc4999d7316fd303f7ea53d31c824aa5eb05d7ccbdd98985207",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "1.2.2"
+            "version": "1.2.3"
         },
         "watcher": {
             "dependency": "transitive",
@@ -1779,41 +1829,41 @@
             "dependency": "transitive",
             "description": {
                 "name": "web",
-                "sha256": "cd3543bd5798f6ad290ea73d210f423502e71900302dde696f8bff84bf89a1cb",
+                "sha256": "868d88a33d8a87b18ffc05f9f030ba328ffefba92d6c127917a2ba740f9cfe4a",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "1.1.0"
+            "version": "1.1.1"
         },
         "web_socket": {
             "dependency": "transitive",
             "description": {
                 "name": "web_socket",
-                "sha256": "3c12d96c0c9a4eec095246debcea7b86c0324f22df69893d538fcc6f1b8cce83",
+                "sha256": "34d64019aa8e36bf9842ac014bb5d2f5586ca73df5e4d9bf5c936975cae6982c",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "0.1.6"
+            "version": "1.0.1"
         },
         "web_socket_channel": {
             "dependency": "transitive",
             "description": {
                 "name": "web_socket_channel",
-                "sha256": "9f187088ed104edd8662ca07af4b124465893caf063ba29758f97af57e61da8f",
+                "sha256": "d645757fb0f4773d602444000a8131ff5d48c9e47adfe9772652dd1a4f2d45c8",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "3.0.1"
+            "version": "3.0.3"
         },
         "win32": {
             "dependency": "transitive",
             "description": {
                 "name": "win32",
-                "sha256": "8b338d4486ab3fbc0ba0db9f9b4f5239b6697fcee427939a40e720cbb9ee0a69",
+                "sha256": "329edf97fdd893e0f1e3b9e88d6a0e627128cc17cc316a8d67fda8f1451178ba",
                 "url": "https://pub.dev"
             },
             "source": "hosted",
-            "version": "5.9.0"
+            "version": "5.13.0"
         },
         "win32_registry": {
             "dependency": "transitive",
@@ -1857,7 +1907,7 @@
         }
     },
     "sdks": {
-        "dart": ">=3.5.4 <4.0.0",
-        "flutter": ">=3.24.0"
+        "dart": ">=3.7.0 <4.0.0",
+        "flutter": ">=3.31.0-0.0.pre"
     }
 }
