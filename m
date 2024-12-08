From: "Mel Bourgeois" <mason.bourgeois@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/datadog-agent: migrate deprecated config & set bin option
Date: Sun, 08 Dec 2024 00:43:29 +0000
Message-ID: <362994.patch.a6141a01ab20@nixpkgs.nixlore.dev>
In-Reply-To: <362994@nixpkgs.nixlore.dev>
References: <362994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362994/commits/a6141a01ab200a829f5fe5bc8a681f8f4c7a11f9
X-GitHub-Login: Smona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bbcd0f30526ddf8bc406bec429251faf1667a2d2)
---
 nixos/modules/services/monitoring/datadog-agent.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/datadog-agent.nix b/nixos/modules/services/monitoring/datadog-agent.nix
index 04232b3c9346..de27a2ede387 100644
--- a/nixos/modules/services/monitoring/datadog-agent.nix
+++ b/nixos/modules/services/monitoring/datadog-agent.nix
@@ -16,7 +16,13 @@ let
   // optionalAttrs (cfg.ddUrl != null) { dd_url = cfg.ddUrl; }
   // optionalAttrs (cfg.site != null) { site = cfg.site; }
   // optionalAttrs (cfg.tags != null ) { tags = concatStringsSep ", " cfg.tags; }
-  // optionalAttrs (cfg.enableLiveProcessCollection) { process_config = { enabled = "true"; }; }
+  // optionalAttrs (cfg.enableLiveProcessCollection) {
+    process_config = {
+      dd_agent_bin = "${datadogPkg}/bin/agent";
+      process_collection.enabled = "true";
+      container_collection.enabled = "true";
+    };
+  }
   // optionalAttrs (cfg.enableTraceAgent) { apm_config = { enabled = true; }; }
   // cfg.extraConfig;
 
