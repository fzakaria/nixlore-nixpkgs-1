From: "jerrita" <je5r1ta@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kubernetes: add ipv6 support
Date: Thu, 08 Aug 2024 13:44:01 +0000
Message-ID: <333229.patch.1afd97b75d0f@nixpkgs.nixlore.dev>
In-Reply-To: <333229@nixpkgs.nixlore.dev>
References: <333229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333229/commits/1afd97b75d0f015154f22320e16a5ee1d7eb0b55
X-GitHub-Login: jerrita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/cluster/kubernetes/flannel.nix   | 17 ++++++++-
 .../services/cluster/kubernetes/kubelet.nix   | 18 ++++++++-
 nixos/modules/services/networking/flannel.nix | 38 +++++++++++++++++++
 3 files changed, 69 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/cluster/kubernetes/flannel.nix b/nixos/modules/services/cluster/kubernetes/flannel.nix
index 93a460971055..1c8acb83216b 100644
--- a/nixos/modules/services/cluster/kubernetes/flannel.nix
+++ b/nixos/modules/services/cluster/kubernetes/flannel.nix
@@ -6,6 +6,19 @@ let
   top = config.services.kubernetes;
   cfg = top.flannel;
 
+  extractIpv4Cidr = cidr:
+    let v4 = builtins.head (lib.strings.splitString "," cidr);
+    in if builtins.match ".*\\..*/.*" v4 != null then v4 else null;
+
+  extractIpv6Cidr = cidr:
+    let parts = lib.strings.splitString "," cidr;
+    in if builtins.length parts == 2 then builtins.elemAt parts 1 else
+       if builtins.match ":.*" (builtins.head parts) != null then builtins.head parts else null;
+
+  clusterCidr = top.clusterCidr;
+  clusterIpv4Cidr = extractIpv4Cidr clusterCidr;
+  clusterIpv6Cidr = extractIpv6Cidr clusterCidr;
+
   # we want flannel to use kubernetes itself as configuration backend, not direct etcd
   storageBackend = "kubernetes";
 in
@@ -25,9 +38,9 @@ in
   ###### implementation
   config = mkIf cfg.enable {
     services.flannel = {
-
       enable = mkDefault true;
-      network = mkDefault top.clusterCidr;
+      network = mkDefault clusterIpv4Cidr;
+      ipv6Network = mkDefault clusterIpv6Cidr;
       inherit storageBackend;
       nodeName = config.services.kubernetes.kubelet.hostname;
     };
diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
index f36edeaf64ce..f72d10a2065c 100644
--- a/nixos/modules/services/cluster/kubernetes/kubelet.nix
+++ b/nixos/modules/services/cluster/kubernetes/kubelet.nix
@@ -61,11 +61,13 @@ let
     containerRuntimeEndpoint = cfg.containerRuntimeEndpoint;
     healthzPort = cfg.healthz.port;
     healthzBindAddress = cfg.healthz.bind;
+    failSwapOn = cfg.failSwapOn;
   } // lib.optionalAttrs (cfg.tlsCertFile != null)  { tlsCertFile = cfg.tlsCertFile; }
     // lib.optionalAttrs (cfg.tlsKeyFile != null)   { tlsPrivateKeyFile = cfg.tlsKeyFile; }
     // lib.optionalAttrs (cfg.clusterDomain != "")  { clusterDomain = cfg.clusterDomain; }
-    // lib.optionalAttrs (cfg.clusterDns != "")     { clusterDNS = [ cfg.clusterDns ] ; }
+    // lib.optionalAttrs (cfg.clusterDns != "")     { clusterDNS = [ cfg.clusterDns ]; }
     // lib.optionalAttrs (cfg.featureGates != [])   { featureGates = cfg.featureGates; }
+    // cfg.extraConfig
   ));
 
   manifestPath = "kubernetes/manifests";
@@ -178,6 +180,12 @@ in
 
     enable = mkEnableOption "Kubernetes kubelet";
 
+    extraConfig = mkOption {
+      description = "Kubernetes kubelet extra config file options.";
+      default = {};
+      type = attrs;
+    };
+
     extraOpts = mkOption {
       description = "Kubernetes kubelet extra command line options.";
       default = "";
@@ -225,6 +233,13 @@ in
       type = nullOr str;
     };
 
+    failSwapOn = mkOption {
+      description = "Needed to be false if you use swap";
+      default = true;
+      type = bool;
+      example = false;
+    };
+
     registerNode = mkOption {
       description = "Whether to auto register kubelet with API server.";
       default = true;
@@ -334,7 +349,6 @@ in
             --kubeconfig=${kubeconfig} \
             ${optionalString (cfg.nodeIp != null)
               "--node-ip=${cfg.nodeIp}"} \
-            --pod-infra-container-image=pause \
             ${optionalString (cfg.manifests != {})
               "--pod-manifest-path=/etc/${manifestPath}"} \
             ${optionalString (taints != "")
diff --git a/nixos/modules/services/networking/flannel.nix b/nixos/modules/services/networking/flannel.nix
index c55557b668b8..2b8182e95ba0 100644
--- a/nixos/modules/services/networking/flannel.nix
+++ b/nixos/modules/services/networking/flannel.nix
@@ -6,10 +6,15 @@ let
   cfg = config.services.flannel;
 
   networkConfig = filterAttrs (n: v: v != null) {
+    EnableIPv6 = cfg.ipv6Network != null;
     Network = cfg.network;
+    IPv6Network = cfg.ipv6Network;
     SubnetLen = cfg.subnetLen;
     SubnetMin = cfg.subnetMin;
     SubnetMax = cfg.subnetMax;
+    Ipv6SubnetLen = cfg.ipv6SubnetLen;
+    Ipv6SubnetMin = cfg.ipv6SubnetMin;
+    Ipv6SubnetMax = cfg.ipv6SubnetMax;
     Backend = cfg.backend;
   };
 in {
@@ -82,6 +87,11 @@ in {
       type = types.str;
     };
 
+    ipv6Network = mkOption {
+      description = " IPv6 network in CIDR format to use for the entire flannel network.";
+      type = types.nullOr types.str;
+    };
+
     nodeName = mkOption {
       description = ''
         Needed when running with Kubernetes as backend as this cannot be auto-detected";
@@ -126,6 +136,34 @@ in {
       default = null;
     };
 
+    ipv6SubnetLen = mkOption {
+      description = ''
+        The size of the ipv6 subnet allocated to each host. Defaults to 64 (i.e. /64)
+        unless Ipv6Network was configured to be smaller than a /62 in which case
+        it is two less than the network.
+      '';
+      type = types.int;
+      default = 24;
+    };
+
+    ipv6SubnetMin = mkOption {
+      description = ''
+        The beginning of IPv6 range which the subnet allocation should start with.
+        Defaults to the second subnet of Ipv6Network.
+      '';
+      type = types.nullOr types.str;
+      default = null;
+    };
+
+    ipv6SubnetMax = mkOption {
+      description = ''
+        The end of the IPv6 range at which the subnet allocation should end with.
+        Defaults to the last subnet of Ipv6Network.
+      '';
+      type = types.nullOr types.str;
+      default = null;
+    };
+
     backend = mkOption {
       description = "Type of backend to use and specific configurations for that backend.";
       type = types.attrs;
