From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/56] nixos/services.kubernetes.pki: fmt
Date: Tue, 27 Aug 2024 19:58:21 +0000
Message-ID: <337780.patch.1b3e1610a5a4@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/1b3e1610a5a470726ebe185d9b32c99d10df5d62
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/cluster/kubernetes/pki.nix       | 54 ++++++++++---------
 1 file changed, 28 insertions(+), 26 deletions(-)

diff --git a/nixos/modules/services/cluster/kubernetes/pki.nix b/nixos/modules/services/cluster/kubernetes/pki.nix
index db1a42a6dd70..a253b6755f4c 100644
--- a/nixos/modules/services/cluster/kubernetes/pki.nix
+++ b/nixos/modules/services/cluster/kubernetes/pki.nix
@@ -266,32 +266,34 @@ in
       # - it assumes that it is clusterAdmin or can gain clusterAdmin rights through serviceAccount
       # - it is designed to be used with k8s system components only
       # - it would be better with a more Nix-oriented way of managing addons
-      systemd.services.kube-addon-manager = lib.mkIf top.addonManager.enable (lib.mkMerge [
-        {
-          environment.KUBECONFIG =
-            with cfg.certs.addonManager;
-            top.lib.mkKubeConfig "addon-manager" {
-              server = top.apiserverAddress;
-              certFile = cert;
-              keyFile = key;
-            };
-        }
-
-        (lib.optionalAttrs (top.addonManager.bootstrapAddons != { }) {
-          serviceConfig.PermissionsStartOnly = true;
-          preStart =
-            with pkgs;
-            let
-              files = mapAttrsToList (
-                n: v: writeText "${n}.json" (builtins.toJSON v)
-              ) top.addonManager.bootstrapAddons;
-            in
-            ''
-              export KUBECONFIG=${clusterAdminKubeconfig}
-              ${top.package}/bin/kubectl apply -f ${concatStringsSep " \\\n -f " files}
-            '';
-        })
-      ]);
+      systemd.services.kube-addon-manager = lib.mkIf top.addonManager.enable (
+        lib.mkMerge [
+          {
+            environment.KUBECONFIG =
+              with cfg.certs.addonManager;
+              top.lib.mkKubeConfig "addon-manager" {
+                server = top.apiserverAddress;
+                certFile = cert;
+                keyFile = key;
+              };
+          }
+
+          (lib.optionalAttrs (top.addonManager.bootstrapAddons != { }) {
+            serviceConfig.PermissionsStartOnly = true;
+            preStart =
+              with pkgs;
+              let
+                files = mapAttrsToList (
+                  n: v: writeText "${n}.json" (builtins.toJSON v)
+                ) top.addonManager.bootstrapAddons;
+              in
+              ''
+                export KUBECONFIG=${clusterAdminKubeconfig}
+                ${top.package}/bin/kubectl apply -f ${concatStringsSep " \\\n -f " files}
+              '';
+          })
+        ]
+      );
 
       environment.etc.${cfg.etcClusterAdminKubeconfig}.source = lib.mkIf (
         cfg.etcClusterAdminKubeconfig != null
