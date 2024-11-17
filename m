From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] spotify-player: clean up old darwin SDK pattern
Date: Sun, 17 Nov 2024 16:21:07 +0000
Message-ID: <356750.patch.ed9b773ef3d4@nixpkgs.nixlore.dev>
In-Reply-To: <356750@nixpkgs.nixlore.dev>
References: <356750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356750/commits/ed9b773ef3d413ce47c3aabe7a4096da006fdcce
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c5472cf2b6190d8a51bc8ead527eb4a808b15079)
---
 pkgs/by-name/sp/spotify-player/package.nix | 14 +-------------
 1 file changed, 1 insertion(+), 13 deletions(-)

diff --git a/pkgs/by-name/sp/spotify-player/package.nix b/pkgs/by-name/sp/spotify-player/package.nix
index 09de8d6e02a9..782a69865408 100644
--- a/pkgs/by-name/sp/spotify-player/package.nix
+++ b/pkgs/by-name/sp/spotify-player/package.nix
@@ -27,7 +27,6 @@
   withSixel ? true,
   withFuzzy ? true,
   stdenv,
-  darwin,
   makeBinaryWrapper,
 
   # passthru
@@ -91,18 +90,7 @@ rustPlatform.buildRustPackage rec {
       gst_all_1.gst-devtools
       gst_all_1.gst-plugins-base
       gst_all_1.gst-plugins-good
-    ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && withMediaControl) [
-      darwin.apple_sdk.frameworks.MediaPlayer
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin (
-      with darwin.apple_sdk.frameworks;
-      [
-        AppKit
-        AudioUnit
-        Cocoa
-      ]
-    );
+    ];
 
   buildNoDefaultFeatures = true;
 
