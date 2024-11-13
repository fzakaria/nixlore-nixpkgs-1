From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/50] aegisub: migrate to new apple-sdk pattern
Date: Wed, 13 Nov 2024 01:02:57 +0000
Message-ID: <355564.patch.1c98d0315617@nixpkgs.nixlore.dev>
In-Reply-To: <355564@nixpkgs.nixlore.dev>
References: <355564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355564/commits/1c98d03156172d003419531370ba571f6b158dd4
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aegisub/package.nix | 34 +++++++----------------------
 1 file changed, 8 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/ae/aegisub/package.nix b/pkgs/by-name/ae/aegisub/package.nix
index da6bd3107312..530e6ac00189 100644
--- a/pkgs/by-name/ae/aegisub/package.nix
+++ b/pkgs/by-name/ae/aegisub/package.nix
@@ -4,7 +4,6 @@
   boost,
   cmake,
   config,
-  darwin,
   expat,
   fetchFromGitHub,
   fetchpatch,
@@ -46,16 +45,6 @@
   useBundledLuaJIT ? false,
 }:
 
-let
-  inherit (darwin.apple_sdk.frameworks)
-    AppKit
-    Carbon
-    Cocoa
-    CoreFoundation
-    CoreText
-    IOKit
-    OpenAL;
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "aegisub";
   version = "3.3.3";
@@ -101,20 +90,10 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ]
   ++ lib.optionals alsaSupport [ alsa-lib ]
-  ++ lib.optionals openalSupport [
-    (if stdenv.hostPlatform.isDarwin then OpenAL else openal)
-  ]
+  ++ lib.optionals (openalSupport && !stdenv.hostPlatform.isDarwin) [ openal ]
   ++ lib.optionals portaudioSupport [ portaudio ]
   ++ lib.optionals pulseaudioSupport [ libpulseaudio ]
-  ++ lib.optionals spellcheckSupport [ hunspell ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    AppKit
-    Carbon
-    Cocoa
-    CoreFoundation
-    CoreText
-    IOKit
-  ];
+  ++ lib.optionals spellcheckSupport [ hunspell ];
 
   hardeningDisable = [
     "bindnow"
@@ -148,6 +127,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeBuildDir = "build-directory";
 
+  cmakeFlags = lib.optionals (stdenv.hostPlatform.isDarwin && !openalSupport) [
+    # OpenAL is in the SDK and linked unless we disable it
+    "-DWITH_OPENAL=OFF"
+  ];
+
   strictDeps = true;
 
   meta = {
@@ -161,9 +145,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     # The Aegisub sources are itself BSD/ISC, but they are linked against GPL'd
     # softwares - so the resulting program will be GPL
-    license = with lib.licenses; [
-      bsd3
-    ];
+    license = with lib.licenses; [ bsd3 ];
     mainProgram = "aegisub";
     maintainers = with lib.maintainers; [ AndersonTorres wegank ];
     platforms = lib.platforms.unix;
