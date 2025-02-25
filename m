From: "Egor Savkin" <es@m-labs.hk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] network: make network-setup service do not depend on udevd directly; fix typo with GRE tunnels
Date: Tue, 25 Feb 2025 09:29:03 +0000
Message-ID: <384965.patch.13bebbbe0249@nixpkgs.nixlore.dev>
In-Reply-To: <384965@nixpkgs.nixlore.dev>
References: <384965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384965/commits/13bebbbe0249fd5575022af83d1e56c8586e3f9e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, when doing nixos switch to major changes (typically when stdenv changes), udevd service gets loaded after addresses, which causes addresses service to wait indefinitely for the device and fail.

Signed-off-by: Egor Savkin <es@m-labs.hk>
(cherry picked from commit 201f27715e71d51df97569fcb3e224451a8ffb2a)
---
 nixos/modules/tasks/network-interfaces-scripted.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index 5043fc0ca670..9a80dceb8ef2 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -77,6 +77,7 @@ let
              (hasAttr dev cfg.macvlans) ||
              (hasAttr dev cfg.sits) ||
              (hasAttr dev cfg.vlans) ||
+             (hasAttr dev cfg.greTunnels) ||
              (hasAttr dev cfg.vswitches)
           then [ "${dev}-netdev.service" ]
           else optional (!config.boot.isContainer) (subsystemDevice dev);
@@ -94,7 +95,7 @@ let
         networkSetup = lib.mkIf needNetworkSetup
           { description = "Networking Setup";
 
-            after = [ "network-pre.target" "systemd-udevd.service" "systemd-sysctl.service" ];
+            after = [ "network-pre.target" ];
             before = [ "network.target" "shutdown.target" ];
             wants = [ "network.target" ];
             # exclude bridges from the partOf relationship to fix container networking bug #47210
