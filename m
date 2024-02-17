From: "Timothy DeHerrera" <tim@nrdxp.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/github-runners: allow removing nix from PATH
Date: Sat, 17 Feb 2024 20:27:58 +0000
Message-ID: <289607.patch.5e8326122052@nixpkgs.nixlore.dev>
In-Reply-To: <289607@nixpkgs.nixlore.dev>
References: <289607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289607/commits/5e8326122052eb1125dcf729a28dfccb6c705e7c
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to not break existing users, we still default to having Nix
in the path, but users can now optionally remove it.

Nix can be considered a huge attack surface, so runners that don't need
it probably shouldn't have it.

In order to realize the added security benefits, the daemon socket is
not accessible when Nix is removed from the path.
---
 .../continuous-integration/github-runner/options.nix      | 8 ++++++++
 .../continuous-integration/github-runner/service.nix      | 8 ++++----
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner/options.nix b/nixos/modules/services/continuous-integration/github-runner/options.nix
index 193261fc2a9f..8f37a02c737e 100644
--- a/nixos/modules/services/continuous-integration/github-runner/options.nix
+++ b/nixos/modules/services/continuous-integration/github-runner/options.nix
@@ -142,6 +142,14 @@ with lib;
           default = false;
         };
 
+        nixInPath = mkOption {
+          type = types.bool;
+          description = mdDoc ''
+            Add Nix to `PATH` of the service to make it available to workflows.
+          '';
+          default = true;
+        };
+
         replace = mkOption {
           type = types.bool;
           description = mdDoc ''
diff --git a/nixos/modules/services/continuous-integration/github-runner/service.nix b/nixos/modules/services/continuous-integration/github-runner/service.nix
index fccdcc116a21..87c1da8f1763 100644
--- a/nixos/modules/services/continuous-integration/github-runner/service.nix
+++ b/nixos/modules/services/continuous-integration/github-runner/service.nix
@@ -55,9 +55,9 @@ with lib;
         git
         gnutar
         gzip
-      ]) ++ [
-        config.nix.package
-      ] ++ cfg.extraPackages;
+      ])
+      ++ cfg.extraPackages
+      ++ lib.optional cfg.nixInPath config.nix.package;
 
       serviceConfig = mkMerge [
         {
@@ -220,7 +220,7 @@ with lib;
             "-${cfg.tokenFile}"
             # Token file in the state directory
             "${stateDir}/${currentConfigTokenFilename}"
-          ];
+          ] ++ optional (!cfg.nixInPath) "/nix/var/nix/daemon-socket";
 
           KillSignal = "SIGINT";
 
