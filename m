From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] qt-6: respect pipewireSupport
Date: Sat, 04 Nov 2023 21:36:06 +0000
Message-ID: <265528.patch.8c53185bcb88@nixpkgs.nixlore.dev>
In-Reply-To: <265528@nixpkgs.nixlore.dev>
References: <265528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265528/commits/8c53185bcb887b3dbee912e75471167bcd89d5ac
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qtwebengine.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
index 8670fba6bb2a..3fdae371ed03 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
@@ -47,7 +47,7 @@
 , libcap
 , pciutils
 , systemd
-, pipewire
+, pipewireSupport ? stdenv.hostPlatform.isLinux, pipewire
 , gn
 , ffmpeg_4
 , lib
@@ -191,7 +191,7 @@ qtModule {
     # "-DQT_FEATURE_webengine_native_spellchecker=ON"
     "-DQT_FEATURE_webengine_sanitizer=ON"
     "-DQT_FEATURE_webengine_kerberos=ON"
-  ] ++ lib.optionals stdenv.isLinux [
+  ] ++ lib.optionals pipewireSupport [
     "-DQT_FEATURE_webengine_webrtc_pipewire=ON"
   ] ++ lib.optionals enableProprietaryCodecs [
     "-DQT_FEATURE_webengine_proprietary_codecs=ON"
@@ -265,8 +265,10 @@ qtModule {
     libXi
     xorg.libXext
 
+  ] ++ lib.optionals pipewireSupport [
     # Pipewire
     pipewire
+  ] ++ [
 
     libkrb5
     mesa
