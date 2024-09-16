From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networkd: allow strings for `addresses`
Date: Mon, 16 Sep 2024 13:35:29 +0000
Message-ID: <342307.patch.1967ca85780c@nixpkgs.nixlore.dev>
In-Reply-To: <342307@nixpkgs.nixlore.dev>
References: <342307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342307/commits/1967ca85780c08265c7beda4516cedb35aa6979f
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The difference between `address` and `addresses` is that the former adds
an `Address` key into the `[Network]` section whereas the latter creates
its own `[Address]` section. However, these are effectively equivalent
as far as systemd-networkd is concerned (from `systemd.network(5)`):

    This is a short-hand for an [Address] section only containing an
    Address key (see below).

I think it's pretty awkward that you have to remember which one to use.

This patch alters the type of `addresses` to allow both
`[Address]`-config encoded as Nix attribute-set and strings that will be
rendered to

    [Address]
    Address=...

As a result, the `address` option is obsolete, so I decided to deprecate
it.
---
 nixos/modules/system/boot/networkd.nix | 12 ++++++++----
 nixos/tests/systemd-networkd.nix       |  2 +-
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index e000d99cfb48..935a35a7f9c9 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -1945,7 +1945,7 @@ let
 
   };
 
-  networkOptions = commonNetworkOptions // {
+  networkOptions = { name, ... }: { options = commonNetworkOptions // {
 
     linkConfig = mkOption {
       default = {};
@@ -2470,6 +2470,7 @@ let
     address = mkOption {
       default = [ ];
       type = types.listOf types.str;
+      apply = warn "`systemd.network.networks.\"${name}\".address` is deprecated, use  `systemd.network.networks.\"${name}\".addresses` instead.";
       description = ''
         A list of addresses to be added to the network section of the
         unit.  See {manpage}`systemd.network(5)` for details.
@@ -2587,7 +2588,10 @@ let
     addresses = mkOption {
       default = [ ];
       example = [ { Address = "192.168.0.100/24"; } ];
-      type = types.listOf (mkSubsectionType "addressConfig" check.network.sectionAddress);
+      type = types.coercedTo
+        (types.listOf types.str)
+        (map (Address: { inherit Address; }))
+        (types.listOf (mkSubsectionType "addressConfig" check.network.sectionAddress));
       description = ''
         A list of address sections to be added to the unit.  See
         {manpage}`systemd.network(5)` for details.
@@ -2614,7 +2618,7 @@ let
       '';
     };
 
-  };
+  }; };
 
   networkConfig = { config, ... }: {
     config = {
@@ -2707,7 +2711,7 @@ let
     networks = mkOption {
       default = {};
       inherit visible;
-      type = with types; attrsOf (submodule [ { options = networkOptions; } networkConfig ]);
+      type = with types; attrsOf (submodule [ networkOptions networkConfig ]);
       description = "Definition of systemd networks.";
     };
 
diff --git a/nixos/tests/systemd-networkd.nix b/nixos/tests/systemd-networkd.nix
index a595fb9cba4a..4aac2d23cb2b 100644
--- a/nixos/tests/systemd-networkd.nix
+++ b/nixos/tests/systemd-networkd.nix
@@ -39,7 +39,7 @@ let generateNodeConf = { lib, pkgs, config, privk, pubk, peerId, nodeId, ...}: {
           };
           "90-wg0" = {
             matchConfig = { Name = "wg0"; };
-            address = [ "10.0.0.${nodeId}/32" ];
+            addresses = [ "10.0.0.${nodeId}/32" ];
             routes = [
               { Gateway = "10.0.0.${nodeId}"; Destination = "10.0.0.0/24"; }
               { Gateway = "10.0.0.${nodeId}"; Destination = "10.0.0.0/24"; Table = "custom"; }
