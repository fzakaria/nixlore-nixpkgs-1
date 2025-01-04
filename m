From: "Johan Thomsen" <write@ownrisk.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/strongswan: add new test
Date: Sat, 04 Jan 2025 12:10:07 +0000
Message-ID: <370840.patch.4045bee5dba1@nixpkgs.nixlore.dev>
In-Reply-To: <370840@nixpkgs.nixlore.dev>
References: <370840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370840/commits/4045bee5dba1968a7df01ff18ff772334becdcc0
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/strongswan/default.nix    |   1 +
 nixos/tests/strongswan/strongswan.nix | 109 ++++++++++++++++++++++++++
 2 files changed, 110 insertions(+)
 create mode 100644 nixos/tests/strongswan/strongswan.nix

diff --git a/nixos/tests/strongswan/default.nix b/nixos/tests/strongswan/default.nix
index a9a6e972fab2..a8199bc40fe0 100644
--- a/nixos/tests/strongswan/default.nix
+++ b/nixos/tests/strongswan/default.nix
@@ -9,6 +9,7 @@ let
   ];
   tests = {
     swanctl = import ./swanctl.nix;
+    strongswan = import ./strongswan.nix;
   };
 in
 lib.mergeAttrsList (
diff --git a/nixos/tests/strongswan/strongswan.nix b/nixos/tests/strongswan/strongswan.nix
new file mode 100644
index 000000000000..dfe2e9f1f08d
--- /dev/null
+++ b/nixos/tests/strongswan/strongswan.nix
@@ -0,0 +1,109 @@
+{ package }:
+import ../make-test-python.nix (
+  { pkgs, lib, ... }:
+  let
+    hosts = {
+      a = {
+        ip = "192.168.1.1";
+        subnet = "192.168.11.0/24";
+        tunnelIp = "192.168.11.1";
+      };
+      b = {
+        ip = "192.168.1.2";
+        subnet = "192.168.12.0/24";
+        tunnelIp = "192.168.12.1";
+      };
+    };
+
+    ipUpDownScript = host: rec {
+      storePath = pkgs.writeShellScript "strongswan-updown.sh" ''
+        set +e
+
+        case "$PLUTO_VERB" in
+            up-client)
+                ip link add test type dummy
+                ip addr add ${host.tunnelIp}/32 dev test
+                ip link set up dev test
+                ;;
+        esac
+      '';
+      shortEtcPath = "strongswan/strongswan-updown.sh";
+      fullEtcPath = "/etc/${shortEtcPath}";
+    };
+
+    conn = left: right: {
+      auto = "start";
+      leftupdown = (ipUpDownScript left).fullEtcPath;
+      left = left.ip;
+      leftsubnet = left.subnet;
+      right = right.ip;
+      rightsubnet = right.subnet;
+      authby = "secret";
+      type = "tunnel";
+      keyexchange = "ikev2";
+      dpdaction = "restart";
+    };
+
+    mkNode =
+      name:
+      { pkgs, ... }:
+      let
+        me = hosts.${name};
+        other = if name == "a" then hosts.b else hosts.a;
+        myIfUpDownScript = ipUpDownScript me;
+        allowESP = "iptables --insert INPUT --protocol ESP --jump ACCEPT";
+      in
+      {
+        environment.systemPackages = with pkgs; [
+          iproute2
+        ];
+
+        networking.firewall = {
+          allowedUDPPorts = [
+            4500
+            500
+          ];
+          extraCommands = allowESP;
+        };
+
+        networking.useDHCP = false;
+        networking.interfaces.eth0.useDHCP = true;
+        networking.interfaces.eth1.ipv4.addresses = lib.mkForce [
+          {
+            address = me.ip;
+            prefixLength = 24;
+          }
+        ];
+
+        environment.etc.${myIfUpDownScript.shortEtcPath} = {
+          source = myIfUpDownScript.storePath;
+          mode = "0755";
+        };
+
+        services.strongswan = {
+          enable = true;
+          inherit package;
+          connections.test = conn me other;
+          secrets = [
+            (toString (pkgs.writeText "test.secrets" "${other.ip} : PSK NixpZAZqEN6Ti9sqt4ZP5EWcqx"))
+          ];
+        };
+      };
+  in
+  {
+    name = "strongswan";
+    meta.maintainers = [ lib.maintainers.johanot ];
+
+    nodes = {
+      nodeA = mkNode "a";
+      nodeB = mkNode "b";
+    };
+
+    testScript = ''
+      start_all()
+
+      nodeA.wait_until_succeeds("ping -c 1 ${hosts.b.tunnelIp}")
+      nodeB.wait_until_succeeds("ping -c 1 ${hosts.a.tunnelIp}")
+    '';
+  }
+)
