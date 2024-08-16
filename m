From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] baresip: assert that all expected modules were compiled
Date: Fri, 16 Aug 2024 10:01:26 +0000
Message-ID: <335075.patch.03ce8558c7ed@nixpkgs.nixlore.dev>
In-Reply-To: <335075@nixpkgs.nixlore.dev>
References: <335075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335075/commits/03ce8558c7ed6408a16544d342cfcddfacde4673
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/baresip/package.nix | 64 +++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)

diff --git a/pkgs/by-name/ba/baresip/package.nix b/pkgs/by-name/ba/baresip/package.nix
index 866958347f19..3161deb039e4 100644
--- a/pkgs/by-name/ba/baresip/package.nix
+++ b/pkgs/by-name/ba/baresip/package.nix
@@ -123,6 +123,70 @@ stdenv.mkDerivation rec {
     -DHAVE_INTTYPES_H -D__GLIBC__
     -D__need_timeval -D__need_timespec -D__need_time_t '';
 
+  doInstallCheck = true;
+  # CMake feature detection is prone to breakage between upgrades:
+  # spot-check that the optional modules we care about were compiled
+  postInstallCheck = lib.concatMapStringsSep "\n" (m: "test -x $out/lib/baresip/modules/${m}.so") [
+    "account"
+    "alsa"
+    "aubridge"
+    "auconv"
+    "aufile"
+    "auresamp"
+    "ausine"
+    "avcodec"
+    "avfilter"
+    "avformat"
+    "cons"
+    "contact"
+    "ctrl_dbus"
+    "ctrl_tcp"
+    "debug_cmd"
+    "dtls_srtp"
+    "ebuacip"
+    "echo"
+    "evdev"
+    "fakevideo"
+    "g711"
+    "g722"
+    "g726"
+    "httpd"
+    "httpreq"
+    "ice"
+    "l16"
+    "menu"
+    "mixausrc"
+    "mixminus"
+    "multicast"
+    "mwi"
+    "natpmp"
+    "netroam"
+    "pcp"
+    "plc"
+    "portaudio"
+    "presence"
+    "rtcpsummary"
+    "sdl"
+    "selfview"
+    "serreg"
+    "snapshot"
+    "sndfile"
+    "srtp"
+    "stdio"
+    "stun"
+    "swscale"
+    "syslog"
+    "turn"
+    "uuid"
+    "v4l2"
+    "vidbridge"
+    "vidinfo"
+    "vp8"
+    "vp9"
+    "vumeter"
+    "x11"
+  ];
+
   meta = {
     description = "Modular SIP User-Agent with audio and video support";
     homepage = "https://github.com/baresip/baresip";
