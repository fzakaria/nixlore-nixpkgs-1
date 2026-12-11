From: "Guillaume Fournier" <me@guif.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wg-quick: keep configFile copy in RuntimeDirectory
Date: Fri, 11 Dec 2026 14:29:14 +0000
Message-ID: <600837.patch.3910023e784d@nixpkgs.nixlore.dev>
In-Reply-To: <600837@nixpkgs.nixlore.dev>
References: <600837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600837/commits/3910023e784da49b693ae5ec15b959033981590c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The copy of configFile lived in the unit's PrivateTmp, where the default
10d tmpfiles rule for /tmp ages it out. After 10 days of uptime preStop
can no longer run `wg-quick down`, the interface stays up and every
later start fails with "already exists".

Store the copy in RuntimeDirectory instead, which tmpfiles does not age
and which exists exactly as long as the unit is active.

Fixes #584414

(cherry picked from commit 9bd03b5a4f9be44ff1049d6e70f32e0700b618f5)
---
 nixos/modules/services/networking/wg-quick.nix |  7 ++++---
 nixos/tests/wireguard/wg-quick.nix             | 17 +++++++++++++++++
 2 files changed, 21 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/wg-quick.nix b/nixos/modules/services/networking/wg-quick.nix
index 66c77c32f2ca..945f061df6cd 100644
--- a/nixos/modules/services/networking/wg-quick.nix
+++ b/nixos/modules/services/networking/wg-quick.nix
@@ -362,8 +362,8 @@ let
       };
       configPath =
         if values.configFile != null then
-          # This uses bind-mounted private tmp folder (/tmp/systemd-private-***)
-          "/tmp/${name}.conf"
+          # Not /tmp: tmpfiles ages it out after 10 days and preStop then fails (#584414)
+          "/run/wg-quick-${name}/${name}.conf"
         else
           "${configDir}/${name}.conf";
     in
@@ -401,7 +401,8 @@ let
 
       serviceConfig = {
         # Used to privately store renamed copies of external config files during activation
-        PrivateTmp = true;
+        RuntimeDirectory = "wg-quick-${name}";
+        RuntimeDirectoryMode = "0700";
       };
 
       preStop = ''
diff --git a/nixos/tests/wireguard/wg-quick.nix b/nixos/tests/wireguard/wg-quick.nix
index 6a5969c7d216..560e0bfda5d4 100644
--- a/nixos/tests/wireguard/wg-quick.nix
+++ b/nixos/tests/wireguard/wg-quick.nix
@@ -51,6 +51,14 @@ in
             "wg0"
           ];
         };
+
+        networking.wg-quick.interfaces.wg1.configFile = toString (
+          builtins.toFile "wg1.conf" ''
+            [Interface]
+            PrivateKey = ${wg-snakeoil-keys.peer0.privateKey}
+            Address = 10.23.43.1/32
+          ''
+        );
       };
     };
 
@@ -97,5 +105,14 @@ in
 
     peer1.succeed("ping -c5 fc00::1")
     peer1.succeed("ping -c5 10.23.42.1")
+
+    with subtest("configFile interface stops after /tmp cleanup (#584414)"):
+        peer0.wait_for_unit("wg-quick-wg1.service")
+        # emulate the 10d tmpfiles aging of /tmp
+        peer0.succeed("rm -f /tmp/systemd-private-*-wg-quick-wg1.service-*/tmp/wg1.conf")
+        peer0.succeed("systemctl stop wg-quick-wg1.service")
+        peer0.fail("ip link show wg1")
+        peer0.succeed("systemctl start wg-quick-wg1.service")
+        peer0.succeed("ip link show wg1")
   '';
 }
