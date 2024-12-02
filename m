From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/48] nixos/services.rdnssd: remove `with lib;`
Date: Mon, 02 Dec 2024 23:48:42 +0000
Message-ID: <361257.patch.8836a5079e79@nixpkgs.nixlore.dev>
In-Reply-To: <361257@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257/commits/8836a5079e79bbf88f85fb3b624fd61424827dde
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/rdnssd.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/networking/rdnssd.nix b/nixos/modules/services/networking/rdnssd.nix
index 726ba409a81a..bea7daef7d27 100644
--- a/nixos/modules/services/networking/rdnssd.nix
+++ b/nixos/modules/services/networking/rdnssd.nix
@@ -1,9 +1,6 @@
 # Module for rdnssd, a daemon that configures DNS servers in
 # /etc/resolv/conf from IPv6 RDNSS advertisements.
-
 { config, lib, pkgs, ... }:
-
-with lib;
 let
   mergeHook = pkgs.writeScript "rdnssd-merge-hook" ''
     #! ${pkgs.runtimeShell} -e
@@ -16,8 +13,8 @@ in
 
   options = {
 
-    services.rdnssd.enable = mkOption {
-      type = types.bool;
+    services.rdnssd.enable = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       #default = config.networking.enableIPv6;
       description = ''
@@ -33,7 +30,7 @@ in
 
   ###### implementation
 
-  config = mkIf config.services.rdnssd.enable {
+  config = lib.mkIf config.services.rdnssd.enable {
 
     assertions = [{
       assertion = config.networking.resolvconf.enable;
