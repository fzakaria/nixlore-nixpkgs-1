From: "Sumit Kumar" <sumitkumar@kgpian.iitkgp.ac.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rke2: fix validation message for agent token requirement
Date: Fri, 09 May 2025 08:50:39 +0000
Message-ID: <405511.patch.541d11f58c6a@nixpkgs.nixlore.dev>
In-Reply-To: <405511@nixpkgs.nixlore.dev>
References: <405511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405511/commits/541d11f58c6aa12390aa951d0961904428f1a454
X-GitHub-Login: SumitKumar-17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The message incorrectly stated that 'agentToken' or 'agentTokenFile' should be set when role is 'agent', which is misleading. Corrected it to state that these should NOT be set for the 'agent' role.
---
 nixos/modules/services/cluster/rke2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/cluster/rke2/default.nix b/nixos/modules/services/cluster/rke2/default.nix
index 1c7ef3af1c8a..6e0cfd9df3fe 100644
--- a/nixos/modules/services/cluster/rke2/default.nix
+++ b/nixos/modules/services/cluster/rke2/default.nix
@@ -228,7 +228,7 @@ in
       }
       {
         assertion = cfg.role == "agent" -> !(cfg.agentTokenFile != null || cfg.agentToken != "");
-        message = "agentToken or agentTokenFile should be set if role is 'agent'";
+        message = "agentToken or agentTokenFile should NOT be set if role is 'agent'";
       }
       {
         assertion = cfg.role == "agent" -> !(cfg.disable != [ ]);
