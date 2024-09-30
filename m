From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sing-box: test distribution specific features
Date: Mon, 30 Sep 2024 14:42:58 +0000
Message-ID: <343641.r2337795738@nixpkgs.nixlore.dev>
In-Reply-To: <343641@nixpkgs.nixlore.dev>
References: <343641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343641#pullrequestreview-2337795738
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some general improvement to the test script
```diff
diff --git a/nixos/tests/sing-box.nix b/nixos/tests/sing-box.nix
index ce40b17e48a1..eeb74f369959 100644
--- a/nixos/tests/sing-box.nix
+++ b/nixos/tests/sing-box.nix
@@ -10,10 +10,10 @@ import ./make-test-python.nix (
       "${target_host}" = "1.1.1.1";
       "${server_host}" = "1.1.1.2";
     };
-    formatHost = attr: value: "${value} ${attr}";
-    formattedHosts = builtins.concatStringsSep "\n" (
-      map (attr: formatHost attr (hosts.${attr})) (builtins.attrNames hosts)
-    );
+    hostsEntries = lib.mapAttrs' (k: v: {
+      name = v;
+      value = lib.singleton k;
+    }) hosts;
 
     vmessPort = 1080;
     vmessUUID = "bf000d23-0752-40b4-affe-68f7707a9661";
@@ -119,7 +119,7 @@ import ./make-test-python.nix (
         {
           networking = {
             firewall.enable = false;
-            extraHosts = formattedHosts;
+            hosts = hostsEntries;
             useDHCP = false;
             interfaces.eth1 = {
               ipv4.addresses = [
@@ -167,7 +167,7 @@ import ./make-test-python.nix (
 
           networking = {
             firewall.enable = false;
-            extraHosts = formattedHosts;
+            hosts = hostsEntries;
             useDHCP = false;
             interfaces.eth1 = {
               ipv4.addresses = [
@@ -220,12 +220,12 @@ import ./make-test-python.nix (
           };
         };
 
-      tunClient =
+      tun =
         { pkgs, ... }:
         {
           networking = {
             firewall.enable = false;
-            extraHosts = formattedHosts;
+            hosts = hostsEntries;
             useDHCP = false;
             interfaces.eth1 = {
               ipv4.addresses = [
@@ -278,12 +278,12 @@ import ./make-test-python.nix (
           };
         };
 
-      wgClient =
+      wireguard =
         { pkgs, ... }:
         {
           networking = {
             firewall.enable = false;
-            extraHosts = formattedHosts;
+            hosts = hostsEntries;
             useDHCP = false;
             interfaces.eth1 = {
               ipv4.addresses = [
@@ -337,12 +337,12 @@ import ./make-test-python.nix (
           };
         };
 
-      tproxyClient =
+      tproxy =
         { pkgs, ... }:
         {
           networking = {
             firewall.enable = false;
-            extraHosts = formattedHosts;
+            hosts = hostsEntries;
             useDHCP = false;
             interfaces.eth1 = {
               ipv4.addresses = [
@@ -404,12 +404,12 @@ import ./make-test-python.nix (
           };
         };
 
-      fakeipClient =
+      fakeip =
         { pkgs, ... }:
         {
           networking = {
             firewall.enable = false;
-            extraHosts = formattedHosts;
+            hosts = hostsEntries;
             useDHCP = false;
             interfaces.eth1 = {
               ipv4.addresses = [
@@ -491,76 +491,47 @@ import ./make-test-python.nix (
     };
 
     testScript = ''
-      target.start()
-      server.start()
-
-      target.systemctl("start network-online.target")
-      target.wait_for_unit("network-online.target")
       target.wait_for_unit("nginx.service")
       target.wait_for_open_port(443)
       target.wait_for_unit("dnsmasq.service")
       target.wait_for_open_port(53)
 
-      server.systemctl("start network-online.target")
-      server.wait_for_unit("network-online.target")
       server.wait_for_unit("sing-box.service")
       server.wait_for_open_port(1080)
       server.wait_for_unit("wg-quick-wg0.service")
-      server.wait_for_file("/sys/class/net/wg0")
-
-      tunClient.start()
-
-      tunClient.systemctl("start network-online.target")
-      tunClient.wait_for_unit("network-online.target")
-      tunClient.wait_for_unit("sing-box.service")
-      tunClient.wait_for_file("/sys/class/net/tun0")
-      tunClient.wait_until_succeeds("ip route get ${hosts."${target_host}"} | grep 'dev tun0'")
-
-      # tun
-      tunClient.succeed("ip addr show tun0")
-      tunClient.succeed('[ "$(curl --fail --max-time 10 --http2 https://${target_host})" = "HTTP/2.0 ${hosts."${server_host}"}" ]')
-      tunClient.succeed('[ "$(curl --fail --max-time 10 --http3-only https://${target_host})" = "HTTP/3.0 ${hosts."${server_host}"}" ]')
-
-      tunClient.shutdown()
-
-      wgClient.start()
-
-      wgClient.systemctl("start network-online.target")
-      wgClient.wait_for_unit("network-online.target")
-      wgClient.wait_for_unit("sing-box.service")
-      wgClient.wait_for_file("/sys/class/net/wg0")
-
-      # wireguard system interface
-      wgClient.succeed("ip addr show wg0")
-      wgClient.succeed('[ "$(curl --fail --max-time 10 --interface wg0 --http2 https://${target_host})" = "HTTP/2.0 ${hosts."${server_host}"}" ]')
-      wgClient.succeed('[ "$(curl --fail --max-time 10 --interface wg0 --http3-only https://${target_host})" = "HTTP/3.0 ${hosts."${server_host}"}" ]')
-
-      wgClient.shutdown()
-
-      tproxyClient.start()
-
-      tproxyClient.systemctl("start network-online.target")
-      tproxyClient.wait_for_unit("network-online.target")
-      tproxyClient.wait_for_unit("sing-box.service")
-
-      # tproxy
-      tproxyClient.succeed('[ "$(curl --fail --max-time 10 --http2 https://${target_host})" = "HTTP/2.0 ${hosts."${server_host}"}" ]')
-      tproxyClient.succeed('[ "$(curl --fail --max-time 10 --http3-only https://${target_host})" = "HTTP/3.0 ${hosts."${server_host}"}" ]')
-
-      tproxyClient.shutdown()
-
-      fakeipClient.start()
-
-      fakeipClient.systemctl("start network-online.target")
-      fakeipClient.wait_for_unit("network-online.target")
-      fakeipClient.wait_for_unit("sing-box.service")
-      fakeipClient.wait_for_file("/sys/class/net/tun0")
-      fakeipClient.wait_until_succeeds("ip route get ${hosts."${target_host}"} | grep 'dev tun0'")
-
-      # fakeip
-      fakeipClient.succeed("dig +short A ${target_host} @${target_host} | grep '^198.18.'")
 
-      fakeipClient.shutdown()
+      def test_curl(machine, extra_args=""):
+        assert (
+          machine.succeed(f"curl --fail --max-time 10 --http2 https://${target_host} {extra_args}")
+          == "HTTP/2.0 ${hosts.${server_host}}"
+        )
+        assert (
+          machine.succeed(f"curl --fail --max-time 10 --http3-only https://${target_host} {extra_args}")
+          == "HTTP/3.0 ${hosts.${server_host}}"
+        )
+
+      with subtest("tun"):
+        tun.wait_for_unit("sing-box.service")
+        tun.wait_for_unit("sys-devices-virtual-net-tun0.device")
+        tun.wait_until_succeeds("ip route get ${hosts."${target_host}"} | grep 'dev tun0'")
+        tun.succeed("ip addr show tun0")
+        test_curl(tun)
+
+      with subtest("wireguard"):
+        wireguard.wait_for_unit("sing-box.service")
+        wireguard.wait_for_unit("sys-devices-virtual-net-wg0.device")
+        wireguard.succeed("ip addr show wg0")
+        test_curl(wireguard, "--interface wg0")
+
+      with subtest("tproxy"):
+        tproxy.wait_for_unit("sing-box.service")
+        test_curl(tproxy)
+
+      with subtest("fakeip"):
+        fakeip.wait_for_unit("sing-box.service")
+        fakeip.wait_for_unit("sys-devices-virtual-net-tun0.device")
+        fakeip.wait_until_succeeds("ip route get ${hosts."${target_host}"} | grep 'dev tun0'")
+        fakeip.succeed("dig +short A ${target_host} @${target_host} | grep '^198.18.'")
     '';
 
   }
```
