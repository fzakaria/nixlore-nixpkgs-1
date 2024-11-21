From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtscrcpy: switch to latest ffmpeg
Date: Thu, 21 Nov 2024 06:06:04 +0000
Message-ID: <357575.c2490152142@nixpkgs.nixlore.dev>
In-Reply-To: <357575@nixpkgs.nixlore.dev>
References: <357575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357575#issuecomment-2490152142
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds:

```patch
diff --git a/pkgs/by-name/qt/qtscrcpy/package.nix b/pkgs/by-name/qt/qtscrcpy/package.nix
index 88f13a04d0..88b6f36132 100644
--- a/pkgs/by-name/qt/qtscrcpy/package.nix
+++ b/pkgs/by-name/qt/qtscrcpy/package.nix
@@ -7,7 +7,7 @@
   libsForQt5,
   scrcpy,
   android-tools,
-  ffmpeg_4,
+  ffmpeg,
   makeDesktopItem,
   copyDesktopItems,
 }:
@@ -49,6 +49,8 @@
     substituteInPlace QtScrcpy/sndcpy/sndcpy.sh \
       --replace-fail 'ADB=./adb' "ADB=${lib.getExe' android-tools "adb"}" \
       --replace-fail 'SNDCPY_APK=sndcpy.apk' "SNDCPY_APK=$out/share/qtscrcpy/sndcpy.apk"
+    substituteInPlace QtScrcpy/QtScrcpyCore/src/device/decoder/decoder.cpp \
+      --replace-fail 'avcodec_close(m_codecCtx);' ""
   '';
 
   nativeBuildInputs = [
@@ -61,7 +63,7 @@
   buildInputs =
     [
       scrcpy
-      ffmpeg_4
+      ffmpeg
     ]
     ++ (with libsForQt5; [
       qtbase
```

The deprecated `avcodec_close` is unnecessary given the immediately following `avcodec_free_context` call. Since we’re already patching this a bunch it seems fine to me and better than pinning FFmpeg 6. Of course an actual `.patch` file would be better but that’s probably true of some of the existing `postPatch` already.
