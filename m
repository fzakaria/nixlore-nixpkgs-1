From: "njwhite" <n.j.white@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Make Management Frame Encryption Configurable
Date: Sun, 31 Dec 2023 23:07:39 +0000
Message-ID: <277984.patch.dbc77fd1d0d6@nixpkgs.nixlore.dev>
In-Reply-To: <277984@nixpkgs.nixlore.dev>
References: <277984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277984/commits/dbc77fd1d0d678b26785dfc8a4fdc1344f4ff026
X-GitHub-Login: njwhite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/hostapd.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
index 5bd8e1d4d7a0..511d6cfeafa8 100644
--- a/nixos/modules/services/networking/hostapd.nix
+++ b/nixos/modules/services/networking/hostapd.nix
@@ -639,6 +639,14 @@ in {
                     '';
                   };
 
+                  encryptManagementFrames = mkOption {
+                    default = true;
+                    type = types.bool;
+                    description = mdDoc ''
+                      Encrypt management frames to protect against deauthentication and similar attacks.
+                    '';
+                  };
+
                   settings = mkOption {
                     default = {};
                     example = { multi_ap = true; };
@@ -922,11 +930,6 @@ in {
 
                     ignore_broadcast_ssid = bssCfg.ignoreBroadcastSsid;
 
-                    # IEEE 802.11i (authentication) related configuration
-                    # Encrypt management frames to protect against deauthentication and similar attacks
-                    ieee80211w = mkDefault 1;
-                    sae_require_mfp = mkDefault 1;
-
                     # Only allow WPA by default and disable insecure WEP
                     auth_algs = mkDefault 1;
                     # Always enable QoS, which is required for 802.11n and above
@@ -943,6 +946,9 @@ in {
                     );
                   } // optionalAttrs (bssCfg.bssid != null) {
                     bssid = bssCfg.bssid;
+                  } // optionalAttrs bssCfg.encryptManagementFrames {
+                    ieee80211w = mkDefault 1;
+                    sae_require_mfp = mkDefault 1;
                   } // optionalAttrs (bssCfg.macAllow != [] || bssCfg.macAllowFile != null || bssCfg.authentication.saeAddToMacAllow) {
                     accept_mac_file = "/run/hostapd/${bssCfg._module.args.name}.mac.allow";
                   } // optionalAttrs (bssCfg.macDeny != [] || bssCfg.macDenyFile != null) {
