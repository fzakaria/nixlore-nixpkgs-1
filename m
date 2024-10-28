From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libsForQt5.qtbase: override the Darwin deployment target correctly
Date: Mon, 28 Oct 2024 22:03:56 +0000
Message-ID: <351984.patch.38316856843f@nixpkgs.nixlore.dev>
In-Reply-To: <351984@nixpkgs.nixlore.dev>
References: <351984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351984/commits/38316856843f2d95aea429faec9357f0a5f122bb
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There might be a nicer way to do this, but I don’t understand qmake.
---
 pkgs/development/libraries/qt-5/modules/qtbase.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index 0d2827a219ef..748d4d1e0386 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -44,7 +44,8 @@ let
   # Note that Qt propagates the 10.14 SDK instead of the 10.13 SDK to make sure that applications linked to Qt
   # support automatic dark mode on x86_64-darwin (see: https://developer.apple.com/documentation/appkit/nsappearancecustomization/choosing_a_specific_appearance_for_your_macos_app).
   propagatedAppleSDK = if lib.versionOlder (lib.getVersion apple-sdk) "10.14" then apple-sdk_10_14 else apple-sdk;
-  propagatedMinVersionHook = darwinMinVersionHook "10.13";
+  deploymentTarget = "10.13";
+  propagatedMinVersionHook = darwinMinVersionHook deploymentTarget;
   buildAppleSDK = apple-sdk_13;
 in
 
@@ -165,7 +166,10 @@ stdenv.mkDerivation (finalAttrs: ({
         --replace-fail /System/Library/Frameworks/Cocoa.framework "$SDKROOT/System/Library/Frameworks/Cocoa.framework"
 
       substituteInPlace mkspecs/common/macx.conf \
-        --replace-fail 'CONFIG += ' 'CONFIG += no_default_rpath '
+        --replace-fail 'CONFIG += ' 'CONFIG += no_default_rpath ' \
+        --replace-fail \
+          'QMAKE_MACOSX_DEPLOYMENT_TARGET = 10.13' \
+          'QMAKE_MACOSX_DEPLOYMENT_TARGET = ${deploymentTarget}'
     '' else lib.optionalString libGLSupported ''
       sed -i mkspecs/common/linux.conf \
           -e "/^QMAKE_INCDIR_OPENGL/ s|$|${lib.getDev libGL}/include|" \
