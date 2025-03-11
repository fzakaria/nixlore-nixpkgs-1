From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluffychat: 1.23.0 -> 1.25.1
Date: Tue, 11 Mar 2025 02:32:56 +0000
Message-ID: <388869.patch.fc0383f4f3cc@nixpkgs.nixlore.dev>
In-Reply-To: <388869@nixpkgs.nixlore.dev>
References: <388869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388869/commits/fc0383f4f3ccc60fb7cccdb1529310509e042110
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluffychat/package.nix       |  11 +-
 pkgs/by-name/fl/fluffychat/pubspec.lock.json | 404 +++++--------------
 2 files changed, 117 insertions(+), 298 deletions(-)

diff --git a/pkgs/by-name/fl/fluffychat/package.nix b/pkgs/by-name/fl/fluffychat/package.nix
index 0de095f4c6e9..1df0b3cb5567 100644
--- a/pkgs/by-name/fl/fluffychat/package.nix
+++ b/pkgs/by-name/fl/fluffychat/package.nix
@@ -5,7 +5,7 @@
   imagemagick,
   libgbm,
   libdrm,
-  flutter324,
+  flutter327,
   pulseaudio,
   makeDesktopItem,
   olm,
@@ -20,23 +20,22 @@ let
   ];
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 in
-flutter324.buildFlutterApplication (
+flutter327.buildFlutterApplication (
   rec {
     pname = "fluffychat-${targetFlutterPlatform}";
-    version = "1.23.0";
+    version = "1.25.1";
 
     src = fetchFromGitHub {
       owner = "krille-chan";
       repo = "fluffychat";
       tag = "v${version}";
-      hash = "sha256-T187GK0hBTRLGgUw23dNSzql6VZssreS84NbgCwf558=";
+      hash = "sha256-5hdFc4JPtTmNVUGTKVBiG7unGsc3NQQ3SJ9I63kfUVc=";
     };
 
     inherit pubspecLock;
 
     gitHashes = {
-      flutter_shortcuts = "sha256-4nptZ7/tM2W/zylk3rfQzxXgQ6AipFH36gcIb/0RbHo=";
-      keyboard_shortcuts = "sha256-U74kRujftHPvpMOIqVT0Ph+wi1ocnxNxIFA1krft4Os=";
+      flutter_web_auth_2 = "sha256-3aci73SP8eXg6++IQTQoyS+erUUuSiuXymvR32sxHFw=";
     };
 
     inherit targetFlutterPlatform;
diff --git a/pkgs/by-name/fl/fluffychat/pubspec.lock.json b/pkgs/by-name/fl/fluffychat/pubspec.lock.json
index 4773b0eb282e..33bce96b63d4 100644
--- a/pkgs/by-name/fl/fluffychat/pubspec.lock.json
+++ b/pkgs/by-name/fl/fluffychat/pubspec.lock.json
@@ -4,37 +4,27 @@
       "dependency": "transitive",
       "description": {
         "name": "_fe_analyzer_shared",
-        "sha256": "f256b0c0ba6c7577c15e2e4e114755640a875e885099367bf6e012b19314c834",
+        "sha256": "16e298750b6d0af7ce8a3ba7c18c69c3785d11b15ec83f6dcd0ad2a0009b3cab",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "72.0.0"
+      "version": "76.0.0"
     },
     "_macros": {
       "dependency": "transitive",
       "description": "dart",
       "source": "sdk",
-      "version": "0.3.2"
-    },
-    "adaptive_dialog": {
-      "dependency": "direct main",
-      "description": {
-        "name": "adaptive_dialog",
-        "sha256": "b02055729c225c369f90fdbc9564452e183cb919f83a971f512199084474530f",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.2.1+2"
+      "version": "0.3.3"
     },
     "analyzer": {
       "dependency": "transitive",
       "description": {
         "name": "analyzer",
-        "sha256": "b652861553cd3990d8ed361f7979dc6d7053a9ac8843fa73820ab68ce5410139",
+        "sha256": "1f14db053a8c23e260789e9b0980fa27f2680dd640932cae5e1137cce0e46e1e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.7.0"
+      "version": "6.11.0"
     },
     "animations": {
       "dependency": "direct main",
@@ -56,15 +46,45 @@
       "source": "hosted",
       "version": "2.0.3"
     },
-    "appkit_ui_element_colors": {
+    "app_links": {
+      "dependency": "direct main",
+      "description": {
+        "name": "app_links",
+        "sha256": "433df2e61b10519407475d7f69e470789d23d593f28224c38ba1068597be7950",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "6.3.3"
+    },
+    "app_links_linux": {
       "dependency": "transitive",
       "description": {
-        "name": "appkit_ui_element_colors",
-        "sha256": "c3e50f900aae314d339de489535736238627071457c4a4a2dbbb1545b4f04f22",
+        "name": "app_links_linux",
+        "sha256": "f5f7173a78609f3dfd4c2ff2c95bd559ab43c80a87dc6a095921d96c05688c81",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.0"
+      "version": "1.0.3"
+    },
+    "app_links_platform_interface": {
+      "dependency": "transitive",
+      "description": {
+        "name": "app_links_platform_interface",
+        "sha256": "05f5379577c513b534a29ddea68176a4d4802c46180ee8e2e966257158772a3f",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.0.2"
+    },
+    "app_links_web": {
+      "dependency": "transitive",
+      "description": {
+        "name": "app_links_web",
+        "sha256": "af060ed76183f9e2b87510a9480e56a5352b6c249778d07bd2c95fc35632a555",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.4"
     },
     "archive": {
       "dependency": "direct main",
@@ -156,16 +176,6 @@
       "source": "hosted",
       "version": "2.1.1"
     },
-    "callkeep": {
-      "dependency": "direct main",
-      "description": {
-        "name": "callkeep",
-        "sha256": "9e86e9632a603a61f7045c179ea5ca0ee4da0a49fc5f80c2fe09fb422b96d3c6",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.3.3"
-    },
     "canonical_json": {
       "dependency": "transitive",
       "description": {
@@ -240,11 +250,11 @@
       "dependency": "direct main",
       "description": {
         "name": "collection",
-        "sha256": "ee67cb0715911d28db6bf4af1026078bd6f0128b07a5f66fb2ed94ec6783c09a",
+        "sha256": "a1ace0a119f20aabc852d165077c036cd864315bd99b7eaa10a60100341941bf",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.18.0"
+      "version": "1.19.0"
     },
     "colorize": {
       "dependency": "transitive",
@@ -330,11 +340,11 @@
       "dependency": "transitive",
       "description": {
         "name": "dart_webrtc",
-        "sha256": "c664ad88d5646735753add421ee2118486c100febef5e92b7f59cdbabf6a51f6",
+        "sha256": "e65506edb452148220efab53d8d2f8bb9d827bd8bcd53cf3a3e6df70b27f3d86",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.4.9"
+      "version": "1.4.10"
     },
     "dbus": {
       "dependency": "transitive",
@@ -426,16 +436,6 @@
       "source": "hosted",
       "version": "0.2.4"
     },
-    "equatable": {
-      "dependency": "transitive",
-      "description": {
-        "name": "equatable",
-        "sha256": "c2b87cb7756efdf69892005af546c56c0b5037f54d2a88269b4f347a505e3ca2",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.0.5"
-    },
     "fake_async": {
       "dependency": "transitive",
       "description": {
@@ -572,16 +572,6 @@
       "source": "sdk",
       "version": "0.0.0"
     },
-    "flutter_app_badger": {
-      "dependency": "direct main",
-      "description": {
-        "name": "flutter_app_badger",
-        "sha256": "64d4a279bab862ed28850431b9b446b9820aaae0bf363322d51077419f930fa8",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.5.0"
-    },
     "flutter_cache_manager": {
       "dependency": "direct main",
       "description": {
@@ -618,26 +608,6 @@
       "source": "hosted",
       "version": "0.1.1"
     },
-    "flutter_html": {
-      "dependency": "direct main",
-      "description": {
-        "name": "flutter_html",
-        "sha256": "02ad69e813ecfc0728a455e4bf892b9379983e050722b1dce00192ee2e41d1ee",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "3.0.0-beta.2"
-    },
-    "flutter_html_table": {
-      "dependency": "direct main",
-      "description": {
-        "name": "flutter_html_table",
-        "sha256": "e20c72d67ea2512e7b4949f6f7dd13d004e773b0f82c586a21f895e6bd90383c",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "3.0.0-beta.2"
-    },
     "flutter_keyboard_visibility": {
       "dependency": "transitive",
       "description": {
@@ -698,16 +668,6 @@
       "source": "hosted",
       "version": "1.0.0"
     },
-    "flutter_layout_grid": {
-      "dependency": "transitive",
-      "description": {
-        "name": "flutter_layout_grid",
-        "sha256": "88b4f8484a0874962e27c47733ad256aeb26acc694a9f029edbef771d301885a",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.0.7"
-    },
     "flutter_linkify": {
       "dependency": "direct main",
       "description": {
@@ -774,16 +734,6 @@
       "source": "hosted",
       "version": "6.2.1"
     },
-    "flutter_math_fork": {
-      "dependency": "direct main",
-      "description": {
-        "name": "flutter_math_fork",
-        "sha256": "94bee4642892a94939af0748c6a7de0ff8318feee588379dcdfea7dc5cba06c8",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.7.2"
-    },
     "flutter_native_splash": {
       "dependency": "direct dev",
       "description": {
@@ -794,15 +744,25 @@
       "source": "hosted",
       "version": "2.4.1"
     },
+    "flutter_new_badger": {
+      "dependency": "direct main",
+      "description": {
+        "name": "flutter_new_badger",
+        "sha256": "d3742ace8009663db1ac6ba0377b092f479c35deb33e05514ba05cc0b0a5aaaa",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.1.1"
+    },
     "flutter_olm": {
       "dependency": "direct main",
       "description": {
         "name": "flutter_olm",
-        "sha256": "69aaac45d854e74d17d04dac8a0ca3f548266d271a0f0fa7600e006e81432417",
+        "sha256": "5e6211af8cba1abf7d1f92e543f6d573dfe6017fe4742e0d04ba84beab47f940",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.3.2"
+      "version": "2.0.0"
     },
     "flutter_openssl_crypto": {
       "dependency": "direct main",
@@ -824,16 +784,6 @@
       "source": "hosted",
       "version": "2.0.23"
     },
-    "flutter_ringtone_player": {
-      "dependency": "direct main",
-      "description": {
-        "name": "flutter_ringtone_player",
-        "sha256": "d0277a04e629a6582d776f5dcc2a879a733f7326ba073b872a9ccfbff9d9b51f",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "4.0.0+3"
-    },
     "flutter_secure_storage": {
       "dependency": "direct main",
       "description": {
@@ -894,26 +844,15 @@
       "source": "hosted",
       "version": "3.1.2"
     },
-    "flutter_shortcuts": {
+    "flutter_shortcuts_new": {
       "dependency": "direct main",
       "description": {
-        "path": ".",
-        "ref": "HEAD",
-        "resolved-ref": "930c51d56c87a7f8cefdf8c1db52c194baddc37d",
-        "url": "https://github.com/krille-chan/flutter_shortcuts.git"
-      },
-      "source": "git",
-      "version": "1.4.0"
-    },
-    "flutter_svg": {
-      "dependency": "transitive",
-      "description": {
-        "name": "flutter_svg",
-        "sha256": "7b4ca6cf3304575fe9c8ec64813c8d02ee41d2afe60bcfe0678bcb5375d596a2",
+        "name": "flutter_shortcuts_new",
+        "sha256": "16ee1c8a9bc9586b5117ebb774a8ff6b396f856743e97251eb483c4dc5769d7f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.10+1"
+      "version": "2.0.0"
     },
     "flutter_test": {
       "dependency": "direct dev",
@@ -934,12 +873,13 @@
     "flutter_web_auth_2": {
       "dependency": "direct main",
       "description": {
-        "name": "flutter_web_auth_2",
-        "sha256": "4d3d2fd3d26bf1a26b3beafd4b4b899c0ffe10dc99af25abc58ffe24e991133c",
-        "url": "https://pub.dev"
+        "path": "flutter_web_auth_2",
+        "ref": "3.x-without-v1",
+        "resolved-ref": "48682f19576001e50104a602d891343850adb67f",
+        "url": "https://github.com/ThexXTURBOXx/flutter_web_auth_2.git"
       },
-      "source": "hosted",
-      "version": "3.1.2"
+      "source": "git",
+      "version": "3.1.2-without-v1"
     },
     "flutter_web_auth_2_platform_interface": {
       "dependency": "transitive",
@@ -961,11 +901,11 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_webrtc",
-        "sha256": "f6800cc2af79018c12e955ddf8ad007891fdfbb8199b0ce3dccd0977ed2add9c",
+        "sha256": "572df3de6c828e571db4b75b4a96a15c2f34fa3d420a84438f44a3158b22e81a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.11.7"
+      "version": "0.12.9"
     },
     "frontend_server_client": {
       "dependency": "transitive",
@@ -1073,15 +1013,15 @@
       "source": "hosted",
       "version": "14.3.0"
     },
-    "gradient_borders": {
+    "gtk": {
       "dependency": "transitive",
       "description": {
-        "name": "gradient_borders",
-        "sha256": "b1cd969552c83f458ff755aa68e13a0327d09f06c3f42f471b423b01427f21f8",
+        "name": "gtk",
+        "sha256": "e8ce9ca4b1df106e4d72dad201d345ea1a036cc12c360f1a7d5a758f78ffa42c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.1"
+      "version": "2.1.0"
     },
     "handy_window": {
       "dependency": "direct main",
@@ -1279,16 +1219,6 @@
       "source": "sdk",
       "version": "0.0.0"
     },
-    "intersperse": {
-      "dependency": "transitive",
-      "description": {
-        "name": "intersperse",
-        "sha256": "2f8a905c96f6cbba978644a3d5b31b8d86ddc44917662df7d27a61f3df66a576",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.0.0"
-    },
     "intl": {
       "dependency": "direct main",
       "description": {
@@ -1373,21 +1303,21 @@
       "dependency": "transitive",
       "description": {
         "name": "leak_tracker",
-        "sha256": "3f87a60e8c63aecc975dda1ceedbc8f24de75f09e4856ea27daf8958f2f0ce05",
+        "sha256": "7bb2830ebd849694d1ec25bf1f44582d6ac531a57a365a803a6034ff751d2d06",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "10.0.5"
+      "version": "10.0.7"
     },
     "leak_tracker_flutter_testing": {
       "dependency": "transitive",
       "description": {
         "name": "leak_tracker_flutter_testing",
-        "sha256": "932549fb305594d82d7183ecd9fa93463e9914e1b67cacc34bc40906594a1806",
+        "sha256": "9491a714cca3667b60b5c420da8217e6de0d1ba7a5ec322fab01758f6998f379",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.0.5"
+      "version": "3.0.8"
     },
     "leak_tracker_testing": {
       "dependency": "transitive",
@@ -1429,16 +1359,6 @@
       "source": "hosted",
       "version": "3.0.0"
     },
-    "list_counter": {
-      "dependency": "transitive",
-      "description": {
-        "name": "list_counter",
-        "sha256": "c447ae3dfcd1c55f0152867090e67e219d42fe6d4f2807db4bbe8b8d69912237",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.0.2"
-    },
     "lists": {
       "dependency": "transitive",
       "description": {
@@ -1469,35 +1389,15 @@
       "source": "hosted",
       "version": "1.2.0"
     },
-    "macos_ui": {
-      "dependency": "transitive",
-      "description": {
-        "name": "macos_ui",
-        "sha256": "80f6539aba5a3a1182d5225a6c27969a780bcb1d2d8135b4ffb708570cf0c854",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.0.9"
-    },
-    "macos_window_utils": {
-      "dependency": "transitive",
-      "description": {
-        "name": "macos_window_utils",
-        "sha256": "230be594d26f6dee92c5a1544f4242d25138a5bfb9f185b27f14de3949ef0be8",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.5.0"
-    },
     "macros": {
       "dependency": "transitive",
       "description": {
         "name": "macros",
-        "sha256": "0acaed5d6b7eab89f63350bccd82119e6c602df0f391260d0e32b5e23db79536",
+        "sha256": "1d9e801cd66f7ea3663c45fc708450db1fa57f988142c64289142c9b7ee80656",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.1.2-main.4"
+      "version": "0.1.3-main.0"
     },
     "markdown": {
       "dependency": "transitive",
@@ -1533,11 +1433,11 @@
       "dependency": "direct main",
       "description": {
         "name": "matrix",
-        "sha256": "94a66e563b89fabbeb67f24428f05f4547c6ee98878ec20f647530cbfb6f04db",
+        "sha256": "d0da69e5ee8dfc1692c02e4b460a1bc136120f0dcf5e02cf604b23cd39d76903",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.35.0"
+      "version": "0.38.0"
     },
     "meta": {
       "dependency": "transitive",
@@ -1583,11 +1483,11 @@
       "dependency": "direct main",
       "description": {
         "name": "native_imaging",
-        "sha256": "182ccd8e0815a8a2158500ef66c828c030f6b9e05783e41e22f33bbcfd46a3d5",
+        "sha256": "93573afdcab070011d78a40fc1f69b61967f1f8485d2b81a7a2ee585a85f4c04",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.1.1"
+      "version": "0.2.0"
     },
     "nested": {
       "dependency": "transitive",
@@ -1689,16 +1589,6 @@
       "source": "hosted",
       "version": "1.9.0"
     },
-    "path_parsing": {
-      "dependency": "transitive",
-      "description": {
-        "name": "path_parsing",
-        "sha256": "e3e67b1629e6f7e8100b367d3db6ba6af4b1f0bb80f64db18ef1fbabd2fa9ccf",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.0.1"
-    },
     "path_provider": {
       "dependency": "direct main",
       "description": {
@@ -1999,25 +1889,25 @@
       "source": "hosted",
       "version": "3.0.2"
     },
-    "qr_code_scanner": {
+    "qr_code_scanner_plus": {
       "dependency": "direct main",
       "description": {
-        "name": "qr_code_scanner",
-        "sha256": "f23b68d893505a424f0bd2e324ebea71ed88465d572d26bb8d2e78a4749591fd",
+        "name": "qr_code_scanner_plus",
+        "sha256": "39696b50d277097ee4d90d4292de36f38c66213a4f5216a06b2bdd2b63117859",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.1"
+      "version": "2.0.10+1"
     },
-    "quiver": {
-      "dependency": "transitive",
+    "qr_image": {
+      "dependency": "direct main",
       "description": {
-        "name": "quiver",
-        "sha256": "ea0b925899e64ecdfbf9c7becb60d5b50e706ade44a85b2363be2a22d88117d2",
+        "name": "qr_image",
+        "sha256": "c3cd2ac2c6cd6b14604c97b45c477b18988b6518f72120fa04418fc54e3b0d76",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.2.2"
+      "version": "1.0.0"
     },
     "random_string": {
       "dependency": "transitive",
@@ -2293,7 +2183,7 @@
       "dependency": "transitive",
       "description": "flutter",
       "source": "sdk",
-      "version": "0.0.99"
+      "version": "0.0.0"
     },
     "slugify": {
       "dependency": "direct main",
@@ -2399,11 +2289,11 @@
       "dependency": "transitive",
       "description": {
         "name": "stack_trace",
-        "sha256": "73713990125a6d93122541237550ee3352a2d84baad52d375a4cad2eb9b7ce0b",
+        "sha256": "9f47fd3630d76be3ab26f0ee06d213679aa425996925ff3feffdec504931c377",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.11.1"
+      "version": "1.12.0"
     },
     "stream_channel": {
       "dependency": "transitive",
@@ -2419,11 +2309,11 @@
       "dependency": "transitive",
       "description": {
         "name": "string_scanner",
-        "sha256": "556692adab6cfa87322a115640c11f13cb77b3f076ddcc5d6ae3c20242bedcde",
+        "sha256": "688af5ed3402a4bde5b3a6c15fd768dbf2621a614950b17f04626c431ab3c4c3",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.0"
+      "version": "1.3.0"
     },
     "string_validator": {
       "dependency": "transitive",
@@ -2439,11 +2329,11 @@
       "dependency": "direct main",
       "description": {
         "name": "swipe_to_action",
-        "sha256": "0914f78df07a15b5fd97e800036fd63a2bcd4dbe67a4a514a597303806a361ea",
+        "sha256": "05289a2bff6a0227deeff382afa1c46643d1f077e678d78f76440e153ea1ef7d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.0"
+      "version": "0.3.0"
     },
     "sync_http": {
       "dependency": "transitive",
@@ -2489,31 +2379,31 @@
       "dependency": "transitive",
       "description": {
         "name": "test",
-        "sha256": "7ee44229615f8f642b68120165ae4c2a75fe77ae2065b1e55ae4711f6cf0899e",
+        "sha256": "713a8789d62f3233c46b4a90b174737b2c04cb6ae4500f2aa8b1be8f03f5e67f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.25.7"
+      "version": "1.25.8"
     },
     "test_api": {
       "dependency": "transitive",
       "description": {
         "name": "test_api",
-        "sha256": "5b8a98dafc4d5c4c9c72d8b31ab2b23fc13422348d2997120294d3bac86b4ddb",
+        "sha256": "664d3a9a64782fcdeb83ce9c6b39e78fd2971d4e37827b9b06c3aa1edc5e760c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.2"
+      "version": "0.7.3"
     },
     "test_core": {
       "dependency": "transitive",
       "description": {
         "name": "test_core",
-        "sha256": "55ea5a652e38a1dfb32943a7973f3681a60f872f8c3a05a14664ad54ef9c6696",
+        "sha256": "12391302411737c176b0b5d6491f466b0dd56d4763e347b6714efbaa74d7953d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.6.4"
+      "version": "0.6.5"
     },
     "timezone": {
       "dependency": "transitive",
@@ -2555,16 +2445,6 @@
       "source": "hosted",
       "version": "0.0.5"
     },
-    "tuple": {
-      "dependency": "transitive",
-      "description": {
-        "name": "tuple",
-        "sha256": "a97ce2013f240b2f3807bcbaf218765b6f301c3eff91092bcfa23a039e7dd151",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.0.2"
-    },
     "typed_data": {
       "dependency": "transitive",
       "description": {
@@ -2575,36 +2455,6 @@
       "source": "hosted",
       "version": "1.3.2"
     },
-    "uni_links": {
-      "dependency": "direct main",
-      "description": {
-        "name": "uni_links",
-        "sha256": "051098acfc9e26a9fde03b487bef5d3d228ca8f67693480c6f33fd4fbb8e2b6e",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.5.1"
-    },
-    "uni_links_platform_interface": {
-      "dependency": "transitive",
-      "description": {
-        "name": "uni_links_platform_interface",
-        "sha256": "929cf1a71b59e3b7c2d8a2605a9cf7e0b125b13bc858e55083d88c62722d4507",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.0.0"
-    },
-    "uni_links_web": {
-      "dependency": "transitive",
-      "description": {
-        "name": "uni_links_web",
-        "sha256": "7539db908e25f67de2438e33cc1020b30ab94e66720b5677ba6763b25f6394df",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.1.0"
-    },
     "unicode": {
       "dependency": "transitive",
       "description": {
@@ -2775,36 +2625,6 @@
       "source": "hosted",
       "version": "4.5.1"
     },
-    "vector_graphics": {
-      "dependency": "transitive",
-      "description": {
-        "name": "vector_graphics",
-        "sha256": "32c3c684e02f9bc0afb0ae0aa653337a2fe022e8ab064bcd7ffda27a74e288e3",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.1.11+1"
-    },
-    "vector_graphics_codec": {
-      "dependency": "transitive",
-      "description": {
-        "name": "vector_graphics_codec",
-        "sha256": "c86987475f162fadff579e7320c7ddda04cd2fdeffbe1129227a85d9ac9e03da",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.1.11+1"
-    },
-    "vector_graphics_compiler": {
-      "dependency": "transitive",
-      "description": {
-        "name": "vector_graphics_compiler",
-        "sha256": "12faff3f73b1741a36ca7e31b292ddeb629af819ca9efe9953b70bd63fc8cd81",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.1.11+1"
-    },
     "vector_math": {
       "dependency": "transitive",
       "description": {
@@ -2819,11 +2639,11 @@
       "dependency": "direct main",
       "description": {
         "name": "video_compress",
-        "sha256": "5b42d89f3970c956bad7a86c29682b0892c11a4ddf95ae6e29897ee28788e377",
+        "sha256": "31bc5cdb9a02ba666456e5e1907393c28e6e0e972980d7d8d619a7beda0d4f20",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.3"
+      "version": "3.1.4"
     },
     "video_player": {
       "dependency": "direct main",
@@ -2879,11 +2699,11 @@
       "dependency": "transitive",
       "description": {
         "name": "vm_service",
-        "sha256": "5c5f338a667b4c644744b661f309fb8080bb94b18a7e91ef1dbd343bed00ed6d",
+        "sha256": "f6be3ed8bd01289b34d679c2b62226f63c0e69f9fd2e50a6b3c1c729a961041b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "14.2.5"
+      "version": "14.3.0"
     },
     "wakelock_plus": {
       "dependency": "direct main",
@@ -2949,11 +2769,11 @@
       "dependency": "transitive",
       "description": {
         "name": "webdriver",
-        "sha256": "003d7da9519e1e5f329422b36c4dcdf18d7d2978d1ba099ea4e45ba490ed845e",
+        "sha256": "3d773670966f02a646319410766d3b5e1037efb7f07cc68f844d5e06cd4d61c8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.0.3"
+      "version": "3.0.4"
     },
     "webkit_inspection_protocol": {
       "dependency": "transitive",
@@ -2969,11 +2789,11 @@
       "dependency": "direct main",
       "description": {
         "name": "webrtc_interface",
-        "sha256": "abec3ab7956bd5ac539cf34a42fa0c82ea26675847c0966bb85160400eea9388",
+        "sha256": "10fc6dc0ac16f909f5e434c18902415211d759313c87261f1e4ec5b4f6a04c26",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.0"
+      "version": "1.2.1"
     },
     "win32": {
       "dependency": "direct overridden",
@@ -3047,7 +2867,7 @@
     }
   },
   "sdks": {
-    "dart": ">=3.5.0 <4.0.0",
+    "dart": ">=3.5.1 <4.0.0",
     "flutter": ">=3.24.0"
   }
 }
