From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mosh: make package overridable
Date: Thu, 20 Feb 2025 12:49:51 +0000
Message-ID: <383643.patch.5148f9ff1e6c@nixpkgs.nixlore.dev>
In-Reply-To: <383643@nixpkgs.nixlore.dev>
References: <383643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383643/commits/5148f9ff1e6c0020a6d0df3d57a0b1b79d3b1fb7
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/mosh.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/mosh.nix b/nixos/modules/programs/mosh.nix
index 44d990c3a597..dfde668f59ac 100644
--- a/nixos/modules/programs/mosh.nix
+++ b/nixos/modules/programs/mosh.nix
@@ -13,6 +13,7 @@ in
 {
   options.programs.mosh = {
     enable = lib.mkEnableOption "mosh";
+    package = lib.mkPackageOption pkgs "mosh" { };
     openFirewall = lib.mkEnableOption "" // {
       description = "Whether to automatically open the necessary ports in the firewall.";
       default = true;
@@ -29,7 +30,7 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    environment.systemPackages = [ pkgs.mosh ];
+    environment.systemPackages = [ cfg.package ];
     networking.firewall.allowedUDPPortRanges = lib.optional cfg.openFirewall {
       from = 60000;
       to = 61000;
