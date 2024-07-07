From: "happyearthbytes" <103777273+happyearthbytes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update proxy.nix
Date: Sun, 07 Jul 2024 23:08:36 +0000
Message-ID: <325372.patch.4a243867783d@nixpkgs.nixlore.dev>
In-Reply-To: <325372@nixpkgs.nixlore.dev>
References: <325372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325372/commits/4a243867783d1502cadc227e07cdc955e2b05782
X-GitHub-Login: happyearthbytes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kubernetes: Fix proxy default hostname to use fqdn
---
 nixos/modules/services/cluster/kubernetes/proxy.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/cluster/kubernetes/proxy.nix b/nixos/modules/services/cluster/kubernetes/proxy.nix
index c09e7695f2a4..b3e81b75f17a 100644
--- a/nixos/modules/services/cluster/kubernetes/proxy.nix
+++ b/nixos/modules/services/cluster/kubernetes/proxy.nix
@@ -38,8 +38,8 @@ in
 
     hostname = mkOption {
       description = "Kubernetes proxy hostname override.";
-      default = config.networking.hostName;
-      defaultText = literalExpression "config.networking.hostName";
+      default = config.networking.fqdn;
+      defaultText = literalExpression "config.networking.fqdn";
       type = str;
     };
 
