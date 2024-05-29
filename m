From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/systemd-networkd-ipv6-prefix-delegation: set kea subnet id
Date: Wed, 29 May 2024 23:38:36 +0000
Message-ID: <315743.patch.bff993871e0b@nixpkgs.nixlore.dev>
In-Reply-To: <315743@nixpkgs.nixlore.dev>
References: <315743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315743/commits/bff993871e0b972294fe76a725ef8263fe33d072
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kea since version 2.6.0 requires it to be set.
---
 nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix b/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix
index 1e55341657bd..eb7aafdcbafd 100644
--- a/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix
+++ b/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix
@@ -66,6 +66,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
           settings = {
             interfaces-config.interfaces = [ "eth1" ];
             subnet6 = [ {
+              id = 1;
               interface = "eth1";
               subnet = "2001:DB8::/32";
               pd-pools = [ {
