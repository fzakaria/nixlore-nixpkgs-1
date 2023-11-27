From: "arthsmn" <arth.sh@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] mpd: fix build with ffmpeg 6.1
Date: Mon, 27 Nov 2023 14:41:45 +0000
Message-ID: <270429.patch.43a8cf289c4c@nixpkgs.nixlore.dev>
In-Reply-To: <270429@nixpkgs.nixlore.dev>
References: <270429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270429/commits/43a8cf289c4c84dacea44f88eb7715c2e8eda415
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Credits: https://github.com/MusicPlayerDaemon/MPD/issues/1898
---
 pkgs/servers/mpd/default.nix      |  3 +++
 pkgs/servers/mpd/ffmpeg-6.1.patch | 10 ++++++++++
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/servers/mpd/ffmpeg-6.1.patch

diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
index 11ea7716c630..8c213b6eb6c4 100644
--- a/pkgs/servers/mpd/default.nix
+++ b/pkgs/servers/mpd/default.nix
@@ -148,6 +148,9 @@ let
 
       depsBuildBuild = [ buildPackages.stdenv.cc ];
 
+      # FIXME: remove on next release
+      patches = [ ./ffmpeg-6.1.patch ];
+
       postPatch = lib.optionalString (stdenv.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinSdkVersion "12.0") ''
         substituteInPlace src/output/plugins/OSXOutputPlugin.cxx \
           --replace kAudioObjectPropertyElement{Main,Master} \
diff --git a/pkgs/servers/mpd/ffmpeg-6.1.patch b/pkgs/servers/mpd/ffmpeg-6.1.patch
new file mode 100644
index 000000000000..9fde1c125f64
--- /dev/null
+++ b/pkgs/servers/mpd/ffmpeg-6.1.patch
@@ -0,0 +1,10 @@
+--- a/src/decoder/plugins/FfmpegIo.cxx
++++ b/src/decoder/plugins/FfmpegIo.cxx
+@@ -26,6 +26,7 @@
+ 
+ extern "C" {
+ #include <libavutil/mem.h>
++#include <libavutil/error.h>
+ }
+ 
+ AvioStream::~AvioStream()
