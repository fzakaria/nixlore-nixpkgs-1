From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/mediamtx: make more robust
Date: Tue, 27 May 2025 22:37:16 +0000
Message-ID: <411557.patch.b877d063fbc7@nixpkgs.nixlore.dev>
In-Reply-To: <411557@nixpkgs.nixlore.dev>
References: <411557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411557/commits/b877d063fbc75c032e354886c689a0b568be43ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mediamtx.nix | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/nixos/tests/mediamtx.nix b/nixos/tests/mediamtx.nix
index 7f7d40d3e12a..a815efccfdfa 100644
--- a/nixos/tests/mediamtx.nix
+++ b/nixos/tests/mediamtx.nix
@@ -1,5 +1,8 @@
 { pkgs, lib, ... }:
 
+let
+  rtmpUrl = "rtmp://localhost:1935/test";
+in
 {
   name = "mediamtx";
   meta.maintainers = with lib.maintainers; [ fpletz ];
@@ -23,8 +26,8 @@
           DynamicUser = true;
           Restart = "on-failure";
           RestartSec = "1s";
-          TimeoutStartSec = "10s";
-          ExecStart = "${lib.getBin pkgs.ffmpeg-headless}/bin/ffmpeg -re -f lavfi -i smptebars=size=800x600:rate=10 -c libx264 -f flv rtmp://localhost:1935/test";
+          TimeoutStartSec = "30s";
+          ExecStart = "${lib.getBin pkgs.ffmpeg-headless}/bin/ffmpeg -re -f lavfi -i smptebars=size=800x600:rate=10 -c libx264 -f flv ${rtmpUrl}";
         };
       };
 
@@ -33,12 +36,13 @@
         after = [ "rtmp-publish.service" ];
         bindsTo = [ "rtmp-publish.service" ];
         wantedBy = [ "multi-user.target" ];
+        unitConfig.StartLimitIntervalSec = 0;
         serviceConfig = {
           DynamicUser = true;
           Restart = "on-failure";
           RestartSec = "1s";
-          TimeoutStartSec = "10s";
-          ExecStart = "${lib.getBin pkgs.ffmpeg-headless}/bin/ffmpeg -y -re -i rtmp://localhost:1935/test -f flv /dev/null";
+          TimeoutStartSec = "30s";
+          ExecStart = "${lib.getBin pkgs.ffmpeg-headless}/bin/ffmpeg -y -re -i ${rtmpUrl} -f flv /dev/null";
         };
       };
     };
@@ -48,11 +52,11 @@
     start_all()
 
     machine.wait_for_unit("mediamtx.service")
+
     machine.wait_for_unit("rtmp-publish.service")
-    machine.sleep(10)
+    machine.wait_until_succeeds("curl http://localhost:9998/metrics | grep '^rtmp_conns.*state=\"publish\".*1$'")
+
     machine.wait_for_unit("rtmp-receive.service")
-    machine.wait_for_open_port(9998)
-    machine.succeed("curl http://localhost:9998/metrics | grep '^rtmp_conns.*state=\"publish\".*1$'")
-    machine.succeed("curl http://localhost:9998/metrics | grep '^rtmp_conns.*state=\"read\".*1$'")
+    machine.wait_until_succeeds("curl http://localhost:9998/metrics | grep '^rtmp_conns.*state=\"read\".*1$'")
   '';
 }
