From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] nixos/bird: add package option
Date: Thu, 13 Feb 2025 19:03:09 +0000
Message-ID: <381838.patch.2ff86554c583@nixpkgs.nixlore.dev>
In-Reply-To: <381838@nixpkgs.nixlore.dev>
References: <381838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381838/commits/2ff86554c583396d67abd319125f96e98450962b
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is done to allows to easier change which bird package should be used

(cherry picked from commit 7d67acbe4ae457d1c9fdc034982fdda548ca1782)
---
 nixos/modules/services/networking/bird.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/bird.nix b/nixos/modules/services/networking/bird.nix
index 4588e39ea37c..1c94add8a75c 100644
--- a/nixos/modules/services/networking/bird.nix
+++ b/nixos/modules/services/networking/bird.nix
@@ -26,6 +26,7 @@ in
   options = {
     services.bird2 = {
       enable = mkEnableOption "BIRD Internet Routing Daemon";
+      package = lib.mkPackageOption pkgs "bird2" { };
       config = mkOption {
         type = types.lines;
         description = ''
@@ -74,15 +75,16 @@ in
 
   ###### implementation
   config = mkIf cfg.enable {
-    environment.systemPackages = [ pkgs.bird ];
+    environment.systemPackages = [ cfg.package ];
 
     environment.etc."bird/bird2.conf".source = pkgs.writeTextFile {
       name = "bird2";
       text = cfg.config;
+      derivationArgs.nativeBuildInputs = lib.optional cfg.checkConfig cfg.package;
       checkPhase = optionalString cfg.checkConfig ''
         ln -s $out bird2.conf
         ${cfg.preCheckConfig}
-        ${pkgs.buildPackages.bird}/bin/bird -d -p -c bird2.conf
+        bird -d -p -c bird2.conf
       '';
     };
 
@@ -95,9 +97,9 @@ in
         Restart = "on-failure";
         User = "bird2";
         Group = "bird2";
-        ExecStart = "${pkgs.bird}/bin/bird -c /etc/bird/bird2.conf";
-        ExecReload = "${pkgs.bird}/bin/birdc configure";
-        ExecStop = "${pkgs.bird}/bin/birdc down";
+        ExecStart = "${lib.getExe' cfg.package "bird"} -c /etc/bird/bird2.conf";
+        ExecReload = "${lib.getExe' cfg.package "birdc"} configure";
+        ExecStop = "${lib.getExe' cfg.package "birdc"} down";
         RuntimeDirectory = "bird";
         CapabilityBoundingSet = caps;
         AmbientCapabilities = caps;
