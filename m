From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] nixos/services.kubernetes.flannel: remove `with lib;`
Date: Sun, 18 Aug 2024 13:15:57 +0000
Message-ID: <335603.patch.bff67892a738@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/bff67892a738630a3fd6aecb02f66b11fa2927a8
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/cluster/kubernetes/flannel.nix   | 21 ++++++++-----------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/cluster/kubernetes/flannel.nix b/nixos/modules/services/cluster/kubernetes/flannel.nix
index 93a460971055..f0269cd0bc21 100644
--- a/nixos/modules/services/cluster/kubernetes/flannel.nix
+++ b/nixos/modules/services/cluster/kubernetes/flannel.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   top = config.services.kubernetes;
   cfg = top.flannel;
@@ -12,28 +9,28 @@ in
 {
   ###### interface
   options.services.kubernetes.flannel = {
-    enable = mkEnableOption "flannel networking";
+    enable = lib.mkEnableOption "flannel networking";
 
-    openFirewallPorts = mkOption {
+    openFirewallPorts = lib.mkOption {
       description = ''
         Whether to open the Flannel UDP ports in the firewall on all interfaces.'';
-      type = types.bool;
+      type = lib.types.bool;
       default = true;
     };
   };
 
   ###### implementation
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     services.flannel = {
 
-      enable = mkDefault true;
-      network = mkDefault top.clusterCidr;
+      enable = lib.mkDefault true;
+      network = lib.mkDefault top.clusterCidr;
       inherit storageBackend;
       nodeName = config.services.kubernetes.kubelet.hostname;
     };
 
     services.kubernetes.kubelet = {
-      cni.config = mkDefault [{
+      cni.config = lib.mkDefault [{
         name = "mynet";
         type = "flannel";
         cniVersion = "0.3.1";
@@ -45,7 +42,7 @@ in
     };
 
     networking = {
-      firewall.allowedUDPPorts = mkIf cfg.openFirewallPorts [
+      firewall.allowedUDPPorts = lib.mkIf cfg.openFirewallPorts [
         8285  # flannel udp
         8472  # flannel vxlan
       ];
@@ -61,7 +58,7 @@ in
     };
 
     # give flannel some kubernetes rbac permissions if applicable
-    services.kubernetes.addonManager.bootstrapAddons = mkIf ((storageBackend == "kubernetes") && (elem "RBAC" top.apiserver.authorizationMode)) {
+    services.kubernetes.addonManager.bootstrapAddons = lib.mkIf ((storageBackend == "kubernetes") && (lib.elem "RBAC" top.apiserver.authorizationMode)) {
 
       flannel-cr = {
         apiVersion = "rbac.authorization.k8s.io/v1";
