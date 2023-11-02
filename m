From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] nixos/tests/nsd: fix build
Date: Thu, 02 Nov 2023 07:59:04 +0000
Message-ID: <264967.patch.166f2ed63a01@nixpkgs.nixlore.dev>
In-Reply-To: <264967@nixpkgs.nixlore.dev>
References: <264967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264967/commits/166f2ed63a01d70b08fc619133a8522b9b129bc0
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, `systemd-resolved(8)` doesn't permit querying for
single-label hostnames (i.e. root zones), so the test for a custom root
server requires `ResolveUnicastSingleLabel` in resolved to work.

Also, run a stub listener on `::1` for the IPv6 testcases.
---
 nixos/tests/nsd.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/tests/nsd.nix b/nixos/tests/nsd.nix
index eea5a82f6f92..2106a6fe9601 100644
--- a/nixos/tests/nsd.nix
+++ b/nixos/tests/nsd.nix
@@ -4,6 +4,10 @@ let
     networking.useDHCP = false;
     # for a host utility with IPv6 support
     environment.systemPackages = [ pkgs.bind ];
+    # allow querying for root zone
+    services.resolved.extraConfig = ''
+      ResolveUnicastSingleLabel=true
+    '';
   };
 in import ./make-test-python.nix ({ pkgs, ...} : {
   name = "nsd";
@@ -24,6 +28,9 @@ in import ./make-test-python.nix ({ pkgs, ...} : {
 
     clientv6 = { lib, nodes, ... }: {
       imports = [ common ];
+      services.resolved.extraConfig = ''
+        DNSStubListenerExtra=::1
+      '';
       networking.nameservers = lib.mkForce [
         (lib.head nodes.server.config.networking.interfaces.eth1.ipv6.addresses).address
       ];
