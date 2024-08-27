From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/56] nixos/services.kubernetes.kubelet: remove `with lib;`
Date: Tue, 27 Aug 2024 19:58:18 +0000
Message-ID: <337780.patch.be5013d58e46@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/be5013d58e469f4368c03f9a9c9bcf3420b72173
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/cluster/kubernetes/kubelet.nix   | 115 +++++++++---------
 1 file changed, 56 insertions(+), 59 deletions(-)

diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
index 98f601d8886e..6a7506096d27 100644
--- a/nixos/modules/services/cluster/kubernetes/kubelet.nix
+++ b/nixos/modules/services/cluster/kubernetes/kubelet.nix
@@ -5,9 +5,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   top = config.services.kubernetes;
   otop = options.services.kubernetes;
@@ -21,7 +18,7 @@ let
     else
       (pkgs.buildEnv {
         name = "kubernetes-cni-config";
-        paths = imap (
+        paths = lib.imap (
           i: entry: pkgs.writeTextDir "${toString (10 + i)}-${entry.type}.conf" (builtins.toJSON entry)
         ) cfg.cni.config;
       });
@@ -86,17 +83,17 @@ let
     { name, ... }:
     {
       options = {
-        key = mkOption {
+        key = lib.mkOption {
           description = "Key of taint.";
           default = name;
-          defaultText = literalMD "Name of this submodule.";
+          defaultText = lib.literalMD "Name of this submodule.";
           type = str;
         };
-        value = mkOption {
+        value = lib.mkOption {
           description = "Value of taint.";
           type = str;
         };
-        effect = mkOption {
+        effect = lib.mkOption {
           description = "Effect of taint.";
           example = "NoSchedule";
           type = enum [
@@ -108,60 +105,60 @@ let
       };
     };
 
-  taints = concatMapStringsSep "," (v: "${v.key}=${v.value}:${v.effect}") (
-    mapAttrsToList (n: v: v) cfg.taints
+  taints = lib.concatMapStringsSep "," (v: "${v.key}=${v.value}:${v.effect}") (
+    lib.mapAttrsToList (n: v: v) cfg.taints
   );
 in
 {
   imports = [
-    (mkRemovedOptionModule [ "services" "kubernetes" "kubelet" "applyManifests" ] "")
-    (mkRemovedOptionModule [ "services" "kubernetes" "kubelet" "cadvisorPort" ] "")
-    (mkRemovedOptionModule [ "services" "kubernetes" "kubelet" "allowPrivileged" ] "")
-    (mkRemovedOptionModule [ "services" "kubernetes" "kubelet" "networkPlugin" ] "")
-    (mkRemovedOptionModule [ "services" "kubernetes" "kubelet" "containerRuntime" ] "")
+    (lib.mkRemovedOptionModule [ "services" "kubernetes" "kubelet" "applyManifests" ] "")
+    (lib.mkRemovedOptionModule [ "services" "kubernetes" "kubelet" "cadvisorPort" ] "")
+    (lib.mkRemovedOptionModule [ "services" "kubernetes" "kubelet" "allowPrivileged" ] "")
+    (lib.mkRemovedOptionModule [ "services" "kubernetes" "kubelet" "networkPlugin" ] "")
+    (lib.mkRemovedOptionModule [ "services" "kubernetes" "kubelet" "containerRuntime" ] "")
   ];
 
   ###### interface
   options.services.kubernetes.kubelet = with lib.types; {
 
-    address = mkOption {
+    address = lib.mkOption {
       description = "Kubernetes kubelet info server listening address.";
       default = "0.0.0.0";
       type = str;
     };
 
-    clusterDns = mkOption {
+    clusterDns = lib.mkOption {
       description = "Use alternative DNS.";
       default = [ "10.1.0.1" ];
       type = listOf str;
     };
 
-    clusterDomain = mkOption {
+    clusterDomain = lib.mkOption {
       description = "Use alternative domain.";
       default = config.services.kubernetes.addons.dns.clusterDomain;
-      defaultText = literalExpression "config.${options.services.kubernetes.addons.dns.clusterDomain}";
+      defaultText = lib.literalExpression "config.${options.services.kubernetes.addons.dns.clusterDomain}";
       type = str;
     };
 
-    clientCaFile = mkOption {
+    clientCaFile = lib.mkOption {
       description = "Kubernetes apiserver CA file for client authentication.";
       default = top.caFile;
-      defaultText = literalExpression "config.${otop.caFile}";
+      defaultText = lib.literalExpression "config.${otop.caFile}";
       type = nullOr path;
     };
 
     cni = {
-      packages = mkOption {
+      packages = lib.mkOption {
         description = "List of network plugin packages to install.";
         type = listOf package;
         default = [ ];
       };
 
-      config = mkOption {
+      config = lib.mkOption {
         description = "Kubernetes CNI configuration.";
         type = listOf attrs;
         default = [ ];
-        example = literalExpression ''
+        example = lib.literalExpression ''
           [{
             "cniVersion": "0.3.1",
             "name": "mynet",
@@ -183,117 +180,117 @@ in
         '';
       };
 
-      configDir = mkOption {
+      configDir = lib.mkOption {
         description = "Path to Kubernetes CNI configuration directory.";
         type = nullOr path;
         default = null;
       };
     };
 
-    containerRuntimeEndpoint = mkOption {
+    containerRuntimeEndpoint = lib.mkOption {
       description = "Endpoint at which to find the container runtime api interface/socket";
       type = str;
       default = "unix:///run/containerd/containerd.sock";
     };
 
-    enable = mkEnableOption "Kubernetes kubelet";
+    enable = lib.mkEnableOption "Kubernetes kubelet";
 
-    extraOpts = mkOption {
+    extraOpts = lib.mkOption {
       description = "Kubernetes kubelet extra command line options.";
       default = "";
       type = separatedString " ";
     };
 
-    extraConfig = mkOption {
+    extraConfig = lib.mkOption {
       description = "Kubernetes kubelet extra configuration file entries.";
       default = { };
       type = attrsOf attrs;
     };
 
-    featureGates = mkOption {
+    featureGates = lib.mkOption {
       description = "Attribute set of feature gate";
       default = top.featureGates;
-      defaultText = literalExpression "config.${otop.featureGates}";
+      defaultText = lib.literalExpression "config.${otop.featureGates}";
       type = attrsOf bool;
     };
 
     healthz = {
-      bind = mkOption {
+      bind = lib.mkOption {
         description = "Kubernetes kubelet healthz listening address.";
         default = "127.0.0.1";
         type = str;
       };
 
-      port = mkOption {
+      port = lib.mkOption {
         description = "Kubernetes kubelet healthz port.";
         default = 10248;
         type = port;
       };
     };
 
-    hostname = mkOption {
+    hostname = lib.mkOption {
       description = "Kubernetes kubelet hostname override.";
-      defaultText = literalExpression "config.networking.fqdnOrHostName";
+      defaultText = lib.literalExpression "config.networking.fqdnOrHostName";
       type = str;
     };
 
     kubeconfig = top.lib.mkKubeConfigOptions "Kubelet";
 
-    manifests = mkOption {
+    manifests = lib.mkOption {
       description = "List of manifests to bootstrap with kubelet (only pods can be created as manifest entry)";
       type = attrsOf attrs;
       default = { };
     };
 
-    nodeIp = mkOption {
+    nodeIp = lib.mkOption {
       description = "IP address of the node. If set, kubelet will use this IP address for the node.";
       default = null;
       type = nullOr str;
     };
 
-    registerNode = mkOption {
+    registerNode = lib.mkOption {
       description = "Whether to auto register kubelet with API server.";
       default = true;
       type = bool;
     };
 
-    port = mkOption {
+    port = lib.mkOption {
       description = "Kubernetes kubelet info server listening port.";
       default = 10250;
       type = port;
     };
 
-    seedDockerImages = mkOption {
+    seedDockerImages = lib.mkOption {
       description = "List of docker images to preload on system";
       default = [ ];
       type = listOf package;
     };
 
-    taints = mkOption {
+    taints = lib.mkOption {
       description = "Node taints (https://kubernetes.io/docs/concepts/configuration/assign-pod-node/).";
       default = { };
       type = attrsOf (submodule [ taintOptions ]);
     };
 
-    tlsCertFile = mkOption {
+    tlsCertFile = lib.mkOption {
       description = "File containing x509 Certificate for HTTPS.";
       default = null;
       type = nullOr path;
     };
 
-    tlsKeyFile = mkOption {
+    tlsKeyFile = lib.mkOption {
       description = "File containing x509 private key matching tlsCertFile.";
       default = null;
       type = nullOr path;
     };
 
-    unschedulable = mkOption {
+    unschedulable = lib.mkOption {
       description = "Whether to set node taint to unschedulable=true as it is the case of node that has only master role.";
       default = false;
       type = bool;
     };
 
-    verbosity = mkOption {
+    verbosity = lib.mkOption {
       description = ''
         Optional glog verbosity level for logging statements. See
         <https://github.com/kubernetes/community/blob/master/contributors/devel/logging.md>
@@ -305,8 +302,8 @@ in
   };
 
   ###### implementation
-  config = mkMerge [
-    (mkIf cfg.enable {
+  config = lib.mkMerge [
+    (lib.mkIf cfg.enable {
 
       environment.etc."cni/net.d".source = cniConfig;
 
@@ -341,7 +338,7 @@ in
           ++ lib.optional config.boot.zfs.enabled config.boot.zfs.package
           ++ top.path;
         preStart = ''
-          ${concatMapStrings (img: ''
+          ${lib.concatMapStrings (img: ''
             echo "Seeding container image: ${img}"
             ${
               if (lib.hasSuffix "gz" img) then
@@ -352,7 +349,7 @@ in
           '') cfg.seedDockerImages}
 
           rm /opt/cni/bin/* || true
-          ${concatMapStrings (package: ''
+          ${lib.concatMapStrings (package: ''
             echo "Linking cni package: ${package}"
             ln -fs ${package}/bin/* /opt/cni/bin
           '') cfg.cni.packages}
@@ -368,12 +365,12 @@ in
                         --config=${kubeletConfig} \
                         --hostname-override=${cfg.hostname} \
                         --kubeconfig=${kubeconfig} \
-                        ${optionalString (cfg.nodeIp != null) "--node-ip=${cfg.nodeIp}"} \
+                        ${lib.optionalString (cfg.nodeIp != null) "--node-ip=${cfg.nodeIp}"} \
                         --pod-infra-container-image=pause \
-                        ${optionalString (cfg.manifests != { }) "--pod-manifest-path=/etc/${manifestPath}"} \
-                        ${optionalString (taints != "") "--register-with-taints=${taints}"} \
+                        ${lib.optionalString (cfg.manifests != { }) "--pod-manifest-path=/etc/${manifestPath}"} \
+                        ${lib.optionalString (taints != "") "--register-with-taints=${taints}"} \
                         --root-dir=${top.dataDir} \
-                        ${optionalString (cfg.verbosity != null) "--v=${toString cfg.verbosity}"} \
+                        ${lib.optionalString (cfg.verbosity != null) "--v=${toString cfg.verbosity}"} \
                         ${cfg.extraOpts}
           '';
           WorkingDirectory = top.dataDir;
@@ -394,7 +391,7 @@ in
         "overlay"
       ];
 
-      services.kubernetes.kubelet.hostname = mkDefault (lib.toLower config.networking.fqdnOrHostName);
+      services.kubernetes.kubelet.hostname = lib.mkDefault (lib.toLower config.networking.fqdnOrHostName);
 
       services.kubernetes.pki.certs = with top.lib; {
         kubelet = mkCert {
@@ -413,20 +410,20 @@ in
         };
       };
 
-      services.kubernetes.kubelet.kubeconfig.server = mkDefault top.apiserverAddress;
+      services.kubernetes.kubelet.kubeconfig.server = lib.mkDefault top.apiserverAddress;
     })
 
-    (mkIf (cfg.enable && cfg.manifests != { }) {
-      environment.etc = mapAttrs' (
+    (lib.mkIf (cfg.enable && cfg.manifests != { }) {
+      environment.etc = lib.mapAttrs' (
         name: manifest:
-        nameValuePair "${manifestPath}/${name}.json" {
+        lib.nameValuePair "${manifestPath}/${name}.json" {
           text = builtins.toJSON manifest;
           mode = "0755";
         }
       ) cfg.manifests;
     })
 
-    (mkIf (cfg.unschedulable && cfg.enable) {
+    (lib.mkIf (cfg.unschedulable && cfg.enable) {
       services.kubernetes.kubelet.taints.unschedulable = {
         value = "true";
         effect = "NoSchedule";
