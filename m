From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/bluetooth: use escapeSystemdExecArgs
Date: Thu, 30 Jan 2025 09:02:23 +0000
Message-ID: <377927.patch.58c1ab247b83@nixpkgs.nixlore.dev>
In-Reply-To: <377927@nixpkgs.nixlore.dev>
References: <377927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377927/commits/58c1ab247b838ab8053ded6fa5320f110634ff0e
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/bluetooth.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/hardware/bluetooth.nix b/nixos/modules/services/hardware/bluetooth.nix
index 531795767239..d8907d554d33 100644
--- a/nixos/modules/services/hardware/bluetooth.nix
+++ b/nixos/modules/services/hardware/bluetooth.nix
@@ -2,6 +2,7 @@
   config,
   lib,
   pkgs,
+  utils,
   ...
 }:
 let
@@ -16,7 +17,6 @@ let
     mkRenamedOptionModule
     mkRemovedOptionModule
     concatStringsSep
-    escapeShellArgs
     optional
     optionalAttrs
     recursiveUpdate
@@ -146,7 +146,7 @@ in
             serviceConfig = {
               ExecStart = [
                 ""
-                "${package}/libexec/bluetooth/bluetoothd ${escapeShellArgs args}"
+                "${package}/libexec/bluetooth/bluetoothd ${utils.escapeSystemdExecArgs args}"
               ];
               CapabilityBoundingSet = [
                 "CAP_NET_BIND_SERVICE" # sockets and tethering
