From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] nixos/services.psd: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:21 +0000
Message-ID: <335603.patch.5ee287118fc9@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/5ee287118fc9c9a1e92d9f7831f2b14833b4a70a
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/desktops/profile-sync-daemon.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/desktops/profile-sync-daemon.nix b/nixos/modules/services/desktops/profile-sync-daemon.nix
index 6206295272fc..48b29a59135c 100644
--- a/nixos/modules/services/desktops/profile-sync-daemon.nix
+++ b/nixos/modules/services/desktops/profile-sync-daemon.nix
@@ -1,19 +1,16 @@
 { config, pkgs, lib, ... }:
-
-with lib;
-
 let
   cfg = config.services.psd;
 in {
-  options.services.psd = with types; {
-    enable = mkOption {
+  options.services.psd = with lib.types; {
+    enable = lib.mkOption {
       type = bool;
       default = false;
       description = ''
         Whether to enable the Profile Sync daemon.
       '';
     };
-    resyncTimer = mkOption {
+    resyncTimer = lib.mkOption {
       type = str;
       default = "1h";
       example = "1h 30min";
@@ -27,7 +24,7 @@ in {
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd = {
       user = {
         services = {
