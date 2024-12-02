From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/48] nixos/services.tinydns: remove `with lib;`
Date: Mon, 02 Dec 2024 23:49:18 +0000
Message-ID: <361257.patch.78f0e5ad21dc@nixpkgs.nixlore.dev>
In-Reply-To: <361257@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257/commits/78f0e5ad21dce59d56887f511e634f5a72d79076
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/tinydns.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/networking/tinydns.nix b/nixos/modules/services/networking/tinydns.nix
index 2c44ad49296d..8b5a15efcba0 100644
--- a/nixos/modules/services/networking/tinydns.nix
+++ b/nixos/modules/services/networking/tinydns.nix
@@ -1,27 +1,24 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 {
   ###### interface
 
   options = {
     services.tinydns = {
-      enable = mkOption {
+      enable = lib.mkOption {
         default = false;
-        type = types.bool;
+        type = lib.types.bool;
         description = "Whether to run the tinydns dns server";
       };
 
-      data = mkOption {
-        type = types.lines;
+      data = lib.mkOption {
+        type = lib.types.lines;
         default = "";
         description = "The DNS data to serve, in the format described by tinydns-data(8)";
       };
 
-      ip = mkOption {
+      ip = lib.mkOption {
         default = "0.0.0.0";
-        type = types.str;
+        type = lib.types.str;
         description = "IP address on which to listen for connections";
       };
     };
@@ -29,7 +26,7 @@ with lib;
 
   ###### implementation
 
-  config = mkIf config.services.tinydns.enable {
+  config = lib.mkIf config.services.tinydns.enable {
     environment.systemPackages = [ pkgs.djbdns ];
 
     users.users.tinydns = {
