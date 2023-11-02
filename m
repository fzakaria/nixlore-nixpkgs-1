From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] nixos/tests: remove explicit useNetworkd
Date: Thu, 02 Nov 2023 07:58:53 +0000
Message-ID: <264967.patch.405a14f08962@nixpkgs.nixlore.dev>
In-Reply-To: <264967@nixpkgs.nixlore.dev>
References: <264967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264967/commits/405a14f08962258cb52a667af73ca05ed17c5713
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since networkd is now enabled by default, we no longer need to enable
it explicitly.
---
 nixos/tests/all-tests.nix                                 | 4 ++--
 nixos/tests/avahi.nix                                     | 6 +-----
 nixos/tests/bird.nix                                      | 1 -
 nixos/tests/ferm.nix                                      | 4 ----
 nixos/tests/kea.nix                                       | 3 ---
 nixos/tests/owncast.nix                                   | 4 ----
 nixos/tests/systemd-bpf.nix                               | 2 --
 nixos/tests/systemd-machinectl.nix                        | 2 --
 nixos/tests/systemd-networkd-dhcpserver-static-leases.nix | 1 -
 nixos/tests/systemd-networkd-dhcpserver.nix               | 4 ----
 nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix   | 6 +-----
 nixos/tests/systemd-networkd-vrf.nix                      | 2 --
 nixos/tests/systemd-networkd.nix                          | 1 -
 nixos/tests/wireguard/wg-quick.nix                        | 1 -
 14 files changed, 4 insertions(+), 37 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 98ba04119ea5..439073fbe414 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -137,8 +137,8 @@ in {
   audiobookshelf = handleTest ./audiobookshelf.nix {};
   auth-mysql = handleTest ./auth-mysql.nix {};
   authelia = handleTest ./authelia.nix {};
-  avahi = handleTest ./avahi.nix {};
-  avahi-with-resolved = handleTest ./avahi.nix { networkd = true; };
+  avahi = handleTest ./avahi.nix { networkd = true; };
+  avahi-with-scripted-networking = handleTest ./avahi.nix { networkd = false; };
   ayatana-indicators = handleTest ./ayatana-indicators.nix {};
   babeld = handleTest ./babeld.nix {};
   bazarr = handleTest ./bazarr.nix {};
diff --git a/nixos/tests/avahi.nix b/nixos/tests/avahi.nix
index 4ae2f919f2f7..af08a82adb05 100644
--- a/nixos/tests/avahi.nix
+++ b/nixos/tests/avahi.nix
@@ -24,11 +24,7 @@ import ./make-test-python.nix {
         publish.workstation = true;
         extraServiceFiles.ssh = "${pkgs.avahi}/etc/avahi/services/ssh.service";
       };
-    } // pkgs.lib.optionalAttrs (networkd) {
-      networking = {
-        useNetworkd = true;
-        useDHCP = false;
-      };
+      networking.useNetworkd = networkd;
     };
   in {
     one = cfg;
diff --git a/nixos/tests/bird.nix b/nixos/tests/bird.nix
index 822a7caea9ba..368f99cb1970 100644
--- a/nixos/tests/bird.nix
+++ b/nixos/tests/bird.nix
@@ -15,7 +15,6 @@ let
     environment.systemPackages = with pkgs; [ jq ];
 
     networking = {
-      useNetworkd = true;
       useDHCP = false;
       firewall.enable = false;
     };
diff --git a/nixos/tests/ferm.nix b/nixos/tests/ferm.nix
index 87c67ac62347..f38db8fa9ead 100644
--- a/nixos/tests/ferm.nix
+++ b/nixos/tests/ferm.nix
@@ -11,7 +11,6 @@ import ./make-test-python.nix ({ pkgs, ...} : {
         with pkgs.lib;
         {
           networking = {
-            dhcpcd.enable = false;
             interfaces.eth1.ipv6.addresses = mkOverride 0 [ { address = "fd00::2"; prefixLength = 64; } ];
             interfaces.eth1.ipv4.addresses = mkOverride 0 [ { address = "192.168.1.2"; prefixLength = 24; } ];
           };
@@ -21,9 +20,6 @@ import ./make-test-python.nix ({ pkgs, ...} : {
         with pkgs.lib;
         {
           networking = {
-            dhcpcd.enable = false;
-            useNetworkd = true;
-            useDHCP = false;
             interfaces.eth1.ipv6.addresses = mkOverride 0 [ { address = "fd00::1"; prefixLength = 64; } ];
             interfaces.eth1.ipv4.addresses = mkOverride 0 [ { address = "192.168.1.1"; prefixLength = 24; } ];
           };
diff --git a/nixos/tests/kea.nix b/nixos/tests/kea.nix
index 653e280ec8b7..96d07f98f2ee 100644
--- a/nixos/tests/kea.nix
+++ b/nixos/tests/kea.nix
@@ -193,10 +193,7 @@ import ./make-test-python.nix ({ pkgs, lib, ...}: {
       virtualisation.vlans = [ 1 ];
       systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
       networking = {
-        useNetworkd = true;
-        useDHCP = false;
         firewall.enable = false;
-        interfaces.eth1.useDHCP = true;
       };
     };
   };
diff --git a/nixos/tests/owncast.nix b/nixos/tests/owncast.nix
index 73aac4e70475..7cc75f55972c 100644
--- a/nixos/tests/owncast.nix
+++ b/nixos/tests/owncast.nix
@@ -5,16 +5,12 @@ import ./make-test-python.nix ({ pkgs, ... }: {
   nodes = {
     client = { pkgs, ... }: with pkgs.lib; {
       networking = {
-        dhcpcd.enable = false;
         interfaces.eth1.ipv6.addresses = mkOverride 0 [ { address = "fd00::2"; prefixLength = 64; } ];
         interfaces.eth1.ipv4.addresses = mkOverride 0 [ { address = "192.168.1.2"; prefixLength = 24; } ];
       };
     };
     server = { pkgs, ... }: with pkgs.lib; {
       networking = {
-        dhcpcd.enable = false;
-        useNetworkd = true;
-        useDHCP = false;
         interfaces.eth1.ipv6.addresses = mkOverride 0 [ { address = "fd00::1"; prefixLength = 64; } ];
         interfaces.eth1.ipv4.addresses = mkOverride 0 [ { address = "192.168.1.1"; prefixLength = 24; } ];
 
diff --git a/nixos/tests/systemd-bpf.nix b/nixos/tests/systemd-bpf.nix
index e11347a2a817..fa5fe384b468 100644
--- a/nixos/tests/systemd-bpf.nix
+++ b/nixos/tests/systemd-bpf.nix
@@ -7,7 +7,6 @@ import ./make-test-python.nix ({ lib, ... }: {
     node1 = {
       virtualisation.vlans = [ 1 ];
       networking = {
-        useNetworkd = true;
         useDHCP = false;
         firewall.enable = false;
         interfaces.eth1.ipv4.addresses = [
@@ -19,7 +18,6 @@ import ./make-test-python.nix ({ lib, ... }: {
     node2 = {
       virtualisation.vlans = [ 1 ];
       networking = {
-        useNetworkd = true;
         useDHCP = false;
         firewall.enable = false;
         interfaces.eth1.ipv4.addresses = [
diff --git a/nixos/tests/systemd-machinectl.nix b/nixos/tests/systemd-machinectl.nix
index 9d761c6d4d8b..056f8a638e5c 100644
--- a/nixos/tests/systemd-machinectl.nix
+++ b/nixos/tests/systemd-machinectl.nix
@@ -51,8 +51,6 @@ in
   name = "systemd-machinectl";
 
   nodes.machine = { lib, ... }: {
-    # use networkd to obtain systemd network setup
-    networking.useNetworkd = true;
     networking.useDHCP = false;
 
     # do not try to access cache.nixos.org
diff --git a/nixos/tests/systemd-networkd-dhcpserver-static-leases.nix b/nixos/tests/systemd-networkd-dhcpserver-static-leases.nix
index fda9f35cbe10..1d5322c866d1 100644
--- a/nixos/tests/systemd-networkd-dhcpserver-static-leases.nix
+++ b/nixos/tests/systemd-networkd-dhcpserver-static-leases.nix
@@ -10,7 +10,6 @@ import ./make-test-python.nix ({ lib, ... }: {
       virtualisation.vlans = [ 1 ];
       systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
       networking = {
-        useNetworkd = true;
         useDHCP = false;
         firewall.enable = false;
       };
diff --git a/nixos/tests/systemd-networkd-dhcpserver.nix b/nixos/tests/systemd-networkd-dhcpserver.nix
index fda0c9d64193..fceb2ac42d0d 100644
--- a/nixos/tests/systemd-networkd-dhcpserver.nix
+++ b/nixos/tests/systemd-networkd-dhcpserver.nix
@@ -17,7 +17,6 @@ import ./make-test-python.nix ({pkgs, ...}: {
       virtualisation.vlans = [ 1 ];
       systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
       networking = {
-        useNetworkd = true;
         useDHCP = false;
         firewall.enable = false;
       };
@@ -92,10 +91,7 @@ import ./make-test-python.nix ({pkgs, ...}: {
       virtualisation.vlans = [ 1 ];
       systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
       networking = {
-        useNetworkd = true;
-        useDHCP = false;
         firewall.enable = false;
-        interfaces.eth1.useDHCP = true;
       };
     };
   };
diff --git a/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix b/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix
index 6c056d9a1018..5943ea2de3c8 100644
--- a/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix
+++ b/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix
@@ -168,7 +168,6 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
       };
 
       networking = {
-        useNetworkd = true;
         useDHCP = false;
         # Consider enabling this in production and generating firewall rules
         # for fowarding/input from the configured interfaces so you do not have
@@ -272,10 +271,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     client = {
       virtualisation.vlans = [ 2 ];
       systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
-      networking = {
-        useNetworkd = true;
-        useDHCP = false;
-      };
+      networking.useDHCP = false;
     };
   };
 
diff --git a/nixos/tests/systemd-networkd-vrf.nix b/nixos/tests/systemd-networkd-vrf.nix
index 4f2a45577c16..4bf30819f923 100644
--- a/nixos/tests/systemd-networkd-vrf.nix
+++ b/nixos/tests/systemd-networkd-vrf.nix
@@ -5,7 +5,6 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: let
     virtualisation.vlans = [ vlan ];
     networking = {
       useDHCP = false;
-      useNetworkd = true;
     };
 
     systemd.network = {
@@ -31,7 +30,6 @@ in {
 
       networking = {
         useDHCP = false;
-        useNetworkd = true;
         firewall.checkReversePath = "loose";
       };
 
diff --git a/nixos/tests/systemd-networkd.nix b/nixos/tests/systemd-networkd.nix
index 44ad713cd6df..9b1e9183d533 100644
--- a/nixos/tests/systemd-networkd.nix
+++ b/nixos/tests/systemd-networkd.nix
@@ -1,7 +1,6 @@
 let generateNodeConf = { lib, pkgs, config, privk, pubk, peerId, nodeId, ...}: {
       imports = [ common/user-account.nix ];
       systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
-      networking.useNetworkd = true;
       networking.useDHCP = false;
       networking.firewall.enable = false;
       virtualisation.vlans = [ 1 ];
diff --git a/nixos/tests/wireguard/wg-quick.nix b/nixos/tests/wireguard/wg-quick.nix
index ec2b8d7f2d9d..7d58f81e4ae8 100644
--- a/nixos/tests/wireguard/wg-quick.nix
+++ b/nixos/tests/wireguard/wg-quick.nix
@@ -47,7 +47,6 @@ import ../make-test-python.nix ({ pkgs, lib, kernelPackages ? null, nftables ? f
         extraConfig = lib.mkMerge [
           commonConfig
           {
-            networking.useNetworkd = true;
             networking.wg-quick.interfaces.wg0 = {
               address = [ "10.23.42.2/32" "fc00::2/128" ];
               inherit (wg-snakeoil-keys.peer1) privateKey;
