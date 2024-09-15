From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networking.firewall: fix refactor regression
Date: Sun, 15 Sep 2024 22:15:23 +0000
Message-ID: <342159.patch.94c62f5036e7@nixpkgs.nixlore.dev>
In-Reply-To: <342159@nixpkgs.nixlore.dev>
References: <342159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342159/commits/94c62f5036e7744247309cf5a11847e1168ac289
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a regression that was introduced in #335631
---
 nixos/modules/services/networking/firewall.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
index 5021ef6f502a..27e17c464ba9 100644
--- a/nixos/modules/services/networking/firewall.nix
+++ b/nixos/modules/services/networking/firewall.nix
@@ -186,7 +186,7 @@ in
         '';
       };
 
-      lib.filterForward = lib.mkOption {
+      filterForward = lib.mkOption {
         type = lib.types.bool;
         default = false;
         description = ''
@@ -263,7 +263,7 @@ in
 
     assertions = [
       {
-        assertion = cfg.lib.filterForward -> config.networking.nftables.enable;
+        assertion = cfg.filterForward -> config.networking.nftables.enable;
         message = "filterForward only works with the nftables based firewall";
       }
       {
