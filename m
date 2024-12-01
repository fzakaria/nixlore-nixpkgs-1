From: "RMT" <d.rong@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/k3s: add extraKubeProxyConfig option to add nftables to k3s's path
Date: Sun, 01 Dec 2024 15:47:37 +0000
Message-ID: <360796.patch.7ece479f390f@nixpkgs.nixlore.dev>
In-Reply-To: <360796@nixpkgs.nixlore.dev>
References: <360796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360796/commits/7ece479f390f992bf65cdc87cd575c8cc6817ffb
X-GitHub-Login: RMTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/cluster/k3s/default.nix  | 25 +++++++++++++++++++
 .../networking/cluster/k3s/builder.nix        |  2 ++
 2 files changed, 27 insertions(+)

diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
index 2925745c9e09..bf7f632ab731 100644
--- a/nixos/modules/services/cluster/k3s/default.nix
+++ b/nixos/modules/services/cluster/k3s/default.nix
@@ -434,6 +434,22 @@ in
         for further information.
       '';
     };
+
+    extraKubeProxyConfig = lib.mkOption {
+      type = with lib.types; attrsOf anything;
+      default = { };
+      example = {
+        mode = "nftables";
+        clientConnection.kubeconfig = "/var/lib/rancher/k3s/agent/kubeproxy.kubeconfig";
+      };
+      description = ''
+        Extra configuration to add to the kube-proxy's configuration file. The subset of the kube-proxy's
+        configuration that can be configured via a file is defined by the
+        [KubeProxyConfiguration](https://kubernetes.io/docs/reference/config-api/kube-proxy-config.v1alpha1/)
+        struct. Note that the kubeconfig param will be override by `clientConnection.kubeconfig`, so you must
+        set the `clientConnection.kubeconfig` if you want to use `extraKubeProxyConfig`.
+      '';
+    };
   };
 
   # implementation
@@ -486,6 +502,14 @@ in
           }
           // kubeletParams
         );
+
+        kubeProxyConfig = (pkgs.formats.yaml { }).generate "k3s-kubeProxy-config" (
+          {
+            apiVersion = "kubeproxy.config.k8s.io/v1alpha1";
+            kind = "KubeProxyConfiguration";
+          }
+          // cfg.extraKubeProxyConfig
+        );
       in
       {
         description = "k3s service";
@@ -521,6 +545,7 @@ in
             ++ (lib.optional (cfg.tokenFile != null) "--token-file ${cfg.tokenFile}")
             ++ (lib.optional (cfg.configPath != null) "--config ${cfg.configPath}")
             ++ (lib.optional (kubeletParams != { }) "--kubelet-arg=config=${kubeletConfig}")
+            ++ (lib.optional (cfg.extraKubeProxyConfig != { }) "--kube-proxy-arg=config=${kubeProxyConfig}")
             ++ (lib.flatten cfg.extraFlags)
           );
         };
diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
index abf25306acab..551aef8d8ae2 100644
--- a/pkgs/applications/networking/cluster/k3s/builder.nix
+++ b/pkgs/applications/networking/cluster/k3s/builder.nix
@@ -50,6 +50,7 @@ lib:
   iproute2,
   ipset,
   iptables,
+  nftables,
   kmod,
   lib,
   libseccomp,
@@ -362,6 +363,7 @@ buildGoModule rec {
     kmod
     socat
     iptables
+    nftables
     iproute2
     ipset
     bridge-utils
