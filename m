From: "Andrew Morgan" <andrew@amorgan.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] open-webui: Add `environmentFile` option
Date: Thu, 15 Aug 2024 11:15:17 +0000
Message-ID: <334830.patch.67eb12c0ed95@nixpkgs.nixlore.dev>
In-Reply-To: <334830@nixpkgs.nixlore.dev>
References: <334830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334830/commits/67eb12c0ed95b9cd8f98948d6c9bc7cdbf92660f
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option allows passing secrets to Open WebUI without directly
exposing them in nix configuration.
---
 nixos/modules/services/misc/open-webui.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/services/misc/open-webui.nix b/nixos/modules/services/misc/open-webui.nix
index e2ed7080c922..abe27ccdbcf7 100644
--- a/nixos/modules/services/misc/open-webui.nix
+++ b/nixos/modules/services/misc/open-webui.nix
@@ -60,6 +60,17 @@ in
         '';
       };
 
+      environmentFile = lib.mkOption {
+        description = ''
+          Environment file to be passed to the systemd service.
+          Useful for passing secrets to the service to prevent them from being
+          world-readable in the Nix store.
+        '';
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        example = "/var/lib/secrets/openWebuiSecrets";
+      };
+
       openFirewall = lib.mkOption {
         type = types.bool;
         default = false;
@@ -86,6 +97,7 @@ in
 
       serviceConfig = {
         ExecStart = "${lib.getExe cfg.package} serve --host ${cfg.host} --port ${toString cfg.port}";
+        EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
         WorkingDirectory = cfg.stateDir;
         StateDirectory = "open-webui";
         RuntimeDirectory = "open-webui";
