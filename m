From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/47] nixos/services.gpm: remove `with lib;`
Date: Sun, 29 Dec 2024 20:55:16 +0000
Message-ID: <369234.patch.79af4bd750b7@nixpkgs.nixlore.dev>
In-Reply-To: <369234@nixpkgs.nixlore.dev>
References: <369234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369234/commits/79af4bd750b70ca4bbbe130f3f5ebdcae1d84f64
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/ttys/gpm.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/ttys/gpm.nix b/nixos/modules/services/ttys/gpm.nix
index 3651da731a3d..f245193a1ff6 100644
--- a/nixos/modules/services/ttys/gpm.nix
+++ b/nixos/modules/services/ttys/gpm.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
 
   cfg = config.services.gpm;
@@ -21,8 +18,8 @@ in
 
     services.gpm = {
 
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to enable GPM, the General Purpose Mouse daemon,
@@ -30,8 +27,8 @@ in
         '';
       };
 
-      protocol = mkOption {
-        type = types.str;
+      protocol = lib.mkOption {
+        type = lib.types.str;
         default = "ps/2";
         description = "Mouse protocol to use.";
       };
@@ -42,7 +39,7 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     systemd.services.gpm = {
       description = "Console Mouse Daemon";
