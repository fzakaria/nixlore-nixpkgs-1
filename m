From: "Ilya Fedin" <fedin-ilja2010@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] telegram-desktop: use webkitgtk_4_1 instead of webkitgtk_6_0
Date: Wed, 30 Oct 2024 11:51:31 +0000
Message-ID: <352359.patch.c370dbbc60fb@nixpkgs.nixlore.dev>
In-Reply-To: <352359@nixpkgs.nixlore.dev>
References: <352359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352359/commits/c370dbbc60fb491bdea4180d764549f02b276890
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes web bots work better on X11
---
 .../telegram/telegram-desktop/default.nix                   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
index 034f7093d49f..ce4fb65c143f 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
@@ -30,7 +30,7 @@
 , range-v3
 , tl-expected
 , hunspell
-, webkitgtk_6_0
+, webkitgtk_4_1
 , jemalloc
 , rnnoise
 , protobuf
@@ -83,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace Telegram/ThirdParty/libtgvoip/os/linux/AudioPulse.cpp \
       --replace-fail '"libpulse.so.0"' '"${libpulseaudio}/lib/libpulse.so.0"'
     substituteInPlace Telegram/lib_webview/webview/platform/linux/webview_linux_webkitgtk_library.cpp \
-      --replace-fail '"libwebkitgtk-6.0.so.4"' '"${webkitgtk_6_0}/lib/libwebkitgtk-6.0.so.4"'
+      --replace-fail '"libwebkit2gtk-4.1.so.0"' '"${webkitgtk_4_1}/lib/libwebkit2gtk-4.1.so.0"'
   '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace Telegram/lib_webrtc/webrtc/platform/mac/webrtc_environment_mac.mm \
       --replace-fail kAudioObjectPropertyElementMain kAudioObjectPropertyElementMaster
@@ -136,7 +136,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpulseaudio
     pipewire
     hunspell
-    webkitgtk_6_0
+    webkitgtk_4_1
     jemalloc
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin (with darwin.apple_sdk_11_0.frameworks; [
     Cocoa
