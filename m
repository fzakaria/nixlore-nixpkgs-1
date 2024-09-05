From: "Vivek" <vivek@master-hax.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/endlessh-go: fix firewall bugs
Date: Thu, 05 Sep 2024 03:16:30 +0000
Message-ID: <339701.patch.17a46028b978@nixpkgs.nixlore.dev>
In-Reply-To: <339701@nixpkgs.nixlore.dev>
References: <339701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339701/commits/17a46028b978a68ed613716fbe0daaab71d311ac
X-GitHub-Login: master-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this change fixes 2 major bugs in the endlessh-go service's firewall options:

1. prometheus port unexpectedly allowed through firewall (services.endlessh-go.openFirewall)

the description of the option is "Whether to open a firewall port for the SSH listener." however as we can see, both the ssh listener AND the prometheus listener have their ports opened. this is especially troublesome because endlessh-go (i guess as an artifact of being developed for docker) defaults the prometheus listener to 0.0.0.0.

2. the prometheus port unexpectedly allowed through firewall when prometheus is disabled (services.endlessh-go.prometheus.enable)

even when prometheus is disabled, its port is allowed through the firewall
---
 nixos/modules/services/security/endlessh-go.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/endlessh-go.nix b/nixos/modules/services/security/endlessh-go.nix
index 480bfc8cb9ef..20c3a3da4112 100644
--- a/nixos/modules/services/security/endlessh-go.nix
+++ b/nixos/modules/services/security/endlessh-go.nix
@@ -131,7 +131,7 @@ in
     };
 
     networking.firewall.allowedTCPPorts = with cfg;
-      optionals openFirewall [ port prometheus.port ];
+      optionals openFirewall [ port ];
   };
 
   meta.maintainers = with maintainers; [ azahi ];
