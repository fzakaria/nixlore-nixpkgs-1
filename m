From: "haidyi" <haidyi@cs.unc.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kube-scheduler default secure-port changed to 10259
Date: Mon, 10 Feb 2025 04:04:41 +0000
Message-ID: <380811.patch.8ddeaefb80c4@nixpkgs.nixlore.dev>
In-Reply-To: <380811@nixpkgs.nixlore.dev>
References: <380811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380811/commits/8ddeaefb80c4ae52321d9adfd50e80990cc36d32
X-GitHub-Login: HaidYi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/kubernetes/scheduler.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/cluster/kubernetes/scheduler.nix b/nixos/modules/services/cluster/kubernetes/scheduler.nix
index 3cab4ce492b2..b0f40d3f1239 100644
--- a/nixos/modules/services/cluster/kubernetes/scheduler.nix
+++ b/nixos/modules/services/cluster/kubernetes/scheduler.nix
@@ -43,9 +43,9 @@ in
       default = true;
     };
 
-    port = lib.mkOption {
-      description = "Kubernetes scheduler listening port.";
-      default = 10251;
+    securePort = lib.mkOption {
+      description = "Kubernetes scheduler secure listening port.";
+      default = 10259;
       type = port;
     };
 
@@ -81,7 +81,7 @@ in
                     } \
                     --kubeconfig=${top.lib.mkKubeConfig "kube-scheduler" cfg.kubeconfig} \
                     --leader-elect=${lib.boolToString cfg.leaderElect} \
-                    --secure-port=${toString cfg.port} \
+                    --secure-port=${toString cfg.securePort} \
                     ${lib.optionalString (cfg.verbosity != null) "--v=${toString cfg.verbosity}"} \
                     ${cfg.extraOpts}
         '';
