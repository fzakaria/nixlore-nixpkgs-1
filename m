From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/firewall: fix reverse path check failures with IPsec"
Date: Fri, 06 Sep 2024 06:49:21 +0000
Message-ID: <339393.c2333365089@nixpkgs.nixlore.dev>
In-Reply-To: <339393@nixpkgs.nixlore.dev>
References: <339393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339393#issuecomment-2333365089
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm strongly against adding this back in as a default. It needs to go into the ipsec configuration.

Yet, the most appropriate place is the firewall module. Adding it elsewhere requires to maintain a lot of duplicated code sprinkled everywhere: there are at least 5 NixOS modules for IPsec, each needs two rules for iptables and nftables and a switch to toggle them, it's just too much. Also that would not cover other software that doesn't have a module.

> It's a big impact for a router to lose its firewall rules, and they do not tend to be x86_64, so the nix default is such that the operator won't even notice the addition failed.

If the firewall fails to load you will see a failed service and the system will show up as degraded in `systemctl status`. It's hard to not notice.

> Not having IPsec is valid, as valid as building our kernels with DRM = no; to drop all the graphics drivers.

Yes, and I think they're both equally unsupported. If you build a custom kernel it's on you to not break enough NixOS modules for you setup to work.
Howver, I do agree that buil-in IPsec support should not be required for a working firewall.

> however on x86_64 common_config is very broken which indicates that other platforms are in a worse spot on that front and will silently ignore unknown options in common_config as ignoreConfigErrors = true;, so adding it to common_config still leaves a pretty big door for failure open.

I'm not sure I understand what `ignoreConfigErrors` has to do with this, but yeah, the kernel configuration in Nixpkgs is a complete mess. I have concluded that there's no fully reliable way to inspect the *final* configuration: the best I can do is something like this:
```
diff --git a/nixos/modules/services/networking/firewall-iptables.nix b/nixos/modules/services/networking/firewall-iptables.nix
index 91756f826fe8..28898e1cab2c 100644
--- a/nixos/modules/services/networking/firewall-iptables.nix
+++ b/nixos/modules/services/networking/firewall-iptables.nix
@@ -41,6 +41,7 @@ let
   inherit (config.boot.kernelPackages) kernel;
 
   kernelHasRPFilter = ((kernel.config.isEnabled or (x: false)) "IP_NF_MATCH_RPFILTER") || (kernel.features.netfilterRPFilter or false);
+  kernelHasIPsec = ((kernel.config.isEnabled or (x: false)) "NETFILTER_XT_MATCH_POLICY") || (kernel.features.ipsec or false);
 
   helpers = import ./helpers.nix { inherit config lib; };
 
@@ -126,6 +127,11 @@ let
       # Allows this host to act as a DHCPv4 server
       iptables -t mangle -A nixos-fw-rpfilter -s 0.0.0.0 -d 255.255.255.255 -p udp --sport 68 --dport 67 -j RETURN
 
+      ${optionalString kernelHasIPsec ''
+        # Allows decrypted packets from an IPsec VPN
+        ip46tables -t mangle -A nixos-fw-rpfilter -m policy --dir in --pol ipsec -j RETURN
+      ''}
+
       ${optionalString cfg.logReversePathDrops ''
         ip46tables -t mangle -A nixos-fw-rpfilter -j LOG --log-level info --log-prefix "rpfilter drop: "
       ''}
diff --git a/nixos/modules/services/networking/firewall-nftables.nix b/nixos/modules/services/networking/firewall-nftables.nix
index a5ee7efc3c32..8f8f853b632e 100644
--- a/nixos/modules/services/networking/firewall-nftables.nix
+++ b/nixos/modules/services/networking/firewall-nftables.nix
@@ -15,6 +15,8 @@ let
     ++ map (x: "${toString x.from}-${toString x.to}") portRanges
   );
 
+  kernelHasIPsec = ((kernel.config.isEnabled or (x: false)) "NFT_XFRM") || (kernel.features.ipsec or false);
+
 in
 
 {
@@ -101,6 +103,9 @@ in
         ''}
 
         chain rpfilter-allow {
+          ${optionalString kernelHasIPsec ''
+            meta ipsec exists accept comment "decrypted packets from an IPsec VPN"
+          ''}
           ${cfg.extraReversePathFilterRules}
         }
 
diff --git a/nixos/modules/services/networking/libreswan.nix b/nixos/modules/services/networking/libreswan.nix
index a66ff3065224..c4752c11104c 100644
--- a/nixos/modules/services/networking/libreswan.nix
+++ b/nixos/modules/services/networking/libreswan.nix
@@ -117,6 +117,8 @@ in
   ###### implementation
 
   config = lib.mkIf cfg.enable {
+    # Enable IPsec kernel modules
+    boot.kernel.features.ipsec = true;
 
     # Install package, systemd units, etc.
     environment.systemPackages = [ pkgs.libreswan pkgs.iproute2 ];
diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index fda8245ba97d..46ce4f1e18a3 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -659,6 +659,10 @@ in
       }
     ];
 
+    # Enable IPsec kernel modules
+    boot.kernel = mkIf cfg.enableStrongSwan
+      { features.ipsec = true; };
+
     boot.kernelModules = [ "ctr" ];
 
     security.polkit.enable = true;
diff --git a/nixos/modules/services/networking/strongswan-swanctl/module.nix b/nixos/modules/services/networking/strongswan-swanctl/module.nix
index e6b5f6ffdeaf..920fc77bedc8 100644
--- a/nixos/modules/services/networking/strongswan-swanctl/module.nix
+++ b/nixos/modules/services/networking/strongswan-swanctl/module.nix
@@ -34,6 +34,8 @@ in  {
   };
 
   config = mkIf cfg.enable {
+    # Enable IPsec kernel modules
+    boot.kernel.features.ipsec = true;
 
     assertions = [
       { assertion = !config.services.strongswan.enable;
diff --git a/nixos/modules/services/networking/strongswan.nix b/nixos/modules/services/networking/strongswan.nix
index 0c04a9c85396..4445c3c5b763 100644
--- a/nixos/modules/services/networking/strongswan.nix
+++ b/nixos/modules/services/networking/strongswan.nix
@@ -144,6 +144,8 @@ in
   in
   mkIf enable
     {
+    # Enable IPsec kernel modules
+    boot.kernel.features.ipsec = true;
 
     # here we should use the default strongswan ipsec.secrets and
     # append to it (default one is empty so not a pb for now)
diff --git a/nixos/tests/libreswan-nat.nix b/nixos/tests/libreswan-nat.nix
index 973e304f9e3a..3f1301b8add9 100644
--- a/nixos/tests/libreswan-nat.nix
+++ b/nixos/tests/libreswan-nat.nix
@@ -88,9 +88,6 @@ in
       networking.firewall.allowedUDPPorts = [ 500 4500 ];
       networking.firewall.allowedTCPPorts = [ 993 ];
 
-      # see https://github.com/NixOS/nixpkgs/pull/310857
-      networking.firewall.checkReversePath = false;
-
       boot.kernel.sysctl = {
         # enable forwarding packets
         "net.ipv6.conf.all.forwarding" = 1;
diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index c0bc223b9a05..ed5de4f7ef93 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -324,10 +324,6 @@ let
       INET_RAW_DIAG     = lib.mkDefault module;
       INET_DIAG_DESTROY = lib.mkDefault yes;
 
-      # IPsec over TCP
-      INET_ESPINTCP  = whenAtLeast "5.8" yes;
-      INET6_ESPINTCP = whenAtLeast "5.8" yes;
-
       # enable multipath-tcp
       MPTCP           = whenAtLeast "5.6" yes;
       MPTCP_IPV6      = whenAtLeast "5.6" yes;
@@ -353,6 +349,25 @@ let
       MT798X_WMAC = whenAtLeast "6.6" yes;
     };
 
+    ipsec =  {
+      # Basic functionality
+      XFRM = yes;
+      XFRM_OFFLOAD = yes;
+      XFRM_ALGO = module;
+      XFRM_USER = module;
+      XFRM_USER_COMPAT = module;
+      XFRM_INTERFACE = module;
+      XFRM_AH = module;
+      XFRM_ESP = module;
+      XFRM_IPCOMP = module;
+      # For IPsec over TCP
+      INET_ESPINTCP  = whenAtLeast "5.8" yes;
+      INET6_ESPINTCP = whenAtLeast "5.8" yes;
+      # For IPsec firewall rules
+      NFT_XFRM = module;
+      NETFILTER_XT_MATCH_POLICY = module;
+    };
+
     wireless = {
       CFG80211_WEXT               = option yes; # Without it, ipw2200 drivers don't build
       IPW2100_MONITOR             = option yes; # support promiscuous mode
```
but it would still fail in some cases (eg. custom kernel without common-config and the module explicitly disabled, or the modules blacklisted at boot).
The only sure way is to try load the module at runtime and if it succeed run the command to insert the rule.
