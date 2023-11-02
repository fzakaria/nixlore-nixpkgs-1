From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] nixos/networkd: enable by default
Date: Thu, 02 Nov 2023 07:58:50 +0000
Message-ID: <264967.patch.7412c1eeaf86@nixpkgs.nixlore.dev>
In-Reply-To: <264967@nixpkgs.nixlore.dev>
References: <264967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264967/commits/7412c1eeaf86982a73cf2e65ffce94821acfde6e
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/network-interfaces.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 7e3e24c727b2..b8f5cd3a4e30 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -1305,12 +1305,14 @@ in
     };
 
     networking.useNetworkd = mkOption {
-      default = false;
+      default = true;
       type = types.bool;
       description = ''
-        Whether we should use networkd as the network configuration backend or
-        the legacy script based system. Note that this option is experimental,
-        enable at your own risk.
+        Whether to use systemd-networkd to manage network interface
+        configuration. networkd provides more declarative, versatile
+        and reliable network configuration than the legacy scripted
+        networking setup, but may require config changes when
+        upgrading.
       '';
     };
 
