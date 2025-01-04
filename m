From: "Johan Thomsen" <write@ownrisk.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/tests/strongswan: prepare for more tests with multiple packages
Date: Sat, 04 Jan 2025 12:10:05 +0000
Message-ID: <370840.patch.7c44399792a1@nixpkgs.nixlore.dev>
In-Reply-To: <370840@nixpkgs.nixlore.dev>
References: <370840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370840/commits/7c44399792a13daec7b8825e61c9b1ffcea5b7c5
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix          |   2 +-
 nixos/tests/strongswan-swanctl.nix | 165 ----------------------------
 nixos/tests/strongswan/default.nix |  22 ++++
 nixos/tests/strongswan/swanctl.nix | 167 +++++++++++++++++++++++++++++
 4 files changed, 190 insertions(+), 166 deletions(-)
 delete mode 100644 nixos/tests/strongswan-swanctl.nix
 create mode 100644 nixos/tests/strongswan/default.nix
 create mode 100644 nixos/tests/strongswan/swanctl.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2952c67d19c2..712610931964 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -972,7 +972,7 @@ in {
   static-web-server = handleTest ./web-servers/static-web-server.nix {};
   step-ca = handleTestOn ["x86_64-linux"] ./step-ca.nix {};
   stratis = handleTest ./stratis {};
-  strongswan-swanctl = handleTest ./strongswan-swanctl.nix {};
+  strongswan = discoverTests (import ./strongswan {});
   stub-ld = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./stub-ld.nix {};
   stunnel = handleTest ./stunnel.nix {};
   sudo = handleTest ./sudo.nix {};
diff --git a/nixos/tests/strongswan-swanctl.nix b/nixos/tests/strongswan-swanctl.nix
deleted file mode 100644
index a36757bf9eaa..000000000000
--- a/nixos/tests/strongswan-swanctl.nix
+++ /dev/null
@@ -1,165 +0,0 @@
-# This strongswan-swanctl test is based on:
-# https://www.strongswan.org/testing/testresults/swanctl/rw-psk-ipv4/index.html
-# https://github.com/strongswan/strongswan/tree/master/testing/tests/swanctl/rw-psk-ipv4
-#
-# The roadwarrior carol sets up a connection to gateway moon. The authentication
-# is based on pre-shared keys and IPv4 addresses. Upon the successful
-# establishment of the IPsec tunnels, the specified updown script automatically
-# inserts iptables-based firewall rules that let pass the tunneled traffic. In
-# order to test both tunnel and firewall, carol pings the client alice behind
-# the gateway moon.
-#
-#     alice                       moon                        carol
-#      eth1------vlan_0------eth1        eth2------vlan_1------eth1
-#   192.168.0.1         192.168.0.3  192.168.1.3           192.168.1.2
-#
-# See the NixOS manual for how to run this test:
-# https://nixos.org/nixos/manual/index.html#sec-running-nixos-tests-interactively
-
-import ./make-test-python.nix (
-  { pkgs, ... }:
-
-  let
-    allowESP = "iptables --insert INPUT --protocol ESP --jump ACCEPT";
-
-    # Shared VPN settings:
-    vlan0 = "192.168.0.0/24";
-    carolIp = "192.168.1.2";
-    moonIp = "192.168.1.3";
-    version = 2;
-    secret = "0sFpZAZqEN6Ti9sqt4ZP5EWcqx";
-    esp_proposals = [ "aes128gcm128-x25519" ];
-    proposals = [ "aes128-sha256-x25519" ];
-  in
-  {
-    name = "strongswan-swanctl";
-    meta.maintainers = with pkgs.lib.maintainers; [ basvandijk ];
-    nodes = {
-
-      alice =
-        { ... }:
-        {
-          virtualisation.vlans = [ 0 ];
-          networking = {
-            dhcpcd.enable = false;
-            defaultGateway = "192.168.0.3";
-          };
-        };
-
-      moon =
-        { config, ... }:
-        let
-          strongswan = config.services.strongswan-swanctl.package;
-        in
-        {
-          virtualisation.vlans = [
-            0
-            1
-          ];
-          networking = {
-            dhcpcd.enable = false;
-            firewall = {
-              allowedUDPPorts = [
-                4500
-                500
-              ];
-              extraCommands = allowESP;
-            };
-            nat = {
-              enable = true;
-              internalIPs = [ vlan0 ];
-              internalInterfaces = [ "eth1" ];
-              externalIP = moonIp;
-              externalInterface = "eth2";
-            };
-          };
-          environment.systemPackages = [ strongswan ];
-          services.strongswan-swanctl = {
-            enable = true;
-            swanctl = {
-              connections = {
-                rw = {
-                  local_addrs = [ moonIp ];
-                  local.main = {
-                    auth = "psk";
-                  };
-                  remote.main = {
-                    auth = "psk";
-                  };
-                  children = {
-                    net = {
-                      local_ts = [ vlan0 ];
-                      updown = "${strongswan}/libexec/ipsec/_updown iptables";
-                      inherit esp_proposals;
-                    };
-                  };
-                  inherit version;
-                  inherit proposals;
-                };
-              };
-              secrets = {
-                ike.carol = {
-                  id.main = carolIp;
-                  inherit secret;
-                };
-              };
-            };
-          };
-        };
-
-      carol =
-        { config, ... }:
-        let
-          strongswan = config.services.strongswan-swanctl.package;
-        in
-        {
-          virtualisation.vlans = [ 1 ];
-          networking = {
-            dhcpcd.enable = false;
-            firewall.extraCommands = allowESP;
-          };
-          environment.systemPackages = [ strongswan ];
-          services.strongswan-swanctl = {
-            enable = true;
-            swanctl = {
-              connections = {
-                home = {
-                  local_addrs = [ carolIp ];
-                  remote_addrs = [ moonIp ];
-                  local.main = {
-                    auth = "psk";
-                    id = carolIp;
-                  };
-                  remote.main = {
-                    auth = "psk";
-                    id = moonIp;
-                  };
-                  children = {
-                    home = {
-                      remote_ts = [ vlan0 ];
-                      start_action = "trap";
-                      updown = "${strongswan}/libexec/ipsec/_updown iptables";
-                      inherit esp_proposals;
-                    };
-                  };
-                  inherit version;
-                  inherit proposals;
-                };
-              };
-              secrets = {
-                ike.moon = {
-                  id.main = moonIp;
-                  inherit secret;
-                };
-              };
-            };
-          };
-        };
-
-    };
-    testScript = ''
-      start_all()
-      carol.wait_until_succeeds("ping -c 1 alice")
-    '';
-  }
-)
diff --git a/nixos/tests/strongswan/default.nix b/nixos/tests/strongswan/default.nix
new file mode 100644
index 000000000000..a9a6e972fab2
--- /dev/null
+++ b/nixos/tests/strongswan/default.nix
@@ -0,0 +1,22 @@
+{
+  system ? builtins.currentSystem,
+  pkgs ? import ../../.. { inherit system; },
+  lib ? pkgs.lib,
+}:
+let
+  withPackages = with pkgs; [
+    strongswan
+  ];
+  tests = {
+    swanctl = import ./swanctl.nix;
+  };
+in
+lib.mergeAttrsList (
+  map (
+    package:
+    lib.mapAttrs' (testName: test: {
+      name = "${package.pname}-${testName}";
+      value = test { inherit package; };
+    }) tests
+  ) withPackages
+)
diff --git a/nixos/tests/strongswan/swanctl.nix b/nixos/tests/strongswan/swanctl.nix
new file mode 100644
index 000000000000..56f6138fd9e6
--- /dev/null
+++ b/nixos/tests/strongswan/swanctl.nix
@@ -0,0 +1,167 @@
+# This strongswan-swanctl test is based on:
+# https://www.strongswan.org/testing/testresults/swanctl/rw-psk-ipv4/index.html
+# https://github.com/strongswan/strongswan/tree/master/testing/tests/swanctl/rw-psk-ipv4
+#
+# The roadwarrior carol sets up a connection to gateway moon. The authentication
+# is based on pre-shared keys and IPv4 addresses. Upon the successful
+# establishment of the IPsec tunnels, the specified updown script automatically
+# inserts iptables-based firewall rules that let pass the tunneled traffic. In
+# order to test both tunnel and firewall, carol pings the client alice behind
+# the gateway moon.
+#
+#     alice                       moon                        carol
+#      eth1------vlan_0------eth1        eth2------vlan_1------eth1
+#   192.168.0.1         192.168.0.3  192.168.1.3           192.168.1.2
+#
+# See the NixOS manual for how to run this test:
+# https://nixos.org/nixos/manual/index.html#sec-running-nixos-tests-interactively
+{ package }:
+import ../make-test-python.nix (
+  { pkgs, ... }:
+
+  let
+    allowESP = "iptables --insert INPUT --protocol ESP --jump ACCEPT";
+
+    # Shared VPN settings:
+    vlan0 = "192.168.0.0/24";
+    carolIp = "192.168.1.2";
+    moonIp = "192.168.1.3";
+    version = 2;
+    secret = "0sFpZAZqEN6Ti9sqt4ZP5EWcqx";
+    esp_proposals = [ "aes128gcm128-x25519" ];
+    proposals = [ "aes128-sha256-x25519" ];
+  in
+  {
+    name = "strongswan-swanctl";
+    meta.maintainers = with pkgs.lib.maintainers; [ basvandijk ];
+    nodes = {
+
+      alice =
+        { ... }:
+        {
+          virtualisation.vlans = [ 0 ];
+          networking = {
+            dhcpcd.enable = false;
+            defaultGateway = "192.168.0.3";
+          };
+        };
+
+      moon =
+        { config, ... }:
+        let
+          strongswan = config.services.strongswan-swanctl.package;
+        in
+        {
+          virtualisation.vlans = [
+            0
+            1
+          ];
+          networking = {
+            dhcpcd.enable = false;
+            firewall = {
+              allowedUDPPorts = [
+                4500
+                500
+              ];
+              extraCommands = allowESP;
+            };
+            nat = {
+              enable = true;
+              internalIPs = [ vlan0 ];
+              internalInterfaces = [ "eth1" ];
+              externalIP = moonIp;
+              externalInterface = "eth2";
+            };
+          };
+          environment.systemPackages = [ strongswan ];
+          services.strongswan-swanctl = {
+            enable = true;
+            inherit package;
+            swanctl = {
+              connections = {
+                rw = {
+                  local_addrs = [ moonIp ];
+                  local.main = {
+                    auth = "psk";
+                  };
+                  remote.main = {
+                    auth = "psk";
+                  };
+                  children = {
+                    net = {
+                      local_ts = [ vlan0 ];
+                      updown = "${strongswan}/libexec/ipsec/_updown iptables";
+                      inherit esp_proposals;
+                    };
+                  };
+                  inherit version;
+                  inherit proposals;
+                };
+              };
+              secrets = {
+                ike.carol = {
+                  id.main = carolIp;
+                  inherit secret;
+                };
+              };
+            };
+          };
+        };
+
+      carol =
+        { config, ... }:
+        let
+          strongswan = config.services.strongswan-swanctl.package;
+        in
+        {
+          virtualisation.vlans = [ 1 ];
+          networking = {
+            dhcpcd.enable = false;
+            firewall.extraCommands = allowESP;
+          };
+          environment.systemPackages = [ strongswan ];
+          services.strongswan-swanctl = {
+            enable = true;
+            inherit package;
+            swanctl = {
+              connections = {
+                home = {
+                  local_addrs = [ carolIp ];
+                  remote_addrs = [ moonIp ];
+                  local.main = {
+                    auth = "psk";
+                    id = carolIp;
+                  };
+                  remote.main = {
+                    auth = "psk";
+                    id = moonIp;
+                  };
+                  children = {
+                    home = {
+                      remote_ts = [ vlan0 ];
+                      start_action = "trap";
+                      updown = "${strongswan}/libexec/ipsec/_updown iptables";
+                      inherit esp_proposals;
+                    };
+                  };
+                  inherit version;
+                  inherit proposals;
+                };
+              };
+              secrets = {
+                ike.moon = {
+                  id.main = moonIp;
+                  inherit secret;
+                };
+              };
+            };
+          };
+        };
+
+    };
+    testScript = ''
+      start_all()
+      carol.wait_until_succeeds("ping -c 1 alice")
+    '';
+  }
+)
