From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/53] nixos/services.picosnitch: remove `with lib;`
Date: Mon, 02 Dec 2024 23:41:58 +0000
Message-ID: <361256.patch.766606d22c05@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/766606d22c05883163a59a1b6b48908b34551873
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/picosnitch.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/picosnitch.nix b/nixos/modules/services/networking/picosnitch.nix
index 841e05bdd62d..c98034704bc7 100644
--- a/nixos/modules/services/networking/picosnitch.nix
+++ b/nixos/modules/services/networking/picosnitch.nix
@@ -4,17 +4,14 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.picosnitch;
 in
 {
   options.services.picosnitch = {
-    enable = mkEnableOption "picosnitch daemon";
+    enable = lib.mkEnableOption "picosnitch daemon";
   };
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     environment.systemPackages = [ pkgs.picosnitch ];
     systemd.services.picosnitch = {
       description = "picosnitch";
