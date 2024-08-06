From: "Meow" <schutten@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] Extended frigate service/package
Date: Tue, 06 Aug 2024 10:42:47 +0000
Message-ID: <332689.patch.412e0e84bb05@nixpkgs.nixlore.dev>
In-Reply-To: <332689@nixpkgs.nixlore.dev>
References: <332689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332689/commits/412e0e84bb05cfc41543d07699e67b9fbd4ce774
X-GitHub-Login: GrumpyMeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/video/frigate.nix | 39 +++++++++++++++++++++---
 1 file changed, 34 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 5fa67b5ca264..c449032dca38 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -39,7 +39,7 @@ let
                 '';
               };
               roles = mkOption {
-                type = listOf (enum [ "detect" "record" "rtmp" ]);
+                type = listOf (enum [ "detect" "record" "rtmp" "audio" ]);
                 example = literalExpression ''
                   [ "detect" "rtmp" ]
                 '';
@@ -120,6 +120,14 @@ in
         - [Configuration reference](https://docs.frigate.video/configuration/index)
       '';
     };
+
+    openFirewall = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether or not to open the required ports on the firewall.
+      '';
+    };
   };
 
   config = mkIf cfg.enable {
@@ -129,10 +137,7 @@ in
         secure-token
         rtmp
         vod
-      ];
-      recommendedProxySettings = mkDefault true;
-      recommendedGzipSettings = mkDefault true;
-      mapHashBucketSize = mkDefault 128;
+      ];      
       upstreams = {
         frigate-api.servers = {
           "127.0.0.1:5001" = { };
@@ -387,6 +392,30 @@ in
     };
     users.groups.frigate = { };
 
+    networking.firewall = mkIf cfg.openFirewall {
+      allowedTCPPorts = [
+        5000 # Internal unauthenticated UI and API access.
+        5001 
+        5002 
+        8002
+        8554 # RTSP feeds
+        8555 # WebRTC over tcp
+        8971 # Authenticated UI and API access without TLS.
+        1984 
+      ];
+      allowedUDPPorts = [
+        8555 # WebRTC over udp
+      ];
+    };
+
+    systemd.tmpfiles.rules = [
+      "d '/var/cache/frigate' 0700 frigate frigate - -"
+      "d '/dev/shm/logs/frigate' 0700 frigate frigate - -"
+      "d '/dev/shm/logs/go2rtc' 0700 frigate frigate - -"
+      "d '/dev/shm/logs/nginx' 0700 frigate frigate - -"
+    ];
+
+
     systemd.services.frigate = {
       after = [
         "go2rtc.service"
