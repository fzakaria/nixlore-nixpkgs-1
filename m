From: "matt1432" <matt@nelim.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/pr-tracker: add nginx options
Date: Tue, 13 Aug 2024 21:36:08 +0000
Message-ID: <334482.patch.455b9ab10e42@nixpkgs.nixlore.dev>
In-Reply-To: <334482@nixpkgs.nixlore.dev>
References: <334482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334482/commits/455b9ab10e42b66a0e00079054468b05d63198c5
X-GitHub-Login: matt1432
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-apps/pr-tracker.nix  | 49 ++++++++++++++++++-
 1 file changed, 48 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/pr-tracker.nix b/nixos/modules/services/web-apps/pr-tracker.nix
index 1602586d6664..c0a4c59d9c18 100644
--- a/nixos/modules/services/web-apps/pr-tracker.nix
+++ b/nixos/modules/services/web-apps/pr-tracker.nix
@@ -194,6 +194,39 @@ in
         Open ports needed for the functionality of the program.
       '';
     };
+
+    nginx = mkOption {
+      default = { };
+      description = ''
+        Configuration for nginx reverse proxy.
+      '';
+      type = types.submodule {
+        options = {
+          enable = mkOption {
+            type = types.bool;
+            default = false;
+            description = ''
+              Configure the nginx reverse proxy settings.
+            '';
+          };
+
+          enableSSL = mkOption {
+            type = types.bool;
+            default = false;
+            description = ''
+              Forces SSL for the nginx reverse proxy settings.
+            '';
+          };
+
+          hostName = mkOption {
+            type = types.str;
+            description = ''
+              The hostname use to setup the virtualhost configuration.
+            '';
+          };
+        };
+      };
+    };
   };
 
   config = mkIf cfg.enable {
@@ -210,7 +243,7 @@ in
     networking.firewall = mkIf cfg.openFirewall { allowedTCPPorts = [ cfg.port ]; };
 
     systemd.sockets.pr-tracker = {
-      listenStreams = [ "${cfg.listen}:${toString cfg.port}" ];
+      listenStreams = optionals (!cfg.nginx.enable) [ "${cfg.listen}:${toString cfg.port}" ];
       wantedBy = [ "sockets.target" ];
     };
 
@@ -288,6 +321,20 @@ in
         Type = "oneshot";
       };
     };
+
+    services.nginx = mkIf (cfg.nginx.enable) {
+      enable = true;
+      virtualHosts."${cfg.nginx.hostName}" = {
+        forceSSL = cfg.nginx.enableSSL;
+        enableACME = cfg.nginx.enableSSL;
+        locations."/" = {
+          proxyPass = "http://unix:/run/pr-tracker/pr-tracker.sock:/pr-tracker.html";
+          extraConfig = ''
+            proxy_http_version 1.1;
+          '';
+        };
+      };
+    };
   };
 
   meta = with lib; {
