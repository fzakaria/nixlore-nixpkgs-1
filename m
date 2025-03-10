From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/tests/babeld: migrate to runTest
Date: Mon, 10 Mar 2025 19:34:53 +0000
Message-ID: <388795.patch.9b7b22afa112@nixpkgs.nixlore.dev>
In-Reply-To: <388795@nixpkgs.nixlore.dev>
References: <388795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388795/commits/9b7b22afa112499fa239881f6951541d6ff0b2b6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #386873
---
 nixos/tests/all-tests.nix |   2 +-
 nixos/tests/babeld.nix    | 369 +++++++++++++++++++-------------------
 2 files changed, 186 insertions(+), 185 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 11890b415347..6d4086f2b2ee 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -190,7 +190,7 @@ in {
   avahi = handleTest ./avahi.nix {};
   avahi-with-resolved = handleTest ./avahi.nix { networkd = true; };
   ayatana-indicators = runTest ./ayatana-indicators.nix;
-  babeld = handleTest ./babeld.nix {};
+  babeld = runTest ./babeld.nix;
   bazarr = handleTest ./bazarr.nix {};
   bcachefs = handleTestOn ["x86_64-linux" "aarch64-linux"] ./bcachefs.nix {};
   beanstalkd = handleTest ./beanstalkd.nix {};
diff --git a/nixos/tests/babeld.nix b/nixos/tests/babeld.nix
index 8b2ee35370a2..4f536de2a7a5 100644
--- a/nixos/tests/babeld.nix
+++ b/nixos/tests/babeld.nix
@@ -1,210 +1,211 @@
-import ./make-test-python.nix (
-  { pkgs, lib, ... }:
-  {
-    name = "babeld";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [ hexa ];
-    };
-
-    nodes = {
-      client =
-        { pkgs, lib, ... }:
-        {
-          virtualisation.vlans = [ 10 ];
-
-          networking = {
-            useDHCP = false;
-            interfaces."eth1" = {
-              ipv4.addresses = lib.mkForce [
-                {
-                  address = "192.168.10.2";
-                  prefixLength = 24;
-                }
-              ];
-              ipv4.routes = lib.mkForce [
-                {
-                  address = "0.0.0.0";
-                  prefixLength = 0;
-                  via = "192.168.10.1";
-                }
-              ];
-              ipv6.addresses = lib.mkForce [
-                {
-                  address = "2001:db8:10::2";
-                  prefixLength = 64;
-                }
-              ];
-              ipv6.routes = lib.mkForce [
-                {
-                  address = "::";
-                  prefixLength = 0;
-                  via = "2001:db8:10::1";
-                }
-              ];
-            };
+{
+  pkgs,
+  ...
+}:
+{
+  name = "babeld";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ hexa ];
+  };
+
+  nodes = {
+    client =
+      { lib, ... }:
+      {
+        virtualisation.vlans = [ 10 ];
+
+        networking = {
+          useDHCP = false;
+          interfaces."eth1" = {
+            ipv4.addresses = lib.mkForce [
+              {
+                address = "192.168.10.2";
+                prefixLength = 24;
+              }
+            ];
+            ipv4.routes = lib.mkForce [
+              {
+                address = "0.0.0.0";
+                prefixLength = 0;
+                via = "192.168.10.1";
+              }
+            ];
+            ipv6.addresses = lib.mkForce [
+              {
+                address = "2001:db8:10::2";
+                prefixLength = 64;
+              }
+            ];
+            ipv6.routes = lib.mkForce [
+              {
+                address = "::";
+                prefixLength = 0;
+                via = "2001:db8:10::1";
+              }
+            ];
           };
         };
+      };
+
+    local_router =
+      { lib, ... }:
+      {
+        virtualisation.vlans = [
+          10
+          20
+        ];
+
+        networking = {
+          useDHCP = false;
+          firewall.enable = false;
+
+          interfaces."eth1" = {
+            ipv4.addresses = lib.mkForce [
+              {
+                address = "192.168.10.1";
+                prefixLength = 24;
+              }
+            ];
+            ipv6.addresses = lib.mkForce [
+              {
+                address = "2001:db8:10::1";
+                prefixLength = 64;
+              }
+            ];
+          };
 
-      local_router =
-        { pkgs, lib, ... }:
-        {
-          virtualisation.vlans = [
-            10
-            20
-          ];
-
-          networking = {
-            useDHCP = false;
-            firewall.enable = false;
-
-            interfaces."eth1" = {
-              ipv4.addresses = lib.mkForce [
-                {
-                  address = "192.168.10.1";
-                  prefixLength = 24;
-                }
-              ];
-              ipv6.addresses = lib.mkForce [
-                {
-                  address = "2001:db8:10::1";
-                  prefixLength = 64;
-                }
-              ];
-            };
-
-            interfaces."eth2" = {
-              ipv4.addresses = lib.mkForce [
-                {
-                  address = "192.168.20.1";
-                  prefixLength = 24;
-                }
-              ];
-              ipv6.addresses = lib.mkForce [
-                {
-                  address = "2001:db8:20::1";
-                  prefixLength = 64;
-                }
-              ];
-            };
+          interfaces."eth2" = {
+            ipv4.addresses = lib.mkForce [
+              {
+                address = "192.168.20.1";
+                prefixLength = 24;
+              }
+            ];
+            ipv6.addresses = lib.mkForce [
+              {
+                address = "2001:db8:20::1";
+                prefixLength = 64;
+              }
+            ];
           };
+        };
 
-          services.babeld = {
-            enable = true;
-            interfaces.eth2 = {
-              hello-interval = 1;
-              type = "wired";
-            };
-            extraConfig = ''
-              local-port-readwrite 33123
+        services.babeld = {
+          enable = true;
+          interfaces.eth2 = {
+            hello-interval = 1;
+            type = "wired";
+          };
+          extraConfig = ''
+            local-port-readwrite 33123
 
-              import-table 254 # main
-              export-table 254 # main
+            import-table 254 # main
+            export-table 254 # main
 
-              in ip 192.168.10.0/24 deny
-              in ip 192.168.20.0/24 deny
-              in ip 2001:db8:10::/64 deny
-              in ip 2001:db8:20::/64 deny
+            in ip 192.168.10.0/24 deny
+            in ip 192.168.20.0/24 deny
+            in ip 2001:db8:10::/64 deny
+            in ip 2001:db8:20::/64 deny
 
-              in ip 192.168.30.0/24 allow
-              in ip 2001:db8:30::/64 allow
+            in ip 192.168.30.0/24 allow
+            in ip 2001:db8:30::/64 allow
 
-              in deny
+            in deny
 
-              redistribute local proto 2
-              redistribute local deny
-            '';
-          };
+            redistribute local proto 2
+            redistribute local deny
+          '';
         };
-      remote_router =
-        { pkgs, lib, ... }:
-        {
-          virtualisation.vlans = [
-            20
-            30
-          ];
-
-          networking = {
-            useDHCP = false;
-            firewall.enable = false;
-
-            interfaces."eth1" = {
-              ipv4.addresses = lib.mkForce [
-                {
-                  address = "192.168.20.2";
-                  prefixLength = 24;
-                }
-              ];
-              ipv6.addresses = lib.mkForce [
-                {
-                  address = "2001:db8:20::2";
-                  prefixLength = 64;
-                }
-              ];
-            };
-
-            interfaces."eth2" = {
-              ipv4.addresses = lib.mkForce [
-                {
-                  address = "192.168.30.1";
-                  prefixLength = 24;
-                }
-              ];
-              ipv6.addresses = lib.mkForce [
-                {
-                  address = "2001:db8:30::1";
-                  prefixLength = 64;
-                }
-              ];
-            };
+      };
+    remote_router =
+      { lib, ... }:
+      {
+        virtualisation.vlans = [
+          20
+          30
+        ];
+
+        networking = {
+          useDHCP = false;
+          firewall.enable = false;
+
+          interfaces."eth1" = {
+            ipv4.addresses = lib.mkForce [
+              {
+                address = "192.168.20.2";
+                prefixLength = 24;
+              }
+            ];
+            ipv6.addresses = lib.mkForce [
+              {
+                address = "2001:db8:20::2";
+                prefixLength = 64;
+              }
+            ];
           };
 
-          services.babeld = {
-            enable = true;
-            interfaces.eth1 = {
-              hello-interval = 1;
-              type = "wired";
-            };
-            extraConfig = ''
-              local-port-readwrite 33123
+          interfaces."eth2" = {
+            ipv4.addresses = lib.mkForce [
+              {
+                address = "192.168.30.1";
+                prefixLength = 24;
+              }
+            ];
+            ipv6.addresses = lib.mkForce [
+              {
+                address = "2001:db8:30::1";
+                prefixLength = 64;
+              }
+            ];
+          };
+        };
 
-              import-table 254 # main
-              export-table 254 # main
+        services.babeld = {
+          enable = true;
+          interfaces.eth1 = {
+            hello-interval = 1;
+            type = "wired";
+          };
+          extraConfig = ''
+            local-port-readwrite 33123
 
-              in ip 192.168.20.0/24 deny
-              in ip 192.168.30.0/24 deny
-              in ip 2001:db8:20::/64 deny
-              in ip 2001:db8:30::/64 deny
+            import-table 254 # main
+            export-table 254 # main
 
-              in ip 192.168.10.0/24 allow
-              in ip 2001:db8:10::/64 allow
+            in ip 192.168.20.0/24 deny
+            in ip 192.168.30.0/24 deny
+            in ip 2001:db8:20::/64 deny
+            in ip 2001:db8:30::/64 deny
 
-              in deny
+            in ip 192.168.10.0/24 allow
+            in ip 2001:db8:10::/64 allow
 
-              redistribute local proto 2
-              redistribute local deny
-            '';
-          };
+            in deny
 
+            redistribute local proto 2
+            redistribute local deny
+          '';
         };
-    };
 
-    testScript = ''
-      start_all()
+      };
+  };
+
+  testScript = ''
+    start_all()
 
-      local_router.wait_for_unit("babeld.service")
-      remote_router.wait_for_unit("babeld.service")
+    local_router.wait_for_unit("babeld.service")
+    remote_router.wait_for_unit("babeld.service")
 
-      local_router.wait_until_succeeds("ip route get 192.168.30.1")
-      local_router.wait_until_succeeds("ip route get 2001:db8:30::1")
+    local_router.wait_until_succeeds("ip route get 192.168.30.1")
+    local_router.wait_until_succeeds("ip route get 2001:db8:30::1")
 
-      remote_router.wait_until_succeeds("ip route get 192.168.10.1")
-      remote_router.wait_until_succeeds("ip route get 2001:db8:10::1")
+    remote_router.wait_until_succeeds("ip route get 192.168.10.1")
+    remote_router.wait_until_succeeds("ip route get 2001:db8:10::1")
 
-      client.succeed("ping -c1 192.168.30.1")
-      client.succeed("ping -c1 2001:db8:30::1")
+    client.succeed("ping -c1 192.168.30.1")
+    client.succeed("ping -c1 2001:db8:30::1")
 
-      remote_router.succeed("ping -c1 192.168.10.2")
-      remote_router.succeed("ping -c1 2001:db8:10::2")
-    '';
-  }
-)
+    remote_router.succeed("ping -c1 192.168.10.2")
+    remote_router.succeed("ping -c1 2001:db8:10::2")
+  '';
+}
