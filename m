From: "figboy9" <figboy9@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] make opening the firewall optional
Date: Sun, 28 Jul 2024 05:48:28 +0000
Message-ID: <330585.patch.0ea2046bc50a@nixpkgs.nixlore.dev>
In-Reply-To: <330585@nixpkgs.nixlore.dev>
References: <330585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330585/commits/0ea2046bc50aac2f4abf37952898e51392eb27c5
X-GitHub-Login: figboy9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/veilid.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/veilid.nix b/nixos/modules/services/networking/veilid.nix
index 9c8a9bd7a661..e5e32d78a245 100644
--- a/nixos/modules/services/networking/veilid.nix
+++ b/nixos/modules/services/networking/veilid.nix
@@ -8,11 +8,9 @@ let
   configFile = settingsFormat.generate "veilid.yaml" cfg.settings;
 in {
   config = mkIf cfg.enable {
-    networking = {
-      firewall = {
+    networking.firewall = mkIf cfg.openFirewall {
         allowedTCPPorts = [ 5150 ];
         allowedUDPPorts = [ 5150 ];
-      };
     };
 
     systemd.services.veilid = {
@@ -45,6 +43,11 @@ in {
 
   options.services.veilid = {
     enable = mkEnableOption "Veilid Headless Node";
+    openFirewall = mkOption {
+      default = false;
+      type = types.bool;
+      description = "Whether to open firewall on ports 5150/tcp, 5150/udp";
+    };
     settings = mkOption {
       description = ''
         Build veilid-server.conf with nix expression.
