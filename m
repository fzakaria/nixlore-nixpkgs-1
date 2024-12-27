From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] flet-client-flutter: 0.24.1 -> 0.25.2
Date: Fri, 27 Dec 2024 17:59:10 +0000
Message-ID: <368599.patch.e87b653ce0bf@nixpkgs.nixlore.dev>
In-Reply-To: <368599@nixpkgs.nixlore.dev>
References: <368599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368599/commits/e87b653ce0bf98b2162f6eb02b360d61e6342b6e
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 .../fl/flet-client-flutter/package.nix        |   4 +-
 .../fl/flet-client-flutter/pubspec.lock.json  | 189 ++++++++++++++----
 2 files changed, 151 insertions(+), 42 deletions(-)

diff --git a/pkgs/by-name/fl/flet-client-flutter/package.nix b/pkgs/by-name/fl/flet-client-flutter/package.nix
index 01a94176bcde..ceb332276fe5 100644
--- a/pkgs/by-name/fl/flet-client-flutter/package.nix
+++ b/pkgs/by-name/fl/flet-client-flutter/package.nix
@@ -18,13 +18,13 @@
 
 flutter.buildFlutterApplication rec {
   pname = "flet-client-flutter";
-  version = "0.24.1";
+  version = "0.25.2";
 
   src = fetchFromGitHub {
     owner = "flet-dev";
     repo = "flet";
     rev = "v${version}";
-    hash = "sha256-cT1cWxMVpZ0fXoIaJpW96ifQKNe7+PLUXjIFJ3ALdyo=";
+    hash = "sha256-bD44MCRZPXB/xuw2vBCzNbRNSVgdc4GyyWg3F2adxKk=";
   };
 
   sourceRoot = "${src.name}/client";
diff --git a/pkgs/by-name/fl/flet-client-flutter/pubspec.lock.json b/pkgs/by-name/fl/flet-client-flutter/pubspec.lock.json
index 299bfddde3fe..eea4dd8db1e2 100644
--- a/pkgs/by-name/fl/flet-client-flutter/pubspec.lock.json
+++ b/pkgs/by-name/fl/flet-client-flutter/pubspec.lock.json
@@ -210,6 +210,26 @@
       "source": "hosted",
       "version": "0.7.10"
     },
+    "dio": {
+      "dependency": "transitive",
+      "description": {
+        "name": "dio",
+        "sha256": "5598aa796bbf4699afd5c67c0f5f6e2ed542afc956884b9cd58c306966efc260",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "5.7.0"
+    },
+    "dio_web_adapter": {
+      "dependency": "transitive",
+      "description": {
+        "name": "dio_web_adapter",
+        "sha256": "33259a9276d6cea88774a0000cfae0d861003497755969c92faa223108620dc8",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.0.0"
+    },
     "equatable": {
       "dependency": "transitive",
       "description": {
@@ -254,11 +274,11 @@
       "dependency": "transitive",
       "description": {
         "name": "file_picker",
-        "sha256": "167bb619cdddaa10ef2907609feb8a79c16dfa479d3afaf960f8e223f754bf12",
+        "sha256": "aac85f20436608e01a6ffd1fdd4e746a7f33c93a2c83752e626bdfaea139b877",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.1.2"
+      "version": "8.1.3"
     },
     "fixnum": {
       "dependency": "transitive",
@@ -274,11 +294,11 @@
       "dependency": "transitive",
       "description": {
         "name": "fl_chart",
-        "sha256": "d0f0d49112f2f4b192481c16d05b6418bd7820e021e265a3c22db98acf7ed7fb",
+        "sha256": "94307bef3a324a0d329d3ab77b2f0c6e5ed739185ffc029ed28c0f9b019ea7ef",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.68.0"
+      "version": "0.69.0"
     },
     "flet": {
       "dependency": "direct main",
@@ -287,7 +307,16 @@
         "relative": true
       },
       "source": "path",
-      "version": "0.24.1"
+      "version": "0.25.1"
+    },
+    "flet_ads": {
+      "dependency": "direct main",
+      "description": {
+        "path": "../packages/flet_ads",
+        "relative": true
+      },
+      "source": "path",
+      "version": "0.25.1"
     },
     "flet_audio": {
       "dependency": "direct main",
@@ -296,7 +325,7 @@
         "relative": true
       },
       "source": "path",
-      "version": "0.24.1"
+      "version": "0.25.1"
     },
     "flet_audio_recorder": {
       "dependency": "direct main",
@@ -305,7 +334,7 @@
         "relative": true
       },
       "source": "path",
-      "version": "0.24.1"
+      "version": "0.25.1"
     },
     "flet_flashlight": {
       "dependency": "direct main",
@@ -314,7 +343,7 @@
         "relative": true
       },
       "source": "path",
-      "version": "0.24.1"
+      "version": "0.25.1"
     },
     "flet_geolocator": {
       "dependency": "direct main",
@@ -323,7 +352,7 @@
         "relative": true
       },
       "source": "path",
-      "version": "0.24.1"
+      "version": "0.25.1"
     },
     "flet_lottie": {
       "dependency": "direct main",
@@ -332,7 +361,7 @@
         "relative": true
       },
       "source": "path",
-      "version": "0.24.1"
+      "version": "0.25.1"
     },
     "flet_map": {
       "dependency": "direct main",
@@ -341,7 +370,7 @@
         "relative": true
       },
       "source": "path",
-      "version": "0.24.1"
+      "version": "0.25.1"
     },
     "flet_permission_handler": {
       "dependency": "direct main",
@@ -350,7 +379,7 @@
         "relative": true
       },
       "source": "path",
-      "version": "0.24.1"
+      "version": "0.25.1"
     },
     "flet_rive": {
       "dependency": "direct main",
@@ -359,7 +388,7 @@
         "relative": true
       },
       "source": "path",
-      "version": "0.24.1"
+      "version": "0.25.1"
     },
     "flet_video": {
       "dependency": "direct main",
@@ -368,7 +397,7 @@
         "relative": true
       },
       "source": "path",
-      "version": "0.24.1"
+      "version": "0.25.1"
     },
     "flet_webview": {
       "dependency": "direct main",
@@ -377,7 +406,7 @@
         "relative": true
       },
       "source": "path",
-      "version": "0.24.1"
+      "version": "0.25.1"
     },
     "flutter": {
       "dependency": "direct main",
@@ -437,15 +466,35 @@
       "source": "hosted",
       "version": "7.0.2"
     },
+    "flutter_map_animations": {
+      "dependency": "transitive",
+      "description": {
+        "name": "flutter_map_animations",
+        "sha256": "08233f89919049a3601e785d32e9d1d9e1faac6578190150f1d7495fc1050d36",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.8.0"
+    },
+    "flutter_map_cancellable_tile_provider": {
+      "dependency": "transitive",
+      "description": {
+        "name": "flutter_map_cancellable_tile_provider",
+        "sha256": "03662220ce0cd784ad2f2a45c36fc379b8b315c74f5c12b5ff4a0515eab1acd1",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.0.2"
+    },
     "flutter_markdown": {
       "dependency": "transitive",
       "description": {
         "name": "flutter_markdown",
-        "sha256": "2e8a801b1ded5ea001a4529c97b1f213dcb11c6b20668e081cafb23468593514",
+        "sha256": "f0e599ba89c9946c8e051780f0ec99aba4ba15895e0380a7ab68f420046fc44e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.3"
+      "version": "0.7.4+1"
     },
     "flutter_plugin_android_lifecycle": {
       "dependency": "transitive",
@@ -471,11 +520,11 @@
       "dependency": "transitive",
       "description": {
         "name": "flutter_svg",
-        "sha256": "7b4ca6cf3304575fe9c8ec64813c8d02ee41d2afe60bcfe0678bcb5375d596a2",
+        "sha256": "de82e6bf958cec7190fbc1c5298282c851228e35ae2b14e2b103e7f777818c64",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.10+1"
+      "version": "2.0.13"
     },
     "flutter_test": {
       "dependency": "direct dev",
@@ -555,6 +604,16 @@
       "source": "hosted",
       "version": "0.2.3"
     },
+    "google_mobile_ads": {
+      "dependency": "transitive",
+      "description": {
+        "name": "google_mobile_ads",
+        "sha256": "4775006383a27a5d86d46f8fb452bfcb17794fc0a46c732979e49a8eb1c8963f",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "5.2.0"
+    },
     "graphs": {
       "dependency": "transitive",
       "description": {
@@ -1175,21 +1234,21 @@
       "dependency": "transitive",
       "description": {
         "name": "rive",
-        "sha256": "23ffbeb1d45956b2d5ecd4b2c2d3bae2e61bc32b61fc2e9a48021e28feab6b5f",
+        "sha256": "b44b62feb908610ca6c85e05f4573a66118a23867425926cf06152d171236141",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.13.0"
+      "version": "0.13.17"
     },
     "rive_common": {
       "dependency": "transitive",
       "description": {
         "name": "rive_common",
-        "sha256": "3fcaa47dd20dde59d197fc71dce174ca0a7ce9083a0fb73cf457e2cd111b0bbc",
+        "sha256": "a3e5786f8d85c89977062b9ceeb3b72a7c28f81e32fb68497744042ce20bee2f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.3.2"
+      "version": "0.4.12"
     },
     "safe_local_storage": {
       "dependency": "transitive",
@@ -1265,11 +1324,51 @@
       "dependency": "transitive",
       "description": {
         "name": "screen_retriever",
-        "sha256": "6ee02c8a1158e6dae7ca430da79436e3b1c9563c8cf02f524af997c201ac2b90",
+        "sha256": "570dbc8e4f70bac451e0efc9c9bb19fa2d6799a11e6ef04f946d7886d2e23d0c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.1.9"
+      "version": "0.2.0"
+    },
+    "screen_retriever_linux": {
+      "dependency": "transitive",
+      "description": {
+        "name": "screen_retriever_linux",
+        "sha256": "f7f8120c92ef0784e58491ab664d01efda79a922b025ff286e29aa123ea3dd18",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.2.0"
+    },
+    "screen_retriever_macos": {
+      "dependency": "transitive",
+      "description": {
+        "name": "screen_retriever_macos",
+        "sha256": "71f956e65c97315dd661d71f828708bd97b6d358e776f1a30d5aa7d22d78a149",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.2.0"
+    },
+    "screen_retriever_platform_interface": {
+      "dependency": "transitive",
+      "description": {
+        "name": "screen_retriever_platform_interface",
+        "sha256": "ee197f4581ff0d5608587819af40490748e1e39e648d7680ecf95c05197240c0",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.2.0"
+    },
+    "screen_retriever_windows": {
+      "dependency": "transitive",
+      "description": {
+        "name": "screen_retriever_windows",
+        "sha256": "449ee257f03ca98a57288ee526a301a430a344a161f9202b4fcc38576716fe13",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.2.0"
     },
     "sensors_plus": {
       "dependency": "transitive",
@@ -1295,11 +1394,11 @@
       "dependency": "transitive",
       "description": {
         "name": "shared_preferences",
-        "sha256": "c272f9cabca5a81adc9b0894381e9c1def363e980f960fa903c604c471b22f68",
+        "sha256": "746e5369a43170c25816cc472ee016d3a66bc13fcf430c0bc41ad7b4b2922051",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.3.1"
+      "version": "2.3.2"
     },
     "shared_preferences_android": {
       "dependency": "transitive",
@@ -1511,11 +1610,11 @@
       "dependency": "transitive",
       "description": {
         "name": "url_launcher",
-        "sha256": "21b704ce5fa560ea9f3b525b43601c678728ba46725bab9b01187b4831377ed3",
+        "sha256": "9d06212b1362abc2f0f0d78e6f09f726608c74e3b9462e8368bb03314aa8d603",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.3.0"
+      "version": "6.3.1"
     },
     "url_launcher_android": {
       "dependency": "transitive",
@@ -1721,21 +1820,21 @@
       "dependency": "transitive",
       "description": {
         "name": "webview_flutter",
-        "sha256": "6869c8786d179f929144b4a1f86e09ac0eddfe475984951ea6c634774c16b522",
+        "sha256": "889a0a678e7c793c308c68739996227c9661590605e70b1f6cf6b9a6634f7aec",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.8.0"
+      "version": "4.10.0"
     },
     "webview_flutter_android": {
-      "dependency": "transitive",
+      "dependency": "direct overridden",
       "description": {
         "name": "webview_flutter_android",
-        "sha256": "c66651fba15f9d7ddd31daec42da8d6bce46c85610a7127e3ebcb39a4395c3c9",
+        "sha256": "74693a212d990b32e0b7055d27db973a18abf31c53942063948cdfaaef9787ba",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.16.6"
+      "version": "4.0.0"
     },
     "webview_flutter_platform_interface": {
       "dependency": "transitive",
@@ -1747,15 +1846,25 @@
       "source": "hosted",
       "version": "2.10.0"
     },
+    "webview_flutter_web": {
+      "dependency": "transitive",
+      "description": {
+        "name": "webview_flutter_web",
+        "sha256": "cbe1efe45e1be8470fdef7ddb75e2e2998c7ca47b75c09b9354934d20eca146b",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.2.3+2"
+    },
     "webview_flutter_wkwebview": {
       "dependency": "transitive",
       "description": {
         "name": "webview_flutter_wkwebview",
-        "sha256": "9c62cc46fa4f2d41e10ab81014c1de470a6c6f26051a2de32111b2ee55287feb",
+        "sha256": "1942a12224ab31e9508cf00c0c6347b931b023b8a4f0811e5dec3b06f94f117d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.14.0"
+      "version": "3.15.0"
     },
     "win32": {
       "dependency": "transitive",
@@ -1771,11 +1880,11 @@
       "dependency": "transitive",
       "description": {
         "name": "window_manager",
-        "sha256": "8699323b30da4cdbe2aa2e7c9de567a6abd8a97d9a5c850a3c86dcd0b34bbfbf",
+        "sha256": "732896e1416297c63c9e3fb95aea72d0355f61390263982a47fd519169dc5059",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.3.9"
+      "version": "0.4.3"
     },
     "window_to_front": {
       "dependency": "transitive",
@@ -1829,7 +1938,7 @@
     }
   },
   "sdks": {
-    "dart": ">=3.4.0 <4.0.0",
-    "flutter": ">=3.22.0"
+    "dart": ">=3.5.0 <4.0.0",
+    "flutter": ">=3.24.0"
   }
 }
