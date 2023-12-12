From: =?utf-8?q?Christian_H=C3=B6ppner?= <christian.hoppner@serokell.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] [OPS-1102] Allow BK agent concurrency
Date: Tue, 12 Dec 2023 08:47:33 +0000
Message-ID: <273738.patch.0622ee898c8c@nixpkgs.nixlore.dev>
In-Reply-To: <273738@nixpkgs.nixlore.dev>
References: <273738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273738/commits/0622ee898c8cdee2b1a7677e70fa4ea7aed6b00c
X-GitHub-Login: Sereja313
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../buildkite-agents.nix                      | 62 ++++++++++++-------
 nixos/tests/buildkite-agents.nix              | 20 +++++-
 2 files changed, 59 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/buildkite-agents.nix b/nixos/modules/services/continuous-integration/buildkite-agents.nix
index a35ca4168074..d82ba5234196 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agents.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agents.nix
@@ -22,6 +22,23 @@ let
         description = lib.mdDoc "Whether to enable this buildkite agent";
       };
 
+      count = lib.mkOption {
+        default = 1;
+        type = lib.types.int;
+        description = "How many instances of this agent to start";
+      };
+
+      extraServiceConfig = lib.mkOption {
+        default = {};
+        type = lib.types.attrs;
+        description = "Attributes recursively merged into each unit's serviceConfig";
+        example = lib.literalExample ''
+          {
+            EnvironmentFile = "/run/secrets/buildkite/environment";
+          }
+        '';
+      };
+
       package = lib.mkOption {
         default = pkgs.buildkite-agent;
         defaultText = lib.literalExpression "pkgs.buildkite-agent";
@@ -159,16 +176,17 @@ in
     "buildkite-agent-${name}" = { };
   });
 
-  config.systemd.services = mapAgents (name: cfg: {
-    "buildkite-agent-${name}" = {
-      description = "Buildkite Agent";
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
-      path = cfg.runtimePackages ++ [ cfg.package pkgs.coreutils ];
-      environment = config.networking.proxy.envVars // {
-        HOME = cfg.dataDir;
-        NIX_REMOTE = "daemon";
-      };
+  config.systemd.services = mapAgents (name: cfg:
+    lib.mkMerge ((lib.flip map) (lib.range 1 cfg.count) (n: {
+      "buildkite-agent-${name}-${toString n}" =
+        { description = "Buildkite Agent";
+          wantedBy = [ "multi-user.target" ];
+          after = [ "network.target" ];
+          path = cfg.runtimePackages ++ [ cfg.package pkgs.coreutils ];
+          environment = config.networking.proxy.envVars // {
+            HOME = cfg.dataDir;
+            NIX_REMOTE = "daemon";
+          };
 
       ## NB: maximum care is taken so that secrets (ssh keys and the CI token)
       ##     don't end up in the Nix store.
@@ -196,18 +214,18 @@ in
           EOF
         '';
 
-      serviceConfig = {
-        ExecStart = "${cfg.package}/bin/buildkite-agent start --config ${cfg.dataDir}/buildkite-agent.cfg";
-        User = "buildkite-agent-${name}";
-        RestartSec = 5;
-        Restart = "on-failure";
-        TimeoutSec = 10;
-        # set a long timeout to give buildkite-agent a chance to finish current builds
-        TimeoutStopSec = "2 min";
-        KillMode = "mixed";
-      };
-    };
-  });
+          serviceConfig =
+            { ExecStart = "${cfg.package}/bin/buildkite-agent start --config ${cfg.dataDir}/buildkite-agent.cfg";
+              User = "buildkite-agent-${name}";
+              RestartSec = 5;
+              Restart = "on-failure";
+              TimeoutSec = 10;
+              # set a long timeout to give buildkite-agent a chance to finish current builds
+              TimeoutStopSec = "2 min";
+              KillMode = "mixed";
+            } // cfg.extraServiceConfig;
+        };
+    })));
 
   config.assertions = mapAgents (name: cfg: [{
     assertion = cfg.hooksPath != hooksDir cfg.hooks -> cfg.hooks == { };
diff --git a/nixos/tests/buildkite-agents.nix b/nixos/tests/buildkite-agents.nix
index a5abfdb5e2e5..3a7275f57e00 100644
--- a/nixos/tests/buildkite-agents.nix
+++ b/nixos/tests/buildkite-agents.nix
@@ -1,6 +1,8 @@
 import ./make-test-python.nix ({ lib, pkgs, ... }:
 
-{
+let
+  envFile = pkgs.writeText "environment" "FOO=bar";
+in {
   name = "buildkite-agent";
   meta.maintainers = with lib.maintainers; [ flokli ];
 
@@ -13,6 +15,11 @@ import ./make-test-python.nix ({ lib, pkgs, ... }:
       two = {
         tokenPath = (pkgs.writeText "my-token" "1234");
       };
+      concurrent = {
+        tokenPath = (pkgs.writeText "my-token" "9123");
+        extraServiceConfig.EnvironmentFile = "${envFile}";
+        count = 8;
+      };
     };
   };
 
@@ -25,5 +32,16 @@ import ./make-test-python.nix ({ lib, pkgs, ... }:
     machine.wait_for_file("/var/lib/buildkite-agent-one/.ssh/id_rsa")
 
     machine.wait_for_file("/var/lib/buildkite-agent-two/buildkite-agent.cfg")
+
+    machine.wait_for_file("/var/lib/buildkite-agent-concurrent/buildkite-agent.cfg")
+
+    # Make sure all 8 concurrent agent units exist and have the environment file set
+    for n in range(1, 8):
+        i = machine.get_unit_info("buildkite-agent-concurrent-{}".format(n))
+        assert (
+            "${envFile}"
+            in i["EnvironmentFiles"]
+        )
+        assert i["LoadState"] == "loaded"
   '';
 })
