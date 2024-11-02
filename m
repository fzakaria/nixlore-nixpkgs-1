From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dosbox-staging: fix on x86_64-darwin
Date: Sat, 02 Nov 2024 16:13:23 +0000
Message-ID: <353160.patch.22d8686e66eb@nixpkgs.nixlore.dev>
In-Reply-To: <353160@nixpkgs.nixlore.dev>
References: <353160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353160/commits/22d8686e66ebfed9336756399cc9941bcf2d14b7
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dosbox-staging/package.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/do/dosbox-staging/package.nix b/pkgs/by-name/do/dosbox-staging/package.nix
index d23466447ecc..43d4377d614a 100644
--- a/pkgs/by-name/do/dosbox-staging/package.nix
+++ b/pkgs/by-name/do/dosbox-staging/package.nix
@@ -4,7 +4,6 @@
   SDL2_image,
   SDL2_net,
   alsa-lib,
-  darwin,
   fetchFromGitHub,
   fetchpatch,
   fluidsynth,
@@ -30,6 +29,8 @@
   stdenv,
   testers,
   zlib-ng,
+  apple-sdk_15,
+  darwinMinVersionHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -81,14 +82,10 @@ stdenv.mkDerivation (finalAttrs: {
       zlib-ng
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin (
-      with darwin.apple_sdk.frameworks;
-      [
-        AudioUnit
-        Carbon
-        Cocoa
-      ]
-    );
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      apple-sdk_15
+      (darwinMinVersionHook "10.15") # from https://www.dosbox-staging.org/releases/macos/
+    ];
 
   outputs = [ "out" "man" ];
 
