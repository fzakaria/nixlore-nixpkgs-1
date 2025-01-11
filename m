From: "hazel" <hazel@meows.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudflared: support passing extra args
Date: Sat, 11 Jan 2025 06:04:27 +0000
Message-ID: <372846.patch.a2319b5b7df6@nixpkgs.nixlore.dev>
In-Reply-To: <372846@nixpkgs.nixlore.dev>
References: <372846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372846/commits/a2319b5b7df632488076870911314f727aa34aad
X-GitHub-Login: fractalbeauty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/cloudflared.nix       | 38 ++++++++++++++++++-
 1 file changed, 36 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
index dd03daefe710..3e097f72c9f7 100644
--- a/nixos/modules/services/networking/cloudflared.nix
+++ b/nixos/modules/services/networking/cloudflared.nix
@@ -2,6 +2,7 @@
   config,
   lib,
   pkgs,
+  utils,
   ...
 }:
 let
@@ -299,6 +300,30 @@ in
           default = "http_status:404";
         };
       };
+
+    };
+
+    extraGlobalArgs = lib.mkOption {
+      type = with lib.types; listOf str;
+      default = [ ];
+      example = [
+        "--loglevel"
+        "debug"
+      ];
+      description = ''
+        Extra arguments to pass to cloudflared
+        that are common to all tunnel subcommands.
+      '';
+    };
+
+    extraRunArgs = lib.mkOption {
+      type = with lib.types; listOf str;
+      default = [ ];
+      example = [ "--post-quantum" ];
+      description = ''
+        Extra arguments to pass to cloudflared
+        that are specific to the run subcommand.
+      '';
     };
   };
 
@@ -370,8 +395,17 @@ in
           LoadCredential = [
             "credentials.json:${tunnel.credentialsFile}"
           ] ++ (lib.optional (certFile != null) "cert.pem:certFile");
-
-          ExecStart = "${cfg.package}/bin/cloudflared tunnel --config=${mkConfigFile} --no-autoupdate run";
+          ExecStart = utils.escapeSystemdExecArgs (
+            [
+              "${cfg.package}/bin/cloudflared"
+              "tunnel"
+              "--config=${mkConfigFile}"
+              "--no-autoupdate"
+            ]
+            ++ cfg.extraGlobalArgs
+            ++ [ "run" ]
+            ++ cfg.extraRunArgs
+          );
           Restart = "on-failure";
           DynamicUser = true;
         };
