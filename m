From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] nixos/prowlarr: add settings option
Date: Fri, 21 Feb 2025 21:45:42 +0000
Message-ID: <384052.patch.7b0f7e269629@nixpkgs.nixlore.dev>
In-Reply-To: <384052@nixpkgs.nixlore.dev>
References: <384052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384052/commits/7b0f7e26962927ba1f6a02775e8dd35b8a252c28
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/prowlarr.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/prowlarr.nix b/nixos/modules/services/misc/prowlarr.nix
index 21296985b3ef..d0488241f2d2 100644
--- a/nixos/modules/services/misc/prowlarr.nix
+++ b/nixos/modules/services/misc/prowlarr.nix
@@ -6,7 +6,7 @@
 }:
 let
   cfg = config.services.prowlarr;
-
+  servarr = import ./servarr/settings-options.nix { inherit lib pkgs; };
 in
 {
   options = {
@@ -20,6 +20,10 @@ in
         default = false;
         description = "Open ports in the firewall for the Prowlarr web interface.";
       };
+
+      settings = servarr.mkServarrSettingsOptions "prowlarr" 9696;
+
+      environmentFiles = servarr.mkServarrEnvironmentFiles "prowlarr";
     };
   };
 
@@ -28,19 +32,22 @@ in
       description = "Prowlarr";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
+      environment = servarr.mkServarrSettingsEnvVars "PROWLARR" cfg.settings // {
+        HOME = "/var/empty";
+      };
 
       serviceConfig = {
         Type = "simple";
         DynamicUser = true;
         StateDirectory = "prowlarr";
+        EnvironmentFile = cfg.environmentFiles;
         ExecStart = "${lib.getExe cfg.package} -nobrowser -data=/var/lib/prowlarr";
         Restart = "on-failure";
       };
-      environment.HOME = "/var/empty";
     };
 
     networking.firewall = lib.mkIf cfg.openFirewall {
-      allowedTCPPorts = [ 9696 ];
+      allowedTCPPorts = [ cfg.settings.server.port ];
     };
   };
 }
