From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.containers-restart_networking: ensure eth1 has no ip addresses
Date: Tue, 26 Nov 2024 17:43:02 +0000
Message-ID: <359352.patch.5e4c8f1007f6@nixpkgs.nixlore.dev>
In-Reply-To: <359352@nixpkgs.nixlore.dev>
References: <359352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359352/commits/5e4c8f1007f6d61de917487f86d5e6cee4e1b51b
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/containers-restart_networking.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/tests/containers-restart_networking.nix b/nixos/tests/containers-restart_networking.nix
index 4a85bb3e648c..d0d77031ea4b 100644
--- a/nixos/tests/containers-restart_networking.nix
+++ b/nixos/tests/containers-restart_networking.nix
@@ -39,6 +39,11 @@ import ./make-test-python.nix (
           }
         ];
 
+        networking.interfaces.eth1 = {
+          ipv4.addresses = lib.mkForce [ ];
+          ipv6.addresses = lib.mkForce [ ];
+        };
+
         specialisation.eth1.configuration = {
           networking.bridges.br0.interfaces = [ "eth1" ];
           networking.interfaces = {
