From: "benaryorg" <binary@benary.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/containers: tests for MTU functionality
Date: Mon, 12 May 2025 03:39:20 +0000
Message-ID: <406339.patch.cb2741a81df8@nixpkgs.nixlore.dev>
In-Reply-To: <406339@nixpkgs.nixlore.dev>
References: <406339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406339/commits/cb2741a81df8f0db9380f69032e41d50e214c1ba
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests are pretty straightforward; create containers for IPv6 and IPv4 each with MTUs at 1000, 1500, 9000, and no MTU, and then ping them with appropriate link layer sizes.

Signed-off-by: benaryorg <binary@benary.org>
---
 nixos/tests/all-tests.nix      |   1 +
 nixos/tests/containers-mtu.nix | 120 +++++++++++++++++++++++++++++++++
 2 files changed, 121 insertions(+)
 create mode 100644 nixos/tests/containers-mtu.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 83c759e3de0c..d159487e2db1 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -390,6 +390,7 @@ in
   containers-ip = runTest ./containers-ip.nix;
   containers-ipv6-slaac = runTest ./containers-ipv6-slaac.nix;
   containers-macvlans = runTest ./containers-macvlans.nix;
+  containers-mtu = runTest ./containers-mtu.nix;
   containers-names = runTest ./containers-names.nix;
   containers-nested = runTest ./containers-nested.nix;
   containers-physical_interfaces = runTest ./containers-physical_interfaces.nix;
diff --git a/nixos/tests/containers-mtu.nix b/nixos/tests/containers-mtu.nix
new file mode 100644
index 000000000000..27f9804c69ec
--- /dev/null
+++ b/nixos/tests/containers-mtu.nix
@@ -0,0 +1,120 @@
+let
+  nullOr = value: default: if value != null then value else default;
+  defaultContainer =
+    args:
+    {
+      # save some time compared to sequential starting
+      # these containers eat basically zero resources anyway
+      autoStart = true;
+      privateNetwork = true;
+      config = {
+        networking.firewall.enable = false;
+      };
+    }
+    // args;
+
+in
+{ lib, ... }:
+{
+  name = "containers-mtu";
+  meta = {
+    maintainers = with lib.maintainers; [
+      benaryorg
+    ];
+  };
+
+  nodes.machine.containers = {
+    # minimum MTU sizes for IPv6 and IPv4 are 1280 and 68 respectively
+    # maximum are quite a bit higher but testing for the usual 9000 suffices to confirm that the MTU is in fact set
+    # default should use the ubiquitious 1500 since it being absent will default to whatever Linux decides to use
+    small6 = defaultContainer {
+      mtu = 1280;
+      hostAddress6 = "fc00::1";
+      localAddress6 = "fd17:4ab0:cdf3::1";
+    };
+    small4 = defaultContainer {
+      mtu = 68;
+      hostAddress = "169.254.0.1";
+      localAddress = "10.0.0.1";
+    };
+    regular6 = defaultContainer {
+      mtu = 1500;
+      hostAddress6 = "fc00::1";
+      localAddress6 = "fd17:4ab0:cdf3::2";
+    };
+    regular4 = defaultContainer {
+      mtu = 1500;
+      hostAddress = "169.254.0.1";
+      localAddress = "10.0.0.2";
+    };
+    default6 = defaultContainer {
+      hostAddress6 = "fc00::1";
+      localAddress6 = "fd17:4ab0:cdf3::3";
+    };
+    default4 = defaultContainer {
+      hostAddress = "169.254.0.1";
+      localAddress = "10.0.0.3";
+    };
+    large6 = defaultContainer {
+      mtu = 9000;
+      hostAddress6 = "fc00::1";
+      localAddress6 = "fd17:4ab0:cdf3::4";
+    };
+    large4 = defaultContainer {
+      mtu = 9000;
+      hostAddress = "169.254.0.1";
+      localAddress = "10.0.0.4";
+    };
+  };
+
+  testScript =
+    { nodes, ... }:
+    ''
+      def ping_host(ip, size=0):
+          # 4 pings to avoid a single random packet being lost from failing the entire test suite
+          # default of size 0 to ensure that reachability pings always work
+          return f"ping -n -i 0.2 -c 4 -s {size} -M probe {ip}"
+
+      machine.start()
+      machine.wait_for_unit("default.target")
+
+      containers: list[tuple[str, str, int]] = ${
+        lib.pipe nodes.machine.containers [
+          # just using builtins.toJSON all the way would've been easier but make the Python type checker angy
+          (lib.mapAttrsToList (
+            name: config: [
+              name
+              (nullOr config.localAddress6 config.localAddress)
+              (nullOr config.mtu 1500)
+            ]
+          ))
+          (builtins.map (builtins.map builtins.toJSON))
+          (builtins.map (builtins.concatStringsSep ", "))
+          (builtins.map (tuple: "    (${tuple})"))
+          (builtins.concatStringsSep ",\n")
+          (list: "[\n${list}\n]")
+        ]
+      }
+      for container, ip, mtu in containers:
+          print(f"{container}: {ip} ({mtu})")
+          assert container in machine.succeed("nixos-container list")
+
+          with subtest(f"{container} is reachable"):
+              machine.wait_until_succeeds(ping_host(ip), timeout=16)
+
+          # IPv6: 40 bytes IPv6 header, 4 byte ICMPv6 header, 4 byte Echo Request header
+          # IPv4: 20 bytes IPv4 header, 4 byte ICMP header, 4 byte Echo Request header
+          header_size: int = 48 if ":" in ip else 28
+          with subtest(f"{container} MTU bounds check"):
+              # 1 below MTU
+              machine.succeed(ping_host(ip, mtu - header_size - 1))
+              # exact MTU
+              machine.succeed(ping_host(ip, mtu - header_size))
+              # 1 above MTU
+              machine.fail(ping_host(ip, mtu - header_size + 1))
+
+          with subtest(f"Stop container {container}"):
+              machine.succeed(f"nixos-container stop {container}")
+              machine.fail(ping_host(ip) + " -W 1")
+    '';
+}
