From: "poscat" <poscat@poscat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networkd: add IPv6SendRA options added in systemd 255
Date: Tue, 20 Aug 2024 03:26:50 +0000
Message-ID: <335976.patch.712e03958520@nixpkgs.nixlore.dev>
In-Reply-To: <335976@nixpkgs.nixlore.dev>
References: <335976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335976/commits/712e039585209b13b878ec72573af766d81e5de2
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/networkd.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 43fa93aadf1c..e169b12f040c 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -1039,19 +1039,27 @@ let
           "Managed"
           "OtherInformation"
           "RouterLifetimeSec"
+          "RetransmitSec"
           "RouterPreference"
+          "HopLimit"
           "UplinkInterface"
           "EmitDNS"
           "DNS"
           "EmitDomains"
           "Domains"
           "DNSLifetimeSec"
+          "HomeAgent"
+          "HomeAgentLifetimeSec"
+          "HomeAgentPreference"
         ])
         (assertValueOneOf "Managed" boolValues)
         (assertValueOneOf "OtherInformation" boolValues)
         (assertValueOneOf "RouterPreference" ["high" "medium" "low" "normal" "default"])
+        (assertInt "HopLimit")
         (assertValueOneOf "EmitDNS" boolValues)
         (assertValueOneOf "EmitDomains" boolValues)
+        (assertValueOneOf "HomeAgent" boolValues)
+        (assertInt "HomeAgentPreference")
       ];
 
       sectionIPv6PREF64Prefix = checkUnitConfigWithLegacyKey "ipv6PREF64PrefixConfig" "IPv6PREF64Prefix" [
