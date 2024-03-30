From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/partition-manager: remove with with lib, cleanup
Date: Sat, 30 Mar 2024 13:19:31 +0000
Message-ID: <300234.patch.26538d4700c6@nixpkgs.nixlore.dev>
In-Reply-To: <300234@nixpkgs.nixlore.dev>
References: <300234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300234/commits/26538d4700c60b9be5329859eae6e8a57e762f04
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/partition-manager.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/programs/partition-manager.nix b/nixos/modules/programs/partition-manager.nix
index cf0491ff028f..bb7c91c941e2 100644
--- a/nixos/modules/programs/partition-manager.nix
+++ b/nixos/modules/programs/partition-manager.nix
@@ -1,17 +1,13 @@
 { config, lib, pkgs, ... }:
 
-with lib;
-
 {
-  meta.maintainers = [ maintainers.oxalica ];
+  meta.maintainers = [ lib.maintainers.oxalica ];
 
-  ###### interface
   options = {
-    programs.partition-manager.enable = mkEnableOption (lib.mdDoc "KDE Partition Manager");
+    programs.partition-manager.enable = lib.mkEnableOption (lib.mdDoc "KDE Partition Manager");
   };
 
-  ###### implementation
-  config = mkIf config.programs.partition-manager.enable {
+  config = lib.mkIf config.programs.partition-manager.enable {
     services.dbus.packages = [ pkgs.libsForQt5.kpmcore ];
     # `kpmcore` need to be installed to pull in polkit actions.
     environment.systemPackages = [ pkgs.libsForQt5.kpmcore pkgs.libsForQt5.partitionmanager ];
