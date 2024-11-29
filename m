From: "Rien Maertens" <rien.maertens@posteo.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networking: add option neededForBoot
Date: Fri, 29 Nov 2024 09:55:28 +0000
Message-ID: <360092.patch.073058a7b821@nixpkgs.nixlore.dev>
In-Reply-To: <360092@nixpkgs.nixlore.dev>
References: <360092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360092/commits/073058a7b8213e486e087ac23bb9da4f9422f771
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds an option neededForBoot which is default set to true (old
behavior). If set to false, the network-address-${device} service
doesn't set wanted-by and will not block booting if the
device is not present.

Fixes #154737
Related to #155017

Co-authored-by: Rien Maertens <rien.maertens@oosteo.be>
Co-authored-by: rnhmjoj <rnhmjoj@inventati.org>
---
 nixos/modules/tasks/network-interfaces-scripted.nix | 2 +-
 nixos/modules/tasks/network-interfaces.nix          | 9 +++++++++
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index 83c0dc27885e..27f9d3941af8 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -174,7 +174,7 @@ let
           in
           nameValuePair "network-addresses-${i.name}"
           { description = "Address configuration of ${i.name}";
-            wantedBy = [
+            wantedBy = mkIf i.neededForBoot [
               "network-setup.service"
               "network.target"
             ];
diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index c9ea31a85bee..e5e8465ad48b 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -348,6 +348,15 @@ let
           '';
         };
       };
+
+      neededForBoot = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Whether to depend on the presence of this device on boot.
+          Set this to <literal>false</literal> if this is a pluggable ethernet device (like an Ethernet USB dongle).
+        '';
+      };
     };
 
     config = {
