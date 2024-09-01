From: "Sarah Brofeldt" <sarah@qtr.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kubernetes: amend dns addon clusterDns list
Date: Sun, 01 Sep 2024 13:14:48 +0000
Message-ID: <338801.patch.a1863c871e3f@nixpkgs.nixlore.dev>
In-Reply-To: <338801@nixpkgs.nixlore.dev>
References: <338801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338801/commits/a1863c871e3fc1a317f8d671a113f13dc3d0a9c2
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With 24.11, this is the required type, and we rely on this for the NixOS
tests
---
 nixos/modules/services/cluster/kubernetes/addons/dns.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/cluster/kubernetes/addons/dns.nix b/nixos/modules/services/cluster/kubernetes/addons/dns.nix
index f18003527064..a03aa7329a32 100644
--- a/nixos/modules/services/cluster/kubernetes/addons/dns.nix
+++ b/nixos/modules/services/cluster/kubernetes/addons/dns.nix
@@ -366,7 +366,7 @@ in {
       };
     };
 
-    services.kubernetes.kubelet.clusterDns = mkDefault cfg.clusterIp;
+    services.kubernetes.kubelet.clusterDns = mkDefault [ cfg.clusterIp ];
   };
 
   meta.buildDocsInSandbox = false;
