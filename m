From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/53] nixos/services.nixops-dns: remove `with lib;`
Date: Mon, 02 Dec 2024 23:41:42 +0000
Message-ID: <361256.patch.09ecf9b9f377@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/09ecf9b9f37702e8b730d450699b01cef3e50f4c
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/nixops-dns.nix        | 22 +++++++++----------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/networking/nixops-dns.nix b/nixos/modules/services/networking/nixops-dns.nix
index 55434c4fa53f..cf0de107e0cc 100644
--- a/nixos/modules/services/networking/nixops-dns.nix
+++ b/nixos/modules/services/networking/nixops-dns.nix
@@ -4,8 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
 let
   pkg = pkgs.nixops-dns;
   cfg = config.services.nixops-dns;
@@ -14,8 +12,8 @@ in
 {
   options = {
     services.nixops-dns = {
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to enable the nixops-dns resolution
@@ -23,8 +21,8 @@ in
         '';
       };
 
-      user = mkOption {
-        type = types.str;
+      user = lib.mkOption {
+        type = lib.types.str;
         description = ''
           The user the nixops-dns daemon should run as.
           This should be the user, which is also used for nixops and
@@ -32,8 +30,8 @@ in
         '';
       };
 
-      domain = mkOption {
-        type = types.str;
+      domain = lib.mkOption {
+        type = lib.types.str;
         description = ''
           Fake domain name to resolve to NixOps virtual machines.
 
@@ -42,8 +40,8 @@ in
         default = "ops";
       };
 
-      dnsmasq = mkOption {
-        type = types.bool;
+      dnsmasq = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           Enable dnsmasq forwarding to nixops-dns. This allows to use
@@ -55,7 +53,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.services.nixops-dns = {
       description = "nixops-dns: DNS server for resolving NixOps machines";
       wantedBy = [ "multi-user.target" ];
@@ -67,7 +65,7 @@ in
       };
     };
 
-    services.dnsmasq = mkIf cfg.dnsmasq {
+    services.dnsmasq = lib.mkIf cfg.dnsmasq {
       enable = true;
       resolveLocalQueries = true;
       servers = [
