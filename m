From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] signal-desktop.webrtc: patch in absolute lib paths for dynamic loader
Date: Sat, 24 May 2025 10:07:40 +0000
Message-ID: <410465.patch.2fc6312c93e7@nixpkgs.nixlore.dev>
In-Reply-To: <410465@nixpkgs.nixlore.dev>
References: <410465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410465/commits/2fc6312c93e7a492626973d158ef930848552429
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
(cherry picked from commit e7bc7a0e4a3db07ba357deaf5583ee2b16c5263b)
---
 pkgs/by-name/si/signal-desktop/webrtc.nix | 24 +++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/si/signal-desktop/webrtc.nix b/pkgs/by-name/si/signal-desktop/webrtc.nix
index 4b36523276b4..320a9ee0c156 100644
--- a/pkgs/by-name/si/signal-desktop/webrtc.nix
+++ b/pkgs/by-name/si/signal-desktop/webrtc.nix
@@ -19,14 +19,6 @@ stdenv.mkDerivation (finalAttrs: {
   gclientDeps = gclient2nix.importGclientDeps ./webrtc-sources.json;
   sourceRoot = "src";
 
-  preConfigure = ''
-    echo "$SOURCE_DATE_EPOCH" > build/util/LASTCHANGE.committime
-    echo "generate_location_tags = true" >> build/config/gclient_args.gni
-    substituteInPlace build/toolchain/linux/BUILD.gn \
-      --replace-fail 'toolprefix = "aarch64-linux-gnu-"' 'toolprefix = ""'
-    patchShebangs build/mac/should_use_hermetic_xcode.py
-  '';
-
   nativeBuildInputs = [
     gn
     ninja
@@ -44,6 +36,22 @@ stdenv.mkDerivation (finalAttrs: {
     pulseaudio
   ];
 
+  postPatch = ''
+    substituteInPlace build/toolchain/linux/BUILD.gn \
+      --replace-fail 'toolprefix = "aarch64-linux-gnu-"' 'toolprefix = ""'
+    patchShebangs build/mac/should_use_hermetic_xcode.py
+
+    substituteInPlace modules/audio_device/linux/pulseaudiosymboltable_linux.cc \
+      --replace-fail "libpulse.so.0" "${pulseaudio}/lib/libpulse.so.0"
+    substituteInPlace modules/audio_device/linux/alsasymboltable_linux.cc \
+      --replace-fail "libasound.so.2" "${alsa-lib}/lib/libasound.so.2"
+  '';
+
+  preConfigure = ''
+    echo "$SOURCE_DATE_EPOCH" > build/util/LASTCHANGE.committime
+    echo "generate_location_tags = true" >> build/config/gclient_args.gni
+  '';
+
   gnFlags = [
     ''target_os="linux"''
     "use_sysroot=false"
