From: "RMT" <d.rong@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] change configPath to configFile
Date: Thu, 27 Jun 2024 11:41:07 +0000
Message-ID: <322884.patch.a80dd54919c9@nixpkgs.nixlore.dev>
In-Reply-To: <322884@nixpkgs.nixlore.dev>
References: <322884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322884/commits/a80dd54919c98b89ebcb391b4b830f7a9dd78b4d
X-GitHub-Login: RMTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/rke2/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/cluster/rke2/default.nix b/nixos/modules/services/cluster/rke2/default.nix
index 9ddbd299fdf8..9ee85ace6d6a 100644
--- a/nixos/modules/services/cluster/rke2/default.nix
+++ b/nixos/modules/services/cluster/rke2/default.nix
@@ -31,7 +31,7 @@ in
       default = "server";
     };
 
-    configPath = mkOption {
+    configFile = mkOption {
       type = types.path;
       description = "Load configuration from FILE.";
       default = "/etc/rancher/rke2/config.yaml";
@@ -202,12 +202,12 @@ in
   config = mkIf cfg.enable {
     assertions = [
       {
-        assertion = cfg.role == "agent" -> (builtins.pathExists cfg.configPath || cfg.serverAddr != "");
-        message = "serverAddr or configPath (with 'server' key) should be set if role is 'agent'";
+        assertion = cfg.role == "agent" -> (builtins.pathExists cfg.configFile || cfg.serverAddr != "");
+        message = "serverAddr or configFile (with 'server' key) should be set if role is 'agent'";
       }
       {
-        assertion = cfg.role == "agent" -> (builtins.pathExists cfg.configPath || cfg.tokenFile != null || cfg.token != "");
-        message = "token or tokenFile or configPath (with 'token' or 'token-file' keys) should be set if role is 'agent'";
+        assertion = cfg.role == "agent" -> (builtins.pathExists cfg.configFile || cfg.tokenFile != null || cfg.token != "");
+        message = "token or tokenFile or configFile (with 'token' or 'token-file' keys) should be set if role is 'agent'";
       }
       {
         assertion = cfg.role == "agent" -> ! (cfg.agentTokenFile != null || cfg.agentToken != "");
@@ -278,7 +278,7 @@ in
           "-${pkgs.kmod}/bin/modprobe overlay"
         ];
         ExecStart = "${cfg.package}/bin/rke2 '${cfg.role}' ${escapeShellArgs (
-             (optional (cfg.configPath != "/etc/rancher/rke2/config.yaml") "--config=${cfg.configPath}")
+             (optional (cfg.configFile != "/etc/rancher/rke2/config.yaml") "--config=${cfg.configFile}")
           ++ (optional cfg.debug "--debug")
           ++ (optional (cfg.dataDir != "/var/lib/rancher/rke2") "--data-dir=${cfg.dataDir}")
           ++ (optional (cfg.token != "") "--token=${cfg.token}")
