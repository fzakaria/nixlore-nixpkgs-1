From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] nixos/services.bamf: remove `with lib;`
Date: Sun, 18 Aug 2024 15:34:51 +0000
Message-ID: <335631.patch.9faf71229844@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/9faf71229844adea6b24613b27489d5ee1e1b68a
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/bamf.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/desktops/bamf.nix b/nixos/modules/services/desktops/bamf.nix
index 13de3a44328f..d9c46e94d9e0 100644
--- a/nixos/modules/services/desktops/bamf.nix
+++ b/nixos/modules/services/desktops/bamf.nix
@@ -1,25 +1,21 @@
 # Bamf
-
 { config, lib, pkgs, ... }:
-
-with lib;
-
 {
   meta = with lib; {
-    maintainers = with maintainers; [ ] ++ teams.pantheon.members;
+    maintainers = with lib.maintainers; [ ] ++ lib.teams.pantheon.members;
   };
 
   ###### interface
 
   options = {
     services.bamf = {
-      enable = mkEnableOption "bamf";
+      enable = lib.mkEnableOption "bamf";
     };
   };
 
   ###### implementation
 
-  config = mkIf config.services.bamf.enable {
+  config = lib.mkIf config.services.bamf.enable {
     services.dbus.packages = [ pkgs.bamf ];
 
     systemd.packages = [ pkgs.bamf ];
