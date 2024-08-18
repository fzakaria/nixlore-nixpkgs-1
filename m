From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] nixos/services.auto-cpufreq: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:44 +0000
Message-ID: <335603.patch.efcfb7ec52b2@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/efcfb7ec52b250a2c6451d4d8e22d095cc783a4e
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/auto-cpufreq.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/hardware/auto-cpufreq.nix b/nixos/modules/services/hardware/auto-cpufreq.nix
index f61fa38be175..ed24c656c543 100644
--- a/nixos/modules/services/hardware/auto-cpufreq.nix
+++ b/nixos/modules/services/hardware/auto-cpufreq.nix
@@ -1,5 +1,4 @@
 { config, lib, pkgs, ... }:
-with lib;
 let
   cfg = config.services.auto-cpufreq;
   cfgFilename = "auto-cpufreq.conf";
@@ -9,9 +8,9 @@ let
 in {
   options = {
     services.auto-cpufreq = {
-      enable = mkEnableOption "auto-cpufreq daemon";
+      enable = lib.mkEnableOption "auto-cpufreq daemon";
 
-      settings = mkOption {
+      settings = lib.mkOption {
         description = ''
           Configuration for `auto-cpufreq`.
 
@@ -19,12 +18,12 @@ in {
           '';
 
         default = {};
-        type = types.submodule { freeformType = format.type; };
+        type = lib.types.submodule { freeformType = format.type; };
       };
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     environment.systemPackages = [ pkgs.auto-cpufreq ];
 
     systemd = {
