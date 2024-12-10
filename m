From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wireguard-networkd: only enable by default on 25.05 or later
Date: Tue, 10 Dec 2024 13:15:19 +0000
Message-ID: <363913.patch.d80dcf551ff8@nixpkgs.nixlore.dev>
In-Reply-To: <363913@nixpkgs.nixlore.dev>
References: <363913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363913/commits/d80dcf551ff8e8e2976cb0ec3af88d561b280baf
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/doc/manual/release-notes/rl-2505.section.md        | 2 +-
 nixos/modules/services/networking/wireguard-networkd.nix | 8 +++++---
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index f3a58367e055..c310e9064311 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -111,7 +111,7 @@
 
 - Cinnamon has been updated to 6.4.
 
-- `networking.wireguard` now has an optional networkd backend. It is enabled by default when `networking.useNetworkd` is enabled, and it can be enabled alongside scripted networking with `networking.wireguard.useNetworkd`. Some `networking.wireguard` options have slightly different behavior with the networkd and script-based backends, documented in each option. Before upgrading, make sure the `privateKeyFile` and `presharedKeyFile` paths are readable by the `systemd-network` user if using the networkd backend.
+- `networking.wireguard` now has an optional networkd backend. It is enabled by default when `networking.useNetworkd` is enabled on systems with state versions 25.05 and later, and it can be enabled alongside scripted networking with `networking.wireguard.useNetworkd`. Some `networking.wireguard` options have slightly different behavior with the networkd and script-based backends, documented in each option. Before upgrading, make sure the `privateKeyFile` and `presharedKeyFile` paths are readable by the `systemd-network` user if using the networkd backend.
 
 - `services.avahi.ipv6` now defaults to true.
 
diff --git a/nixos/modules/services/networking/wireguard-networkd.nix b/nixos/modules/services/networking/wireguard-networkd.nix
index 711f6e6808c2..6b84cac2d828 100644
--- a/nixos/modules/services/networking/wireguard-networkd.nix
+++ b/nixos/modules/services/networking/wireguard-networkd.nix
@@ -17,7 +17,7 @@ let
   inherit (lib.lists) concatMap concatLists;
   inherit (lib.modules) mkIf;
   inherit (lib.options) literalExpression mkOption;
-  inherit (lib.strings) hasInfix;
+  inherit (lib.strings) hasInfix versionAtLeast;
   inherit (lib.trivial) flip;
 
   removeNulls = filterAttrs (_: v: v != null);
@@ -96,8 +96,10 @@ in
 
   options.networking.wireguard = {
     useNetworkd = mkOption {
-      default = config.networking.useNetworkd;
-      defaultText = literalExpression "config.networking.useNetworkd";
+      default = config.networking.useNetworkd && (versionAtLeast config.system.stateVersion "25.05");
+      defaultText = literalExpression ''
+        config.networking.useNetworkd && (lib.versionAtLeast config.system.stateVersion "25.05")
+      '';
       type = types.bool;
       description = ''
         Whether to use networkd as the network configuration backend for
