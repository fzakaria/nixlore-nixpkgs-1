From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/44] nixos/services.malcontent: remove `with lib;`
Date: Sun, 18 Aug 2024 17:18:27 +0000
Message-ID: <335647.patch.e323870fc81d@nixpkgs.nixlore.dev>
In-Reply-To: <335647@nixpkgs.nixlore.dev>
References: <335647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335647/commits/e323870fc81d76bcccaba1aa79dfa30cd1146da6
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/malcontent.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/desktops/malcontent.nix b/nixos/modules/services/desktops/malcontent.nix
index 1fbeb17e6aeb..fedd84549671 100644
--- a/nixos/modules/services/desktops/malcontent.nix
+++ b/nixos/modules/services/desktops/malcontent.nix
@@ -1,9 +1,5 @@
 # Malcontent daemon.
-
 { config, lib, pkgs, ... }:
-
-with lib;
-
 {
 
   ###### interface
@@ -12,7 +8,7 @@ with lib;
 
     services.malcontent = {
 
-      enable = mkEnableOption "Malcontent, parental control support for applications";
+      enable = lib.mkEnableOption "Malcontent, parental control support for applications";
 
     };
 
@@ -21,7 +17,7 @@ with lib;
 
   ###### implementation
 
-  config = mkIf config.services.malcontent.enable {
+  config = lib.mkIf config.services.malcontent.enable {
 
     environment.systemPackages = with pkgs; [
       malcontent
