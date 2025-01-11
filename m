From: "oddlama" <oddlama@oddlama.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hostapd: enable dynamic_vlan automatically if necessary
Date: Sat, 11 Jan 2025 23:47:31 +0000
Message-ID: <373064.patch.94abe8b172b6@nixpkgs.nixlore.dev>
In-Reply-To: <373064@nixpkgs.nixlore.dev>
References: <373064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373064/commits/94abe8b172b64643d4655c9ebca4777142bc7b9d
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/hostapd.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
index 8635dea738ce..f421a0a5b009 100644
--- a/nixos/modules/services/networking/hostapd.nix
+++ b/nixos/modules/services/networking/hostapd.nix
@@ -8,6 +8,7 @@
 let
   inherit
     (lib)
+    any
     attrNames
     attrValues
     concatLists
@@ -781,7 +782,8 @@ in {
                         that any client can use.
 
                         An optional key identifier can be added by prefixing the line with `keyid=<keyid_string>`
-                        An optional VLAN ID can be specified by prefixing the line with `vlanid=<VLAN ID>`.
+                        An optional VLAN ID can be specified by prefixing the line with `vlanid=<VLAN ID>`,
+                        this requires you to also set `settings.dynamic_vlan = 1`.
                         An optional WPS tag can be added by prefixing the line with `wps=<0/1>` (default: 0).
                         Any matching entry with that tag will be used when generating a PSK for a WPS Enrollee
                         instead of generating a new random per-Enrollee PSK.
@@ -932,6 +934,11 @@ in {
                     wmm_enabled = mkDefault true;
                     ap_isolate = bssCfg.apIsolate;
 
+                    # Enable dynamic_vlan which is required when using the |vlanid= selector in sae_passwords.
+                    # Not doing so does NOT result in any error but instead silently fails without any logs tracing back to this.
+                    # Authentication of clients just fails with a misleading message "bad password" as soon as at least two |vlanid= selectors are present.
+                    dynamic_vlan = mkIf (any (entry: entry.vlanid != null) bssCfg.authentication.saePasswords) 1;
+
                     sae_password = flip map bssCfg.authentication.saePasswords (
                       entry:
                         entry.password
