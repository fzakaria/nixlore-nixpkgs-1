From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] nixos/services.neard: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:20 +0000
Message-ID: <335603.patch.6c702884e9b7@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/6c702884e9b7e9944f5111038183d17fe90b51b3
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/neard.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/desktops/neard.nix b/nixos/modules/services/desktops/neard.nix
index 5459d2e5a1e5..5d67adc09870 100644
--- a/nixos/modules/services/desktops/neard.nix
+++ b/nixos/modules/services/desktops/neard.nix
@@ -1,19 +1,16 @@
 # neard service.
 { config, lib, pkgs, ... }:
-
-with lib;
-
 {
   ###### interface
   options = {
     services.neard = {
-      enable = mkEnableOption "neard, an NFC daemon";
+      enable = lib.mkEnableOption "neard, an NFC daemon";
     };
   };
 
 
   ###### implementation
-  config = mkIf config.services.neard.enable {
+  config = lib.mkIf config.services.neard.enable {
     environment.systemPackages = [ pkgs.neard ];
 
     services.dbus.packages = [ pkgs.neard ];
