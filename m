From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] nixos/services.brltty: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:46 +0000
Message-ID: <335603.patch.3822e798f8bd@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/3822e798f8bdd01f37dff74c852a34a146b4ac00
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/brltty.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/hardware/brltty.nix b/nixos/modules/services/hardware/brltty.nix
index bdec5d79be96..c4ded927345d 100644
--- a/nixos/modules/services/hardware/brltty.nix
+++ b/nixos/modules/services/hardware/brltty.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.brltty;
 
@@ -22,15 +19,15 @@ in {
 
   options = {
 
-    services.brltty.enable = mkOption {
-      type = types.bool;
+    services.brltty.enable = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = "Whether to enable the BRLTTY daemon.";
     };
 
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     users.users.brltty = {
       description = "BRLTTY daemon user";
       group = "brltty";
