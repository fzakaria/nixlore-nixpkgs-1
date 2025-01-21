From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] harmony-music: 1.10.31 -> 1.11.0
Date: Tue, 21 Jan 2025 21:57:01 +0000
Message-ID: <375647.patch.693e334a013d@nixpkgs.nixlore.dev>
In-Reply-To: <375647@nixpkgs.nixlore.dev>
References: <375647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375647/commits/693e334a013dcdd8a81625ba2c2b80eafd680334
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harmony-music/package.nix     | 49 ++++++-------
 .../ha/harmony-music/pubspec.lock.json        | 72 ++++++++++++++-----
 2 files changed, 78 insertions(+), 43 deletions(-)

diff --git a/pkgs/by-name/ha/harmony-music/package.nix b/pkgs/by-name/ha/harmony-music/package.nix
index b028c51f0577..80fdd2224348 100644
--- a/pkgs/by-name/ha/harmony-music/package.nix
+++ b/pkgs/by-name/ha/harmony-music/package.nix
@@ -3,7 +3,6 @@
   lib,
   fetchFromGitHub,
   flutter324,
-  pkg-config,
   makeDesktopItem,
   libayatana-appindicator,
   copyDesktopItems,
@@ -14,19 +13,37 @@
   gitUpdater,
   yq,
 }:
+
 flutter324.buildFlutterApplication rec {
   pname = "harmony-music";
-  version = "1.10.31";
+  version = "1.11.0";
 
   src = fetchFromGitHub {
     owner = "anandnet";
     repo = "Harmony-Music";
     tag = "v${version}";
-    hash = "sha256-hHwkBNqYcwYlez3SCdc+I+LKyduHU93LCFaAZqpKIO4=";
+    hash = "sha256-vIve2rE1hzcIez8bGVG6g906kf4q1nAG6GEtLtky4FY=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
+  gitHashes = {
+    device_equalizer = "sha256-fvS611D/0U5yJC5i88JdyVNhJozt8tXPhgkkvHgIDRo=";
+    just_audio_media_kit = "sha256-cNuKwOAEcFCTfbKhvBvYAdmD5qFeNW16jc3A+6ID3bM=";
+    sdk_int = "sha256-ABlghY7RE/E/1G7xP10LuVSWPxbg4jyfLon8XMv8rYo=";
+    sidebar_with_animation = "sha256-Y7dTO4wN7cOmm2mnzQPW/gDYltLr7wMKMXbGtAg8WzY=";
+    youtube_explode_dart = "sha256-+3j+B+Ea1l/SzR8ZLp0vLYco77hkwn9VKRPvDeHqIeY=";
+  };
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    libayatana-appindicator
+  ];
+
   desktopItems = [
     (makeDesktopItem {
       name = "harmony-music";
@@ -45,34 +62,12 @@ flutter324.buildFlutterApplication rec {
     })
   ];
 
-  nativeBuildInputs = [
-    copyDesktopItems
-    pkg-config
-    autoPatchelfHook
-  ];
-
-  buildInputs = [
-    libayatana-appindicator
-  ];
-
-  gitHashes = {
-    device_equalizer = "sha256-fvS611D/0U5yJC5i88JdyVNhJozt8tXPhgkkvHgIDRo=";
-    just_audio_media_kit = "sha256-cNuKwOAEcFCTfbKhvBvYAdmD5qFeNW16jc3A+6ID3bM=";
-    player_response = "sha256-4Lc6yelLzYjH3K9rzzHHJ1XDyAyQK1xFGfj/rC7wAkg=";
-    sdk_int = "sha256-ABlghY7RE/E/1G7xP10LuVSWPxbg4jyfLon8XMv8rYo=";
-    sidebar_with_animation = "sha256-Y7dTO4wN7cOmm2mnzQPW/gDYltLr7wMKMXbGtAg8WzY=";
-  };
-
   postInstall = ''
-    install -Dm644 ./assets/icons/icon.png $out/share/pixmaps/harmony-music.png
+    install -Dm644 assets/icons/icon.png $out/share/pixmaps/harmony-music.png
   '';
 
   extraWrapProgramArgs = ''
-    --prefix LD_LIBRARY_PATH : "$out/app/harmony-music/lib:${
-      lib.makeLibraryPath [
-        mpv
-      ]
-    }"
+    --prefix LD_LIBRARY_PATH : $out/app/harmony-music/lib:${lib.makeLibraryPath [ mpv ]}
   '';
 
   passthru = {
diff --git a/pkgs/by-name/ha/harmony-music/pubspec.lock.json b/pkgs/by-name/ha/harmony-music/pubspec.lock.json
index 94a576f7b29e..f43a335e6f52 100644
--- a/pkgs/by-name/ha/harmony-music/pubspec.lock.json
+++ b/pkgs/by-name/ha/harmony-music/pubspec.lock.json
@@ -240,6 +240,16 @@
       "source": "hosted",
       "version": "3.0.3"
     },
+    "csslib": {
+      "dependency": "transitive",
+      "description": {
+        "name": "csslib",
+        "sha256": "09bad715f418841f976c77db72d5398dc1253c21fb9c0c7f0b0b985860b2d58e",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.2"
+    },
     "dbus": {
       "dependency": "transitive",
       "description": {
@@ -529,6 +539,16 @@
       "source": "hosted",
       "version": "1.1.0"
     },
+    "html": {
+      "dependency": "transitive",
+      "description": {
+        "name": "html",
+        "sha256": "1fc58edeaec4307368c60d59b7e15b9d658b57d7f3125098b6294153c75337ec",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.15.5"
+    },
     "http": {
       "dependency": "transitive",
       "description": {
@@ -670,15 +690,25 @@
       "source": "hosted",
       "version": "4.0.0"
     },
+    "lists": {
+      "dependency": "transitive",
+      "description": {
+        "name": "lists",
+        "sha256": "4ca5c19ae4350de036a7e996cdd1ee39c93ac0a2b840f4915459b7d0a7d4ab27",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.1"
+    },
     "logging": {
       "dependency": "transitive",
       "description": {
         "name": "logging",
-        "sha256": "623a88c9594aa774443aa3eb2d41807a48486b5613e67599fb4c41c0ad47c340",
+        "sha256": "c8245ada5f1717ed44271ed1c26b8ce85ca3228fd2ffdb75468ab01979309d61",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.0"
+      "version": "1.3.0"
     },
     "matcher": {
       "dependency": "transitive",
@@ -794,11 +824,11 @@
       "dependency": "direct main",
       "description": {
         "name": "path_provider",
-        "sha256": "c9e7d3a4cd1410877472158bee69963a4579f78b68c65a2b7d40d1a7a88bb161",
+        "sha256": "50c5dd5b6e1aaf6fb3a78b33f6aa3afca52bf903a8a5298f53101fdaee55bbcd",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.3"
+      "version": "2.1.5"
     },
     "path_provider_android": {
       "dependency": "transitive",
@@ -930,17 +960,6 @@
       "source": "hosted",
       "version": "3.1.5"
     },
-    "player_response": {
-      "dependency": "direct main",
-      "description": {
-        "path": ".",
-        "ref": "b5fc5b4473a1fa14cdbaec2f111693ba481fef18",
-        "resolved-ref": "b5fc5b4473a1fa14cdbaec2f111693ba481fef18",
-        "url": "https://github.com/anandnet/Player-Response.git"
-      },
-      "source": "git",
-      "version": "0.0.1"
-    },
     "plugin_platform_interface": {
       "dependency": "transitive",
       "description": {
@@ -1259,6 +1278,16 @@
       "source": "hosted",
       "version": "1.3.2"
     },
+    "unicode": {
+      "dependency": "transitive",
+      "description": {
+        "name": "unicode",
+        "sha256": "0f69e46593d65245774d4f17125c6084d2c20b4e473a983f6e21b7d7762218f1",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.3.1"
+    },
     "universal_platform": {
       "dependency": "transitive",
       "description": {
@@ -1468,10 +1497,21 @@
       },
       "source": "hosted",
       "version": "3.1.2"
+    },
+    "youtube_explode_dart": {
+      "dependency": "direct main",
+      "description": {
+        "path": ".",
+        "ref": "1d9ec9baa806705b1d859260eeb389ec28c6b024",
+        "resolved-ref": "1d9ec9baa806705b1d859260eeb389ec28c6b024",
+        "url": "https://github.com/anandnet/youtube_explode_dart.git"
+      },
+      "source": "git",
+      "version": "2.3.7"
     }
   },
   "sdks": {
-    "dart": ">=3.4.3 <4.0.0",
+    "dart": ">=3.4.0 <4.0.0",
     "flutter": ">=3.22.0"
   }
 }
