From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/53] nixos/services.oidentd: remove `with lib;`
Date: Mon, 02 Dec 2024 23:41:49 +0000
Message-ID: <361256.patch.c37b621ec458@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/c37b621ec458a982fc6e427d67b03577e9f4662f
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/oidentd.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/networking/oidentd.nix b/nixos/modules/services/networking/oidentd.nix
index 159da0913995..b8cad31a0654 100644
--- a/nixos/modules/services/networking/oidentd.nix
+++ b/nixos/modules/services/networking/oidentd.nix
@@ -4,18 +4,15 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 {
 
   ###### interface
 
   options = {
 
-    services.oidentd.enable = mkOption {
+    services.oidentd.enable = lib.mkOption {
       default = false;
-      type = types.bool;
+      type = lib.types.bool;
       description = ''
         Whether to enable ‘oidentd’, an implementation of the Ident
         protocol (RFC 1413).  It allows remote systems to identify the
@@ -27,7 +24,7 @@ with lib;
 
   ###### implementation
 
-  config = mkIf config.services.oidentd.enable {
+  config = lib.mkIf config.services.oidentd.enable {
     systemd.services.oidentd = {
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
