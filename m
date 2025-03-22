From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/*: change sysctl options to nested attribute sets
Date: Sat, 22 Mar 2025 15:42:23 +0000
Message-ID: <392127.patch.7716d1fecee4@nixpkgs.nixlore.dev>
In-Reply-To: <392127@nixpkgs.nixlore.dev>
References: <392127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392127/commits/7716d1fecee4189b9aa39a130653fd7ee19cc124
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration/config-file.section.md      |  2 +-
 .../configuration/ipv6-config.section.md      |  2 +-
 .../configuration/linux-kernel.chapter.md     |  2 +-
 nixos/modules/profiles/hardened.nix           | 32 ++++----
 .../modules/profiles/installation-device.nix  |  2 +-
 nixos/modules/security/misc.nix               |  6 +-
 .../services/cluster/kubernetes/kubelet.nix   |  6 +-
 .../modules/services/databases/aerospike.nix  |  4 +-
 nixos/modules/services/databases/redis.nix    |  2 +-
 .../services/network-filesystems/kubo.nix     |  4 +-
 nixos/modules/services/networking/babeld.nix  | 24 ++++--
 .../modules/services/networking/easytier.nix  |  4 +-
 .../networking/firewall-firewalld.nix         |  2 +-
 nixos/modules/services/networking/hans.nix    |  2 +-
 .../services/networking/jitsi-videobridge.nix |  4 +-
 nixos/modules/services/networking/nat.nix     | 12 +--
 nixos/modules/services/networking/netbird.nix |  4 +-
 nixos/modules/services/networking/sslh.nix    |  4 +-
 .../modules/services/networking/tailscale.nix |  4 +-
 .../services/networking/wg-access-server.nix  |  4 +-
 .../modules/services/networking/yggdrasil.md  |  4 +-
 .../modules/services/torrent/transmission.nix | 14 ++--
 .../services/web-servers/caddy/default.nix    |  4 +-
 nixos/modules/system/boot/kernel.nix          |  2 +-
 nixos/modules/system/boot/shutdown.nix        |  2 +-
 nixos/modules/system/boot/systemd.nix         |  2 +-
 .../modules/system/boot/systemd/coredump.nix  |  2 +-
 nixos/modules/tasks/network-interfaces.nix    | 73 +++++++++++++------
 .../modules/testing/test-instrumentation.nix  |  4 +-
 nixos/modules/virtualisation/docker.nix       |  4 +-
 nixos/modules/virtualisation/incus.nix        | 20 ++---
 nixos/tests/clatd.nix                         |  4 +-
 nixos/tests/connman.nix                       |  2 +-
 nixos/tests/corerad.nix                       |  4 +-
 nixos/tests/firezone/firezone.nix             |  8 +-
 nixos/tests/frr.nix                           |  4 +-
 nixos/tests/incus/incus-tests-module.nix      |  2 +-
 nixos/tests/iodine.nix                        |  4 +-
 nixos/tests/jool.nix                          |  8 +-
 nixos/tests/libreswan-nat.nix                 |  6 +-
 nixos/tests/libreswan.nix                     |  2 +-
 nixos/tests/misc.nix                          |  2 +-
 nixos/tests/ndppd.nix                         |  4 +-
 .../networking/networkd-and-scripted.nix      |  2 +-
 nixos/tests/networking/router-eap.nix         |  2 +-
 nixos/tests/networking/router.nix             |  2 +-
 nixos/tests/shadowsocks/common.nix            |  2 +-
 nixos/tests/sing-box.nix                      |  2 +-
 nixos/tests/swapspace.nix                     |  2 +-
 ...ystemd-networkd-ipv6-prefix-delegation.nix |  2 +-
 nixos/tests/tayga.nix                         |  8 +-
 nixos/tests/wireguard/make-peer.nix           |  6 +-
 nixos/tests/yggdrasil.nix                     |  2 +-
 53 files changed, 186 insertions(+), 151 deletions(-)

diff --git a/nixos/doc/manual/configuration/config-file.section.md b/nixos/doc/manual/configuration/config-file.section.md
index f09e7c0f03f1..4fcb9105e1d4 100644
--- a/nixos/doc/manual/configuration/config-file.section.md
+++ b/nixos/doc/manual/configuration/config-file.section.md
@@ -127,7 +127,7 @@ Integers
 
     ```nix
     {
-      boot.kernel.sysctl."net.ipv4.tcp_keepalive_time" = 60;
+      boot.kernel.sysctl.net.ipv4.tcp_keepalive_time = 60;
     }
     ```
 
diff --git a/nixos/doc/manual/configuration/ipv6-config.section.md b/nixos/doc/manual/configuration/ipv6-config.section.md
index d224f1356341..5300f655e8c9 100644
--- a/nixos/doc/manual/configuration/ipv6-config.section.md
+++ b/nixos/doc/manual/configuration/ipv6-config.section.md
@@ -16,7 +16,7 @@ You can disable IPv6 on a single interface using a normal sysctl (in
 this example, we use interface `eth0`):
 
 ```nix
-{ boot.kernel.sysctl."net.ipv6.conf.eth0.disable_ipv6" = true; }
+{ boot.kernel.sysctl.net.ipv6.conf.eth0.disable_ipv6 = true; }
 ```
 
 As with IPv4 networking interfaces are automatically configured via
diff --git a/nixos/doc/manual/configuration/linux-kernel.chapter.md b/nixos/doc/manual/configuration/linux-kernel.chapter.md
index 2046fd38d291..adc7c8c3bdf1 100644
--- a/nixos/doc/manual/configuration/linux-kernel.chapter.md
+++ b/nixos/doc/manual/configuration/linux-kernel.chapter.md
@@ -92,7 +92,7 @@ Kernel runtime parameters can be set through
 [](#opt-boot.kernel.sysctl), e.g.
 
 ```nix
-{ boot.kernel.sysctl."net.ipv4.tcp_keepalive_time" = 120; }
+{ boot.kernel.sysctl.net.ipv4.tcp_keepalive_time = 120; }
 ```
 
 sets the kernel's TCP keepalive time to 120 seconds. To see the
diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
index 8a7e98781717..c357d92cd075 100644
--- a/nixos/modules/profiles/hardened.nix
+++ b/nixos/modules/profiles/hardened.nix
@@ -101,36 +101,36 @@ in
     ];
 
     # Hide kptrs even for processes with CAP_SYSLOG
-    boot.kernel.sysctl."kernel.kptr_restrict" = mkOverride 500 2;
+    boot.kernel.sysctl.kernel.kptr_restrict = mkOverride 500 2;
 
     # Disable bpf() JIT (to eliminate spray attacks)
-    boot.kernel.sysctl."net.core.bpf_jit_enable" = mkDefault false;
+    boot.kernel.sysctl.net.core.bpf_jit_enable = mkDefault false;
 
     # Disable ftrace debugging
-    boot.kernel.sysctl."kernel.ftrace_enabled" = mkDefault false;
+    boot.kernel.sysctl.kernel.ftrace_enabled = mkDefault false;
 
     # Enable strict reverse path filtering (that is, do not attempt to route
     # packets that "obviously" do not belong to the iface's network; dropped
     # packets are logged as martians).
-    boot.kernel.sysctl."net.ipv4.conf.all.log_martians" = mkDefault true;
-    boot.kernel.sysctl."net.ipv4.conf.all.rp_filter" = mkDefault "1";
-    boot.kernel.sysctl."net.ipv4.conf.default.log_martians" = mkDefault true;
-    boot.kernel.sysctl."net.ipv4.conf.default.rp_filter" = mkDefault "1";
+    boot.kernel.sysctl.net.ipv4.conf.all.log_martians = mkDefault true;
+    boot.kernel.sysctl.net.ipv4.conf.all.rp_filter = mkDefault 1;
+    boot.kernel.sysctl.net.ipv4.conf.default.log_martians = mkDefault true;
+    boot.kernel.sysctl.net.ipv4.conf.default.rp_filter = mkDefault 1;
 
     # Ignore broadcast ICMP (mitigate SMURF)
-    boot.kernel.sysctl."net.ipv4.icmp_echo_ignore_broadcasts" = mkDefault true;
+    boot.kernel.sysctl.net.ipv4.icmp_echo_ignore_broadcasts = mkDefault true;
 
     # Ignore incoming ICMP redirects (note: default is needed to ensure that the
     # setting is applied to interfaces added after the sysctls are set)
-    boot.kernel.sysctl."net.ipv4.conf.all.accept_redirects" = mkDefault false;
-    boot.kernel.sysctl."net.ipv4.conf.all.secure_redirects" = mkDefault false;
-    boot.kernel.sysctl."net.ipv4.conf.default.accept_redirects" = mkDefault false;
-    boot.kernel.sysctl."net.ipv4.conf.default.secure_redirects" = mkDefault false;
-    boot.kernel.sysctl."net.ipv6.conf.all.accept_redirects" = mkDefault false;
-    boot.kernel.sysctl."net.ipv6.conf.default.accept_redirects" = mkDefault false;
+    boot.kernel.sysctl.net.ipv4.conf.all.accept_redirects = mkDefault false;
+    boot.kernel.sysctl.net.ipv4.conf.all.secure_redirects = mkDefault false;
+    boot.kernel.sysctl.net.ipv4.conf.default.accept_redirects = mkDefault false;
+    boot.kernel.sysctl.net.ipv4.conf.default.secure_redirects = mkDefault false;
+    boot.kernel.sysctl.net.ipv6.conf.all.accept_redirects = mkDefault false;
+    boot.kernel.sysctl.net.ipv6.conf.default.accept_redirects = mkDefault false;
 
     # Ignore outgoing ICMP redirects (this is ipv4 only)
-    boot.kernel.sysctl."net.ipv4.conf.all.send_redirects" = mkDefault false;
-    boot.kernel.sysctl."net.ipv4.conf.default.send_redirects" = mkDefault false;
+    boot.kernel.sysctl.net.ipv4.conf.all.send_redirects = mkDefault false;
+    boot.kernel.sysctl.net.ipv4.conf.default.send_redirects = mkDefault false;
   };
 }
diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
index 3865613da23c..89adabd26fe2 100644
--- a/nixos/modules/profiles/installation-device.nix
+++ b/nixos/modules/profiles/installation-device.nix
@@ -99,7 +99,7 @@ with lib;
     # fairly often, preventing processes such as nix-worker or
     # download-using-manifests.pl from forking even if there is
     # plenty of free memory.
-    boot.kernel.sysctl."vm.overcommit_memory" = "1";
+    boot.kernel.sysctl.vm.overcommit_memory = 1;
 
     # To speed up installation a little bit, include the complete
     # stdenvNoCC in the Nix store on the CD.
diff --git a/nixos/modules/security/misc.nix b/nixos/modules/security/misc.nix
index 72fa61c54845..28dbf97fa34e 100644
--- a/nixos/modules/security/misc.nix
+++ b/nixos/modules/security/misc.nix
@@ -111,7 +111,7 @@
       # Setting the number of allowed user namespaces to 0 effectively disables
       # the feature at runtime.  Note that root may raise the limit again
       # at any time.
-      boot.kernel.sysctl."user.max_user_namespaces" = 0;
+      boot.kernel.sysctl.user.max_user_namespaces = 0;
 
       assertions = [
         {
@@ -122,14 +122,14 @@
     })
 
     (lib.mkIf config.security.unprivilegedUsernsClone {
-      boot.kernel.sysctl."kernel.unprivileged_userns_clone" = lib.mkDefault true;
+      boot.kernel.sysctl.kernel.unprivileged_userns_clone = lib.mkDefault true;
     })
 
     (lib.mkIf config.security.protectKernelImage {
       # Disable hibernation (allows replacing the running kernel)
       boot.kernelParams = [ "nohibernate" ];
       # Prevent replacing the running kernel image w/o reboot
-      boot.kernel.sysctl."kernel.kexec_load_disabled" = lib.mkDefault true;
+      boot.kernel.sysctl.kernel.kexec_load_disabled = lib.mkDefault true;
     })
 
     (lib.mkIf (!config.security.allowSimultaneousMultithreading) {
diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
index 9290ba8e7237..33ddfa7ce4d7 100644
--- a/nixos/modules/services/cluster/kubernetes/kubelet.nix
+++ b/nixos/modules/services/cluster/kubernetes/kubelet.nix
@@ -316,9 +316,9 @@ in
       services.kubernetes.kubelet.seedDockerImages = [ infraContainer ];
 
       boot.kernel.sysctl = {
-        "net.bridge.bridge-nf-call-iptables" = 1;
-        "net.ipv4.ip_forward" = 1;
-        "net.bridge.bridge-nf-call-ip6tables" = 1;
+        net.bridge.bridge-nf-call-iptables = 1;
+        net.ipv4.ip_forward = true;
+        net.bridge.bridge-nf-call-ip6tables = 1;
       };
 
       systemd.services.kubelet = {
diff --git a/nixos/modules/services/databases/aerospike.nix b/nixos/modules/services/databases/aerospike.nix
index 3e9bb5381148..8c5807b35a30 100644
--- a/nixos/modules/services/databases/aerospike.nix
+++ b/nixos/modules/services/databases/aerospike.nix
@@ -110,8 +110,8 @@ in
     users.groups.aerospike.gid = config.ids.gids.aerospike;
 
     boot.kernel.sysctl = {
-      "net.core.rmem_max" = lib.mkDefault 15728640;
-      "net.core.wmem_max" = lib.mkDefault 5242880;
+      net.core.rmem_max = lib.mkDefault 15728640;
+      net.core.wmem_max = lib.mkDefault 5242880;
     };
 
     systemd.services.aerospike = rec {
diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
index 157a6c6b84e3..67aaab51f25a 100644
--- a/nixos/modules/services/databases/redis.nix
+++ b/nixos/modules/services/databases/redis.nix
@@ -463,7 +463,7 @@ in
     );
 
     boot.kernel.sysctl = lib.mkIf cfg.vmOverCommit {
-      "vm.overcommit_memory" = "1";
+      vm.overcommit_memory = "1";
     };
 
     networking.firewall.allowedTCPPorts = lib.concatMap (
diff --git a/nixos/modules/services/network-filesystems/kubo.nix b/nixos/modules/services/network-filesystems/kubo.nix
index a94d3a366b83..5b646c2cd5d8 100644
--- a/nixos/modules/services/network-filesystems/kubo.nix
+++ b/nixos/modules/services/network-filesystems/kubo.nix
@@ -336,8 +336,8 @@ in
     environment.variables.IPFS_PATH = fakeKuboRepo;
 
     # https://github.com/quic-go/quic-go/wiki/UDP-Buffer-Sizes
-    boot.kernel.sysctl."net.core.rmem_max" = lib.mkDefault 7500000;
-    boot.kernel.sysctl."net.core.wmem_max" = lib.mkDefault 7500000;
+    boot.kernel.sysctl.net.core.rmem_max = lib.mkDefault 7500000;
+    boot.kernel.sysctl.net.core.wmem_max = lib.mkDefault 7500000;
 
     programs.fuse = lib.mkIf (cfg.autoMount && cfg.settings.Mounts.FuseAllowOther) {
       userAllowOther = true;
diff --git a/nixos/modules/services/networking/babeld.nix b/nixos/modules/services/networking/babeld.nix
index 97c0a16f7e14..c5c0855137df 100644
--- a/nixos/modules/services/networking/babeld.nix
+++ b/nixos/modules/services/networking/babeld.nix
@@ -95,14 +95,22 @@ in
   config = lib.mkIf config.services.babeld.enable {
 
     boot.kernel.sysctl = {
-      "net.ipv6.conf.all.forwarding" = 1;
-      "net.ipv6.conf.all.accept_redirects" = 0;
-      "net.ipv4.conf.all.forwarding" = 1;
-      "net.ipv4.conf.all.rp_filter" = 0;
-    }
-    // lib.mapAttrs' (
-      ifname: _: lib.nameValuePair "net.ipv4.conf.${ifname}.rp_filter" (lib.mkDefault 0)
-    ) config.services.babeld.interfaces;
+      net.ipv6.conf = {
+        all.forwarding = true;
+        all.accept_redirects = false;
+      };
+
+      net.ipv4.conf = {
+        all.forwarding = true;
+        all.rp_filter = false;
+      }
+      // lib.mapAttrs' (
+        ifname: _:
+        lib.nameValuePair ifname {
+          rp_filter = lib.mkDefault false;
+        }
+      ) config.services.babeld.interfaces;
+    };
 
     systemd.services.babeld = {
       description = "Babel routing daemon";
diff --git a/nixos/modules/services/networking/easytier.nix b/nixos/modules/services/networking/easytier.nix
index 127c72063fac..71250b9d074d 100644
--- a/nixos/modules/services/networking/easytier.nix
+++ b/nixos/modules/services/networking/easytier.nix
@@ -281,8 +281,8 @@ in
     ) activeInsts;
 
     boot.kernel.sysctl = mkIf cfg.allowSystemForward {
-      "net.ipv4.conf.all.forwarding" = mkOverride 97 true;
-      "net.ipv6.conf.all.forwarding" = mkOverride 97 true;
+      net.ipv4.conf.all.forwarding = mkOverride 97 true;
+      net.ipv6.conf.all.forwarding = mkOverride 97 true;
     };
   };
 
diff --git a/nixos/modules/services/networking/firewall-firewalld.nix b/nixos/modules/services/networking/firewall-firewalld.nix
index 2db34eb1cad1..ce1e3ae87448 100644
--- a/nixos/modules/services/networking/firewall-firewalld.nix
+++ b/nixos/modules/services/networking/firewall-firewalld.nix
@@ -15,7 +15,7 @@ in
       }
     ];
 
-    boot.kernel.sysctl."net.ipv4.conf.all.rp_filter" =
+    boot.kernel.sysctl.net.ipv4.conf.all.rp_filter =
       if cfg.checkReversePath == false then
         0
       else if cfg.checkReversePath == "loose" then
diff --git a/nixos/modules/services/networking/hans.nix b/nixos/modules/services/networking/hans.nix
index a0445790ee38..116cf61b09cb 100644
--- a/nixos/modules/services/networking/hans.nix
+++ b/nixos/modules/services/networking/hans.nix
@@ -105,7 +105,7 @@ in
 
   config = lib.mkIf (cfg.server.enable || cfg.clients != { }) {
     boot.kernel.sysctl = lib.optionalAttrs cfg.server.respondToSystemPings {
-      "net.ipv4.icmp_echo_ignore_all" = 1;
+      net.ipv4.icmp_echo_ignore_all = 1;
     };
 
     boot.kernelModules = [ "tun" ];
diff --git a/nixos/modules/services/networking/jitsi-videobridge.nix b/nixos/modules/services/networking/jitsi-videobridge.nix
index a55760d5cae2..e01b1aa672f9 100644
--- a/nixos/modules/services/networking/jitsi-videobridge.nix
+++ b/nixos/modules/services/networking/jitsi-videobridge.nix
@@ -313,8 +313,8 @@ in
 
     # (from videobridge2 .deb)
     # this sets the max, so that we can bump the JVB UDP single port buffer size.
-    boot.kernel.sysctl."net.core.rmem_max" = lib.mkDefault 10485760;
-    boot.kernel.sysctl."net.core.netdev_max_backlog" = lib.mkDefault 100000;
+    boot.kernel.sysctl.net.core.rmem_max = lib.mkDefault 10485760;
+    boot.kernel.sysctl.net.core.netdev_max_backlog = lib.mkDefault 100000;
 
     networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [
       jvbConfig.videobridge.ice.tcp.port
diff --git a/nixos/modules/services/networking/nat.nix b/nixos/modules/services/networking/nat.nix
index 87457beb39a5..97c3fafa7eae 100644
--- a/nixos/modules/services/networking/nat.nix
+++ b/nixos/modules/services/networking/nat.nix
@@ -197,18 +197,18 @@ in
     boot = {
       kernelModules = [ "nf_nat_ftp" ];
       kernel.sysctl = {
-        "net.ipv4.conf.all.forwarding" = mkOverride 99 true;
-        "net.ipv4.conf.default.forwarding" = mkOverride 99 true;
+        net.ipv4.conf.all.forwarding = mkOverride 99 true;
+        net.ipv4.conf.default.forwarding = mkOverride 99 true;
       }
       // optionalAttrs cfg.enableIPv6 {
         # Do not prevent IPv6 autoconfiguration.
         # See <http://strugglers.net/~andy/blog/2011/09/04/linux-ipv6-router-advertisements-and-forwarding/>.
-        "net.ipv6.conf.all.accept_ra" = mkOverride 99 2;
-        "net.ipv6.conf.default.accept_ra" = mkOverride 99 2;
+        net.ipv6.conf.all.accept_ra = mkOverride 99 2;
+        net.ipv6.conf.default.accept_ra = mkOverride 99 2;
 
         # Forward IPv6 packets.
-        "net.ipv6.conf.all.forwarding" = mkOverride 99 true;
-        "net.ipv6.conf.default.forwarding" = mkOverride 99 true;
+        net.ipv6.conf.all.forwarding = mkOverride 99 true;
+        net.ipv6.conf.default.forwarding = mkOverride 99 true;
       };
     };
 
diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
index cf632fad3c67..796788c47df0 100644
--- a/nixos/modules/services/networking/netbird.nix
+++ b/nixos/modules/services/networking/netbird.nix
@@ -517,8 +517,8 @@ in
 
       # Required for the routing ("Exit node") feature(s) to work
       boot.kernel.sysctl = mkIf (cfg.useRoutingFeatures == "server" || cfg.useRoutingFeatures == "both") {
-        "net.ipv4.conf.all.forwarding" = mkOverride 97 true;
-        "net.ipv6.conf.all.forwarding" = mkOverride 97 true;
+        net.ipv4.conf.all.forwarding = mkOverride 97 true;
+        net.ipv6.conf.all.forwarding = mkOverride 97 true;
       };
 
       networking.firewall = {
diff --git a/nixos/modules/services/networking/sslh.nix b/nixos/modules/services/networking/sslh.nix
index 2aa49a742ecb..cab2788e5d7b 100644
--- a/nixos/modules/services/networking/sslh.nix
+++ b/nixos/modules/services/networking/sslh.nix
@@ -224,8 +224,8 @@ in
     # the only difference is using iptables mark 0x2 instead of 0x1 to avoid conflicts with nixos/nat module
     (mkIf (cfg.enable && cfg.settings.transparent) {
       # Set route_localnet = 1 on all interfaces so that ssl can use "localhost" as destination
-      boot.kernel.sysctl."net.ipv4.conf.default.route_localnet" = 1;
-      boot.kernel.sysctl."net.ipv4.conf.all.route_localnet" = 1;
+      boot.kernel.sysctl.net.ipv4.conf.default.route_localnet = 1;
+      boot.kernel.sysctl.net.ipv4.conf.all.route_localnet = 1;
 
       systemd.services.sslh =
         let
diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
index 0d3e5ae78429..63e6bbaede22 100644
--- a/nixos/modules/services/networking/tailscale.nix
+++ b/nixos/modules/services/networking/tailscale.nix
@@ -250,8 +250,8 @@ in
     };
 
     boot.kernel.sysctl = mkIf (cfg.useRoutingFeatures == "server" || cfg.useRoutingFeatures == "both") {
-      "net.ipv4.conf.all.forwarding" = mkOverride 97 true;
-      "net.ipv6.conf.all.forwarding" = mkOverride 97 true;
+      net.ipv4.conf.all.forwarding = mkOverride 97 true;
+      net.ipv6.conf.all.forwarding = mkOverride 97 true;
     };
 
     networking.firewall.allowedUDPPorts = mkIf cfg.openFirewall [ cfg.port ];
diff --git a/nixos/modules/services/networking/wg-access-server.nix b/nixos/modules/services/networking/wg-access-server.nix
index c5fb98d527e6..5808c55cc32d 100644
--- a/nixos/modules/services/networking/wg-access-server.nix
+++ b/nixos/modules/services/networking/wg-access-server.nix
@@ -100,8 +100,8 @@ in
         ];
 
     boot.kernel.sysctl = {
-      "net.ipv4.conf.all.forwarding" = "1";
-      "net.ipv6.conf.all.forwarding" = "1";
+      net.ipv4.conf.all.forwarding = true;
+      net.ipv6.conf.all.forwarding = true;
     };
 
     systemd.services.wg-access-server = {
diff --git a/nixos/modules/services/networking/yggdrasil.md b/nixos/modules/services/networking/yggdrasil.md
index 1b6f1868a434..d068b22600e5 100644
--- a/nixos/modules/services/networking/yggdrasil.md
+++ b/nixos/modules/services/networking/yggdrasil.md
@@ -63,7 +63,7 @@ in
     };
   };
 
-  boot.kernel.sysctl."net.ipv6.conf.all.forwarding" = 1;
+  boot.kernel.sysctl.net.ipv6.conf.all.forwarding = true;
   # Forward traffic under the prefix.
 
   networking.interfaces.${eth0}.ipv6.addresses = [
@@ -102,7 +102,7 @@ let
   # Again, taken from the output of "yggdrasilctl getself".
 in
 {
-  boot.kernel.sysctl."net.ipv6.conf.all.forwarding" = 1;
+  boot.kernel.sysctl.net.ipv6.conf.all.forwarding = true;
   # Enable IPv6 forwarding.
 
   networking = {
diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
index 95d0f9e8a486..80286c8571a5 100644
--- a/nixos/modules/services/torrent/transmission.nix
+++ b/nixos/modules/services/torrent/transmission.nix
@@ -566,28 +566,28 @@ in
       # https://trac.transmissionbt.com/browser/trunk/libtransmission/tr-udp.c?rev=11956.
       # at least up to the values hardcoded here:
       (mkIf cfg.settings.utp-enabled {
-        "net.core.rmem_max" = mkDefault 4194304; # 4MB
-        "net.core.wmem_max" = mkDefault 1048576; # 1MB
+        net.core.rmem_max = mkDefault 4194304; # 4MB
+        net.core.wmem_max = mkDefault 1048576; # 1MB
       })
       (mkIf cfg.performanceNetParameters {
         # Increase the number of available source (local) TCP and UDP ports to 49151.
         # Usual default is 32768 60999, ie. 28231 ports.
         # Find out your current usage with: ss -s
-        "net.ipv4.ip_local_port_range" = mkDefault "16384 65535";
+        net.ipv4.ip_local_port_range = mkDefault "16384 65535";
         # Timeout faster generic TCP states.
         # Usual default is 600.
         # Find out your current usage with: watch -n 1 netstat -nptuo
-        "net.netfilter.nf_conntrack_generic_timeout" = mkDefault 60;
+        net.netfilter.nf_conntrack_generic_timeout = mkDefault 60;
         # Timeout faster established but inactive connections.
         # Usual default is 432000.
-        "net.netfilter.nf_conntrack_tcp_timeout_established" = mkDefault 600;
+        net.netfilter.nf_conntrack_tcp_timeout_established = mkDefault 600;
         # Clear immediately TCP states after timeout.
         # Usual default is 120.
-        "net.netfilter.nf_conntrack_tcp_timeout_time_wait" = mkDefault 1;
+        net.netfilter.nf_conntrack_tcp_timeout_time_wait = mkDefault 1;
         # Increase the number of trackable connections.
         # Usual default is 262144.
         # Find out your current usage with: conntrack -C
-        "net.netfilter.nf_conntrack_max" = mkDefault 1048576;
+        net.netfilter.nf_conntrack_max = mkDefault 1048576;
       })
     ];
 
diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
index 8d60ab71771e..9ab4eb578f3e 100644
--- a/nixos/modules/services/web-servers/caddy/default.nix
+++ b/nixos/modules/services/web-servers/caddy/default.nix
@@ -448,8 +448,8 @@ in
     '';
 
     # https://github.com/quic-go/quic-go/wiki/UDP-Buffer-Sizes
-    boot.kernel.sysctl."net.core.rmem_max" = mkDefault 2500000;
-    boot.kernel.sysctl."net.core.wmem_max" = mkDefault 2500000;
+    boot.kernel.sysctl.net.core.rmem_max = mkDefault 2500000;
+    boot.kernel.sysctl.net.core.wmem_max = mkDefault 2500000;
 
     systemd.packages = [ cfg.package ];
     systemd.services.caddy = {
diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index b5c7acb5a877..201c677b9b23 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -431,7 +431,7 @@ in
         "nomodeset"
       ];
 
-      boot.kernel.sysctl."kernel.printk" = mkDefault config.boot.consoleLogLevel;
+      boot.kernel.sysctl.kernel.printk = mkDefault config.boot.consoleLogLevel;
 
       boot.kernelModules = [
         "loop"
diff --git a/nixos/modules/system/boot/shutdown.nix b/nixos/modules/system/boot/shutdown.nix
index 3d5ee0d06e54..73e62def1242 100644
--- a/nixos/modules/system/boot/shutdown.nix
+++ b/nixos/modules/system/boot/shutdown.nix
@@ -28,6 +28,6 @@
     };
   };
 
-  boot.kernel.sysctl."kernel.poweroff_cmd" = "${config.systemd.package}/sbin/poweroff";
+  boot.kernel.sysctl.kernel.poweroff_cmd = "${config.systemd.package}/sbin/poweroff";
 
 }
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 8bfd2a784f47..7b408cd1b386 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -834,7 +834,7 @@ in
 
     # Increase numeric PID range (set directly instead of copying a one-line file from systemd)
     # https://github.com/systemd/systemd/pull/12226
-    boot.kernel.sysctl."kernel.pid_max" = mkIf pkgs.stdenv.hostPlatform.is64bit (lib.mkDefault 4194304);
+    boot.kernel.sysctl.kernel.pid_max = mkIf pkgs.stdenv.hostPlatform.is64bit (lib.mkDefault 4194304);
 
     services.logrotate.settings = {
       "/var/log/btmp" = mapAttrs (_: mkDefault) {
diff --git a/nixos/modules/system/boot/systemd/coredump.nix b/nixos/modules/system/boot/systemd/coredump.nix
index 747258c006ca..54017ed194a2 100644
--- a/nixos/modules/system/boot/systemd/coredump.nix
+++ b/nixos/modules/system/boot/systemd/coredump.nix
@@ -79,7 +79,7 @@ in
     })
 
     (mkIf (!cfg.enable) {
-      boot.kernel.sysctl."kernel.core_pattern" = mkDefault "core";
+      boot.kernel.sysctl.kernel.core_pattern = mkDefault "core";
     })
 
   ];
diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index a5a0a2e93ee6..f2db58a8646e 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -576,7 +576,7 @@ in
         Additionally it is recommended to only use lower-case characters.
         If (e.g. for legacy reasons) a FQDN is required as the Linux kernel
         network node hostname (uname --nodename) the option
-        boot.kernel.sysctl."kernel.hostname" can be used as a workaround (but
+        boot.kernel.sysctl.kernel.hostname can be used as a workaround (but
         the 64 character limit still applies).
 
         WARNING: Do not use underscores (_) or you may run into unexpected issues.
@@ -1735,29 +1735,56 @@ in
       optionalString hasBonds "options bonding max_bonds=0";
 
     boot.kernel.sysctl = {
-      "net.ipv4.conf.all.forwarding" = mkDefault (any (i: i.proxyARP) interfaces);
-      "net.ipv6.conf.all.disable_ipv6" = mkDefault (!cfg.enableIPv6);
-      "net.ipv6.conf.default.disable_ipv6" = mkDefault (!cfg.enableIPv6);
+      net.ipv4.conf = {
+        all.forwarding = mkDefault (any (i: i.proxyARP) interfaces);
+      }
+      // listToAttrs (
+        forEach interfaces (
+          i:
+          nameValuePair i.name {
+            proxy_arp = i.proxyARP;
+          }
+        )
+      );
+
       # allow all users to do ICMP echo requests (ping)
-      "net.ipv4.ping_group_range" = mkDefault "0 2147483647";
-      # networkmanager falls back to "/proc/sys/net/ipv6/conf/default/use_tempaddr"
-      "net.ipv6.conf.default.use_tempaddr" = tempaddrValues.${cfg.tempAddresses}.sysctl;
-    }
-    // listToAttrs (
-      forEach interfaces (
-        i: nameValuePair "net.ipv4.conf.${replaceStrings [ "." ] [ "/" ] i.name}.proxy_arp" i.proxyARP
-      )
-    )
-    // listToAttrs (
-      forEach interfaces (
-        i:
-        let
-          opt = i.tempAddress;
-          val = tempaddrValues.${opt}.sysctl;
-        in
-        nameValuePair "net.ipv6.conf.${replaceStrings [ "." ] [ "/" ] i.name}.use_tempaddr" val
-      )
-    );
+      net.ipv4.ping_group_range = mkDefault [
+        0
+        2147483647
+      ];
+
+      net.ipv6.conf = {
+        all.disable_ipv6 = mkDefault (!cfg.enableIPv6);
+        default.disable_ipv6 = mkDefault (!cfg.enableIPv6);
+
+        # networkmanager falls back to "/proc/sys/net/ipv6/conf/default/use_tempaddr"
+        default.use_tempaddr = tempaddrValues.${cfg.tempAddresses}.sysctl;
+      }
+      // listToAttrs (
+        forEach interfaces (
+          i:
+          let
+            opt = i.tempAddress;
+            val = tempaddrValues.${opt}.sysctl;
+          in
+          nameValuePair i.name {
+            use_tempaddr = val;
+          }
+        )
+      );
+    };
+
+    systemd.services.domainname = lib.mkIf (cfg.domain != null) {
+      wantedBy = [ "sysinit.target" ];
+      before = [
+        "sysinit.target"
+        "shutdown.target"
+      ];
+      conflicts = [ "shutdown.target" ];
+      unitConfig.DefaultDependencies = false;
+      serviceConfig.ExecStart = ''${pkgs.nettools}/bin/domainname "${cfg.domain}"'';
+      serviceConfig.Type = "oneshot";
+    };
 
     environment.etc.hostid = mkIf (cfg.hostId != null) { source = hostidFile; };
     boot.initrd.systemd.contents."/etc/hostid" = mkIf (cfg.hostId != null) { source = hostidFile; };
diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
index 0a16df3dafd6..4ff51b555dc4 100644
--- a/nixos/modules/testing/test-instrumentation.nix
+++ b/nixos/modules/testing/test-instrumentation.nix
@@ -191,11 +191,11 @@ in
     };
 
     boot.kernel.sysctl = {
-      "kernel.hung_task_timeout_secs" = 600;
+      kernel.hung_task_timeout_secs = 600;
       # Panic on out-of-memory conditions rather than letting the
       # OOM killer randomly get rid of processes, since this leads
       # to failures that are hard to diagnose.
-      "vm.panic_on_oom" = lib.mkDefault 2;
+      vm.panic_on_oom = lib.mkDefault 2;
     };
 
     boot.kernelParams = [
diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
index bba01002a749..4e9723789637 100644
--- a/nixos/modules/virtualisation/docker.nix
+++ b/nixos/modules/virtualisation/docker.nix
@@ -243,8 +243,8 @@ in
         "xt_nat"
       ];
       boot.kernel.sysctl = {
-        "net.ipv4.conf.all.forwarding" = mkOverride 98 true;
-        "net.ipv4.conf.default.forwarding" = mkOverride 98 true;
+        net.ipv4.conf.all.forwarding = mkOverride 98 true;
+        net.ipv4.conf.default.forwarding = mkOverride 98 true;
       };
       environment.systemPackages = [ cfg.package ];
       users.groups.docker.gid = config.ids.gids.docker;
diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
index 7101407fb5bc..2c74386266fc 100644
--- a/nixos/modules/virtualisation/incus.nix
+++ b/nixos/modules/virtualisation/incus.nix
@@ -310,16 +310,16 @@ in
 
     # https://github.com/lxc/incus/blob/f145309929f849b9951658ad2ba3b8f10cbe69d1/doc/reference/server_settings.md
     boot.kernel.sysctl = {
-      "fs.aio-max-nr" = lib.mkDefault 524288;
-      "fs.inotify.max_queued_events" = lib.mkDefault 1048576;
-      "fs.inotify.max_user_instances" = lib.mkOverride 1050 1048576; # override in case conflict nixos/modules/services/x11/xserver.nix
-      "fs.inotify.max_user_watches" = lib.mkOverride 1050 1048576; # override in case conflict nixos/modules/services/x11/xserver.nix
-      "kernel.dmesg_restrict" = lib.mkDefault 1;
-      "kernel.keys.maxbytes" = lib.mkDefault 2000000;
-      "kernel.keys.maxkeys" = lib.mkDefault 2000;
-      "net.core.bpf_jit_limit" = lib.mkDefault 1000000000;
-      "net.ipv4.neigh.default.gc_thresh3" = lib.mkDefault 8192;
-      "net.ipv6.neigh.default.gc_thresh3" = lib.mkDefault 8192;
+      fs.aio-max-nr = lib.mkDefault 524288;
+      fs.inotify.max_queued_events = lib.mkDefault 1048576;
+      fs.inotify.max_user_instances = lib.mkOverride 1050 1048576; # override in case conflict nixos/modules/services/x11/xserver.nix
+      fs.inotify.max_user_watches = lib.mkOverride 1050 1048576; # override in case conflict nixos/modules/services/x11/xserver.nix
+      kernel.dmesg_restrict = lib.mkDefault 1;
+      kernel.keys.maxbytes = lib.mkDefault 2000000;
+      kernel.keys.maxkeys = lib.mkDefault 2000;
+      net.core.bpf_jit_limit = lib.mkDefault 1000000000;
+      net.ipv4.neigh.default.gc_thresh3 = lib.mkDefault 8192;
+      net.ipv6.neigh.default.gc_thresh3 = lib.mkDefault 8192;
       # vm.max_map_count is set higher in nixos/modules/config/sysctl.nix
     };
 
diff --git a/nixos/tests/clatd.nix b/nixos/tests/clatd.nix
index 1294909cb9ed..18cb1992488a 100644
--- a/nixos/tests/clatd.nix
+++ b/nixos/tests/clatd.nix
@@ -83,8 +83,8 @@
     # be a second source NAT44 to map all clients behind one IPv4 address.
     router = {
       boot.kernel.sysctl = {
-        "net.ipv4.conf.all.forwarding" = 1;
-        "net.ipv6.conf.all.forwarding" = 1;
+        net.ipv4.conf.all.forwarding = true;
+        net.ipv6.conf.all.forwarding = true;
       };
 
       virtualisation.vlans = [
diff --git a/nixos/tests/connman.nix b/nixos/tests/connman.nix
index 1902e0638b96..bb526f766b55 100644
--- a/nixos/tests/connman.nix
+++ b/nixos/tests/connman.nix
@@ -13,7 +13,7 @@
 
       virtualisation.vlans = [ 1 ];
 
-      boot.kernel.sysctl."net.ipv6.conf.all.forwarding" = true;
+      boot.kernel.sysctl.net.ipv6.conf.all.forwarding = true;
 
       networking = {
         useDHCP = false;
diff --git a/nixos/tests/corerad.nix b/nixos/tests/corerad.nix
index ba9b47f79896..843712a7e1ea 100644
--- a/nixos/tests/corerad.nix
+++ b/nixos/tests/corerad.nix
@@ -4,7 +4,7 @@
     router = {
       # This machine simulates a router with IPv6 forwarding and a static IPv6 address.
       boot.kernel.sysctl = {
-        "net.ipv6.conf.all.forwarding" = true;
+        net.ipv6.conf.all.forwarding = true;
       };
       networking.interfaces.eth1 = {
         ipv6.addresses = [
@@ -45,7 +45,7 @@
         # Use IPv6 SLAAC from router advertisements, and install rdisc6 so we can
         # trigger one immediately.
         boot.kernel.sysctl = {
-          "net.ipv6.conf.all.autoconf" = true;
+          net.ipv6.conf.all.autoconf = true;
         };
         environment.systemPackages = with pkgs; [
           ndisc6
diff --git a/nixos/tests/firezone/firezone.nix b/nixos/tests/firezone/firezone.nix
index 37612395e468..1761781ff6ad 100644
--- a/nixos/tests/firezone/firezone.nix
+++ b/nixos/tests/firezone/firezone.nix
@@ -283,10 +283,10 @@ in
           '';
         };
 
-        boot.kernel.sysctl."net.ipv4.ip_forward" = "1";
-        # boot.kernel.sysctl."net.ipv4.conf.all.src_valid_mark" = "1";
-        boot.kernel.sysctl."net.ipv6.conf.default.forwarding" = "1";
-        boot.kernel.sysctl."net.ipv6.conf.all.forwarding" = "1";
+        boot.kernel.sysctl.net.ipv4.ip_forward = true;
+        # boot.kernel.sysctl.net.ipv4.conf.all.src_valid_mark = true;
+        boot.kernel.sysctl.net.ipv6.conf.default.forwarding = true;
+        boot.kernel.sysctl.net.ipv6.conf.all.forwarding = true;
 
         security.pki.certificateFiles = [ certs.ca.cert ];
         networking.extraHosts = ''
diff --git a/nixos/tests/frr.nix b/nixos/tests/frr.nix
index 615cd3caf89f..fecd2380d156 100644
--- a/nixos/tests/frr.nix
+++ b/nixos/tests/frr.nix
@@ -56,7 +56,7 @@ in
           1
           2
         ];
-        boot.kernel.sysctl."net.ipv4.ip_forward" = "1";
+        boot.kernel.sysctl.net.ipv4.ip_forward = true;
         networking.firewall.extraCommands = "iptables -A nixos-fw -i eth2 -p ospfigp -j ACCEPT";
         services.frr = {
           ospfd.enable = true;
@@ -75,7 +75,7 @@ in
           3
           2
         ];
-        boot.kernel.sysctl."net.ipv4.ip_forward" = "1";
+        boot.kernel.sysctl.net.ipv4.ip_forward = true;
         networking.firewall.extraCommands = "iptables -A nixos-fw -i eth2 -p ospfigp -j ACCEPT";
         services.frr = {
           ospfd.enable = true;
diff --git a/nixos/tests/incus/incus-tests-module.nix b/nixos/tests/incus/incus-tests-module.nix
index 085dbfbc8750..edc4df6b6744 100644
--- a/nixos/tests/incus/incus-tests-module.nix
+++ b/nixos/tests/incus/incus-tests-module.nix
@@ -111,7 +111,7 @@ in
                   # Arbitrary sysctl setting changed from nixos default
                   # used for verifying `distrobuilder.generator` properly allows
                   # for containers to modify sysctl
-                  boot.kernel.sysctl."net.ipv4.ip_forward" = "1";
+                  boot.kernel.sysctl.net.ipv4.ip_forward = true;
                 };
 
                 testScript = # python
diff --git a/nixos/tests/iodine.nix b/nixos/tests/iodine.nix
index 04ed8dcfaa53..df76dc8b48ff 100644
--- a/nixos/tests/iodine.nix
+++ b/nixos/tests/iodine.nix
@@ -15,8 +15,8 @@ in
           trustedInterfaces = [ "dns0" ];
         };
         boot.kernel.sysctl = {
-          "net.ipv4.ip_forward" = 1;
-          "net.ipv6.ip_forward" = 1;
+          net.ipv4.ip_forward = true;
+          net.ipv6.ip_forward = true;
         };
 
         services.iodine.server = {
diff --git a/nixos/tests/jool.nix b/nixos/tests/jool.nix
index 76076cba6a63..f2ad1f4af5b2 100644
--- a/nixos/tests/jool.nix
+++ b/nixos/tests/jool.nix
@@ -51,8 +51,8 @@ in
 
       # Enable packet routing
       boot.kernel.sysctl = {
-        "net.ipv6.conf.all.forwarding" = 1;
-        "net.ipv4.conf.all.forwarding" = 1;
+        net.ipv6.conf.all.forwarding = true;
+        net.ipv4.conf.all.forwarding = true;
       };
 
       networking.useDHCP = false;
@@ -171,8 +171,8 @@ in
 
       # Enable packet routing
       boot.kernel.sysctl = {
-        "net.ipv6.conf.all.forwarding" = 1;
-        "net.ipv4.conf.all.forwarding" = 1;
+        net.ipv6.conf.all.forwarding = true;
+        net.ipv4.conf.all.forwarding = true;
       };
 
       networking.useDHCP = false;
diff --git a/nixos/tests/libreswan-nat.nix b/nixos/tests/libreswan-nat.nix
index a8729f3dab2c..9b033fcca262 100644
--- a/nixos/tests/libreswan-nat.nix
+++ b/nixos/tests/libreswan-nat.nix
@@ -112,10 +112,10 @@ in
 
       boot.kernel.sysctl = {
         # enable forwarding packets
-        "net.ipv6.conf.all.forwarding" = 1;
-        "net.ipv4.conf.all.forwarding" = 1;
+        net.ipv6.conf.all.forwarding = true;
+        net.ipv4.conf.all.forwarding = true;
         # enable NDP proxy for VPN clients
-        "net.ipv6.conf.all.proxy_ndp" = 1;
+        net.ipv6.conf.all.proxy_ndp = true;
       };
 
       services.libreswan.configSetup = "listen-tcp=yes";
diff --git a/nixos/tests/libreswan.nix b/nixos/tests/libreswan.nix
index 9e850b554baf..2a76d119ee99 100644
--- a/nixos/tests/libreswan.nix
+++ b/nixos/tests/libreswan.nix
@@ -109,7 +109,7 @@ in
         }
       ];
       environment.systemPackages = [ pkgs.tcpdump ];
-      boot.kernel.sysctl."net.ipv6.conf.all.forwarding" = true;
+      boot.kernel.sysctl.net.ipv6.conf.all.forwarding = true;
     };
 
   testScript = ''
diff --git a/nixos/tests/misc.nix b/nixos/tests/misc.nix
index 9164f57eb74a..411374b962c9 100644
--- a/nixos/tests/misc.nix
+++ b/nixos/tests/misc.nix
@@ -63,7 +63,7 @@ in
         enable = true;
         wheelNeedsPassword = false;
       };
-      boot.kernel.sysctl."vm.swappiness" = 1;
+      boot.kernel.sysctl.vm.swappiness = 1;
       boot.kernelParams = [ "vsyscall=emulate" ];
       system.extraDependencies = [ foo ];
     };
diff --git a/nixos/tests/ndppd.nix b/nixos/tests/ndppd.nix
index 465e86bfa77d..1018d9ba76fc 100644
--- a/nixos/tests/ndppd.nix
+++ b/nixos/tests/ndppd.nix
@@ -32,8 +32,8 @@
       { pkgs, ... }:
       {
         boot.kernel.sysctl = {
-          "net.ipv6.conf.all.forwarding" = "1";
-          "net.ipv6.conf.default.forwarding" = "1";
+          net.ipv6.conf.all.forwarding = true;
+          net.ipv6.conf.default.forwarding = true;
         };
         environment.systemPackages = [ pkgs.tcpdump ];
         networking.useDHCP = false;
diff --git a/nixos/tests/networking/networkd-and-scripted.nix b/nixos/tests/networking/networkd-and-scripted.nix
index 8acf4e41bf5d..a7b099b9a855 100644
--- a/nixos/tests/networking/networkd-and-scripted.nix
+++ b/nixos/tests/networking/networkd-and-scripted.nix
@@ -1136,7 +1136,7 @@ let
       name = "Privacy";
       nodes.router = {
         virtualisation.interfaces.enp1s0.vlan = 1;
-        boot.kernel.sysctl."net.ipv6.conf.all.forwarding" = true;
+        boot.kernel.sysctl.net.ipv6.conf.all.forwarding = true;
         networking = {
           useNetworkd = networkd;
           useDHCP = false;
diff --git a/nixos/tests/networking/router-eap.nix b/nixos/tests/networking/router-eap.nix
index fac1e5b700f2..860daed5937a 100644
--- a/nixos/tests/networking/router-eap.nix
+++ b/nixos/tests/networking/router-eap.nix
@@ -77,7 +77,7 @@ in
     2
     3
   ];
-  boot.kernel.sysctl."net.ipv6.conf.all.forwarding" = true;
+  boot.kernel.sysctl.net.ipv6.conf.all.forwarding = true;
   networking = {
     useDHCP = false;
     useNetworkd = true;
diff --git a/nixos/tests/networking/router.nix b/nixos/tests/networking/router.nix
index ae9c64607a66..67bcac7d4680 100644
--- a/nixos/tests/networking/router.nix
+++ b/nixos/tests/networking/router.nix
@@ -12,7 +12,7 @@ in
     2
     3
   ];
-  boot.kernel.sysctl."net.ipv6.conf.all.forwarding" = true;
+  boot.kernel.sysctl.net.ipv6.conf.all.forwarding = true;
   networking = {
     useDHCP = false;
     useNetworkd = networkd;
diff --git a/nixos/tests/shadowsocks/common.nix b/nixos/tests/shadowsocks/common.nix
index 298483f36b8f..1c2770824373 100644
--- a/nixos/tests/shadowsocks/common.nix
+++ b/nixos/tests/shadowsocks/common.nix
@@ -14,7 +14,7 @@ import ../make-test-python.nix (
 
     nodes = {
       server = {
-        boot.kernel.sysctl."net.ipv4.ip_forward" = "1";
+        boot.kernel.sysctl.net.ipv4.ip_forward = "1";
         networking.useDHCP = false;
         networking.interfaces.eth1.ipv4.addresses = [
           {
diff --git a/nixos/tests/sing-box.nix b/nixos/tests/sing-box.nix
index cc890fa6fe69..37135abac058 100644
--- a/nixos/tests/sing-box.nix
+++ b/nixos/tests/sing-box.nix
@@ -165,7 +165,7 @@ in
       { pkgs, ... }:
       {
         boot.kernel.sysctl = {
-          "net.ipv4.conf.all.forwarding" = 1;
+          net.ipv4.conf.all.forwarding = true;
         };
 
         networking = {
diff --git a/nixos/tests/swapspace.nix b/nixos/tests/swapspace.nix
index 89153d3e30a4..7952d2f7c7e9 100644
--- a/nixos/tests/swapspace.nix
+++ b/nixos/tests/swapspace.nix
@@ -30,7 +30,7 @@ import ./make-test-python.nix (
           device = "/root/swapfile";
         }
       ];
-      boot.kernel.sysctl."vm.swappiness" = 60;
+      boot.kernel.sysctl.vm.swappiness = 60;
     };
 
     testScript = ''
diff --git a/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix b/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix
index 5ab21bee0195..47bc80c200d1 100644
--- a/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix
+++ b/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix
@@ -191,7 +191,7 @@ import ./make-test-python.nix (
 
         boot.kernel.sysctl = {
           # we want to forward packets from the ISP to the client and back.
-          "net.ipv6.conf.all.forwarding" = 1;
+          net.ipv6.conf.all.forwarding = 1;
         };
 
         networking = {
diff --git a/nixos/tests/tayga.nix b/nixos/tests/tayga.nix
index 61e7724a9413..16cf8d7b5f48 100644
--- a/nixos/tests/tayga.nix
+++ b/nixos/tests/tayga.nix
@@ -77,8 +77,8 @@
     # second source NAT44 to map all clients behind one IPv4 address.
     router_systemd = {
       boot.kernel.sysctl = {
-        "net.ipv4.ip_forward" = 1;
-        "net.ipv6.conf.all.forwarding" = 1;
+        net.ipv4.ip_forward = true;
+        net.ipv6.conf.all.forwarding = true;
       };
 
       virtualisation.vlans = [
@@ -151,8 +151,8 @@
 
     router_nixos = {
       boot.kernel.sysctl = {
-        "net.ipv4.ip_forward" = 1;
-        "net.ipv6.conf.all.forwarding" = 1;
+        net.ipv4.ip_forward = true;
+        net.ipv6.conf.all.forwarding = true;
       };
 
       virtualisation.vlans = [
diff --git a/nixos/tests/wireguard/make-peer.nix b/nixos/tests/wireguard/make-peer.nix
index f02a5227d2d8..9c49f072da3c 100644
--- a/nixos/tests/wireguard/make-peer.nix
+++ b/nixos/tests/wireguard/make-peer.nix
@@ -7,9 +7,9 @@
   imports = [
     {
       boot.kernel.sysctl = {
-        "net.ipv6.conf.all.forwarding" = "1";
-        "net.ipv6.conf.default.forwarding" = "1";
-        "net.ipv4.ip_forward" = "1";
+        net.ipv6.conf.all.forwarding = true;
+        net.ipv6.conf.default.forwarding = true;
+        net.ipv4.ip_forward = true;
       };
 
       networking.useDHCP = false;
diff --git a/nixos/tests/yggdrasil.nix b/nixos/tests/yggdrasil.nix
index 5b0762c7f08f..3757f1f124c2 100644
--- a/nixos/tests/yggdrasil.nix
+++ b/nixos/tests/yggdrasil.nix
@@ -100,7 +100,7 @@ in
           };
         };
 
-        boot.kernel.sysctl."net.ipv6.conf.all.forwarding" = 1;
+        boot.kernel.sysctl.net.ipv6.conf.all.forwarding = 1;
 
         networking = {
           bridges.br0.interfaces = [ ];
