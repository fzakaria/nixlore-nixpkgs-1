From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos: Add networking.interfaces.<name>.ipv4.addresses.*.peer.
Date: Sat, 29 Mar 2025 21:37:11 +0000
Message-ID: <394437.patch.6b5044ec6ed1@nixpkgs.nixlore.dev>
In-Reply-To: <394437@nixpkgs.nixlore.dev>
References: <394437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394437/commits/6b5044ec6ed117b24e71c3cfded5e83a8194dc33
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivation: https://github.com/NixOS/nixops/pull/1032#issuecomment-2763497444
---
 nixos/modules/tasks/network-interfaces-scripted.nix |  6 ++++--
 nixos/modules/tasks/network-interfaces-systemd.nix  |  1 +
 nixos/modules/tasks/network-interfaces.nix          | 11 +++++++++++
 nixos/tests/networking/networkd-and-scripted.nix    |  9 +++++++++
 4 files changed, 25 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index c3323b45228d..1d19e8573337 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -200,14 +200,16 @@ let
                 ${flip concatMapStrings ips (ip:
                   let
                     cidr = "${ip.address}/${toString ip.prefixLength}";
+                    optionalPeer = lib.optionalString (ip.peer != null) (" " + ''peer "${ip.peer}"'');
+                    optionalPeerForEcho = lib.optionalString (ip.peer != null) (" " + ''peer \"${ip.peer}\"'');
                   in
                   ''
                     echo "${cidr}" >> $state
                     echo -n "adding address ${cidr}... "
-                    if out=$(ip addr replace "${cidr}" dev "${i.name}" 2>&1); then
+                    if out=$(ip addr replace "${cidr}"${optionalPeer} dev "${i.name}" 2>&1); then
                       echo "done"
                     else
-                      echo "'ip addr replace \"${cidr}\" dev \"${i.name}\"' failed: $out"
+                      echo "'ip addr replace \"${cidr}\"${optionalPeerForEcho} dev \"${i.name}\"' failed: $out"
                       exit 1
                     fi
                   ''
diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
index 8413983ae83c..f08e35ab61fa 100644
--- a/nixos/modules/tasks/network-interfaces-systemd.nix
+++ b/nixos/modules/tasks/network-interfaces-systemd.nix
@@ -96,6 +96,7 @@ let
         );
         addresses = forEach (interfaceIps i) (ip: {
           Address = "${ip.address}/${toString ip.prefixLength}";
+          Peer = mkIf (ip.peer != null) ip.peer;
         });
         routes = forEach (interfaceRoutes i) (
           route:
diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 895099052efb..0ee56a2b693c 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -72,6 +72,17 @@ let
             bits in the prefix (`${if v == 4 then "24" else "64"}`).
           '';
         };
+
+        peer = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          description = ''
+            IPv${toString v} address of the remote endpoint for a
+            `pointopoint` connection (Linux `IFF_POINTOPOINT`;
+            note it's `pointopoint`, not `pointtopoint`).
+            See e.g. `man ip address` section `peer`.
+          '';
+        };
       };
     };
 
diff --git a/nixos/tests/networking/networkd-and-scripted.nix b/nixos/tests/networking/networkd-and-scripted.nix
index f2211738db2b..3cfa9abcd33f 100644
--- a/nixos/tests/networking/networkd-and-scripted.nix
+++ b/nixos/tests/networking/networkd-and-scripted.nix
@@ -983,6 +983,11 @@ let
               address = "192.168.1.2";
               prefixLength = 24;
             }
+            {
+              address = "192.168.2.2";
+              prefixLength = 32;
+              peer = "192.168.2.1";
+            }
           ];
           ipv6.addresses = [
             {
@@ -1066,6 +1071,10 @@ let
                   ipv6Table, targetIPv6Table
               )
 
+              ipv4Addrs = machine.succeed("ip -4 address list dev eth0")
+              expected_substring = "inet 192.168.2.2 peer 192.168.2.1/32 scope global eth0"
+              assert expected_substring in ipv4Addrs, f"'{expected_substring}' is missing in output:\n{ipv4Addrs}"
+
         ''
         + lib.optionalString (!networkd) ''
           with subtest("test clean-up of the tables"):
