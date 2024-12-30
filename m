From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/50] nixos/services.urxvtd: remove `with lib;`
Date: Mon, 30 Dec 2024 15:16:11 +0000
Message-ID: <369419.patch.cfd241e856eb@nixpkgs.nixlore.dev>
In-Reply-To: <369419@nixpkgs.nixlore.dev>
References: <369419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369419/commits/cfd241e856eb25376ece04f94da0ed542c778165
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/urxvtd.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/x11/urxvtd.nix b/nixos/modules/services/x11/urxvtd.nix
index 5f8212a3c9ce..b015374bfd28 100644
--- a/nixos/modules/services/x11/urxvtd.nix
+++ b/nixos/modules/services/x11/urxvtd.nix
@@ -4,18 +4,14 @@
   pkgs,
   ...
 }:
-
 # maintainer: siddharthist
-
-with lib;
-
 let
   cfg = config.services.urxvtd;
 in
 {
   options.services.urxvtd = {
-    enable = mkOption {
-      type = types.bool;
+    enable = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Enable urxvtd, the urxvt terminal daemon. To use urxvtd, run
@@ -23,10 +19,10 @@ in
       '';
     };
 
-    package = mkPackageOption pkgs "rxvt-unicode" { };
+    package = lib.mkPackageOption pkgs "rxvt-unicode" { };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.user.services.urxvtd = {
       description = "urxvt terminal daemon";
       wantedBy = [ "graphical-session.target" ];
