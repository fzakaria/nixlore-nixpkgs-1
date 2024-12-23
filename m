From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] switchaudio-osx: init at 1.2.2
Date: Mon, 23 Dec 2024 04:48:30 +0000
Message-ID: <367557.patch.ec47e4f39e27@nixpkgs.nixlore.dev>
In-Reply-To: <367557@nixpkgs.nixlore.dev>
References: <367557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367557/commits/ec47e4f39e27d8f10c3d59cbceb805c7bb0de73b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1af4af87cb1ed662d63fc19d2f7259559d271254)
---
 .../001-macos-legacy-support.patch            | 25 ++++++++++
 pkgs/by-name/sw/switchaudio-osx/package.nix   | 47 +++++++++++++++++++
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/sw/switchaudio-osx/001-macos-legacy-support.patch
 create mode 100644 pkgs/by-name/sw/switchaudio-osx/package.nix

diff --git a/pkgs/by-name/sw/switchaudio-osx/001-macos-legacy-support.patch b/pkgs/by-name/sw/switchaudio-osx/001-macos-legacy-support.patch
new file mode 100644
index 000000000000..265117f67998
--- /dev/null
+++ b/pkgs/by-name/sw/switchaudio-osx/001-macos-legacy-support.patch
@@ -0,0 +1,25 @@
+From 02803f510bae37eac88b0168ff887bdf7d71a7f0 Mon Sep 17 00:00:00 2001
+From: James Woglom <j@wogloms.net>
+Date: Wed, 1 May 2024 00:36:14 -0400
+Subject: [PATCH] Fix build when run on pre-macOS Monterey
+
+---
+ audio_switch.c | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/audio_switch.c b/audio_switch.c
+index 814edce..a064c3e 100644
+--- a/audio_switch.c
++++ b/audio_switch.c
+@@ -715,7 +715,11 @@ OSStatus setMute(ASDeviceType typeRequested, ASMuteType muteRequested) {
+     AudioObjectPropertyAddress propertyAddress = {
+         .mSelector  = kAudioDevicePropertyMute,
+         .mScope     = scope,
++        #ifndef MAC_OS_VERSION_12_0
++        .mElement   = kAudioObjectPropertyElementMaster,
++        #else
+         .mElement   = kAudioObjectPropertyElementMain,
++        #endif
+     };
+ 
+     UInt32 muted = (UInt32)muteRequested;
\ No newline at end of file
diff --git a/pkgs/by-name/sw/switchaudio-osx/package.nix b/pkgs/by-name/sw/switchaudio-osx/package.nix
new file mode 100644
index 000000000000..e359da554d7b
--- /dev/null
+++ b/pkgs/by-name/sw/switchaudio-osx/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  xcodebuild,
+  xcbuildHook,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "switchaudio-osx";
+  version = "1.2.2";
+
+  src = fetchFromGitHub {
+    owner = "deweller";
+    repo = "switchaudio-osx";
+    tag = version;
+    hash = "sha256-AZJn5kHK/al94ONfIHcG+W0jyMfgdJkIngN+PVj+I44=";
+  };
+
+  buildInputs = [ xcodebuild ];
+
+  nativeBuildInputs = [ xcbuildHook ];
+
+  patches = [
+    # Patch to fix running on earlier version of macOS
+    # https://github.com/deweller/switchaudio-osx/pull/65
+    ./001-macos-legacy-support.patch
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    # for some reason binary is located in Products/ rather than in build/
+    install -Dm755 Products/Release/SwitchAudioSource $out/bin/SwitchAudioSource
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Command-line utility to manage audio input/output devices on macOS";
+    homepage = "https://github.com/deweller/switchaudio-osx";
+    mainProgram = "SwitchAudioSource";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ taranarmo ];
+    platforms = lib.platforms.darwin;
+  };
+}
