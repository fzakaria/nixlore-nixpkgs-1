From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/56] nixos/services.atd: remove `with lib;`
Date: Tue, 27 Aug 2024 19:59:05 +0000
Message-ID: <337780.patch.36ddee3b3bc6@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/36ddee3b3bc6d8710852500bb40dcd98514ce5ed
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/scheduling/atd.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/scheduling/atd.nix b/nixos/modules/services/scheduling/atd.nix
index a135edf0c022..7ae8d8828a5f 100644
--- a/nixos/modules/services/scheduling/atd.nix
+++ b/nixos/modules/services/scheduling/atd.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
 
   cfg = config.services.atd;
@@ -21,16 +18,16 @@ in
 
   options = {
 
-    services.atd.enable = mkOption {
-      type = types.bool;
+    services.atd.enable = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Whether to enable the {command}`at` daemon, a command scheduler.
       '';
     };
 
-    services.atd.allowEveryone = mkOption {
-      type = types.bool;
+    services.atd.allowEveryone = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Whether to make {file}`/var/spool/at{jobs,spool}`
@@ -44,7 +41,7 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     # Not wrapping "batch" because it's a shell script (kernel drops perms
     # anyway) and it's patched to invoke the "at" setuid wrapper.
