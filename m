From: "FooBarQuaxx" <foobarquaxx@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix path to agent-bootstrapper.jar for gocd agent.
Date: Fri, 11 Jul 2025 22:17:43 +0000
Message-ID: <424445.patch.6230da386d98@nixpkgs.nixlore.dev>
In-Reply-To: <424445@nixpkgs.nixlore.dev>
References: <424445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424445/commits/6230da386d981a04bf954ceeec153f57d00fcb88
X-GitHub-Login: FooBarQuaxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add missing lib component in agent-bootstrapper.jar gocd-agent service
script.
---
 .../services/continuous-integration/gocd-agent/default.nix      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/gocd-agent/default.nix b/nixos/modules/services/continuous-integration/gocd-agent/default.nix
index dd5014542507..7e4fd63b19f5 100644
--- a/nixos/modules/services/continuous-integration/gocd-agent/default.nix
+++ b/nixos/modules/services/continuous-integration/gocd-agent/default.nix
@@ -216,7 +216,7 @@ in
         ${pkgs.git}/bin/git config --global --add http.sslCAinfo ${config.security.pki.caBundle}
         ${pkgs.jre}/bin/java ${lib.concatStringsSep " " cfg.startupOptions} \
                         ${lib.concatStringsSep " " cfg.extraOptions} \
-                              -jar ${pkgs.gocd-agent}/go-agent/agent-bootstrapper.jar \
+                              -jar ${pkgs.gocd-agent}/go-agent/lib/agent-bootstrapper.jar \
                               -serverUrl ${cfg.goServer}
       '';
 
