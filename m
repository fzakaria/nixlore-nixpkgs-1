From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/pay-respects: add package option
Date: Tue, 19 Nov 2024 23:00:28 +0000
Message-ID: <357425.patch.fd946aa774c3@nixpkgs.nixlore.dev>
In-Reply-To: <357425@nixpkgs.nixlore.dev>
References: <357425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357425/commits/fd946aa774c3373e7a59a3feb8b0938ecf60b7e9
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 nixos/modules/programs/pay-respects.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/pay-respects.nix b/nixos/modules/programs/pay-respects.nix
index 96f56a7ce576..1e40b5db1aa2 100644
--- a/nixos/modules/programs/pay-respects.nix
+++ b/nixos/modules/programs/pay-respects.nix
@@ -13,6 +13,7 @@ let
     mkIf
     mkMerge
     mkOption
+    mkPackageOption
     optionalString
     types
     ;
@@ -27,11 +28,11 @@ let
     shell:
     if (shell != "fish") then
       ''
-        eval $(${getExe pkgs.pay-respects} ${shell} --alias ${cfg.alias})
+        eval $(${getExe cfg.package} ${shell} --alias ${cfg.alias})
       ''
     else
       ''
-        ${getExe pkgs.pay-respects} ${shell} --alias ${cfg.alias} | source
+        ${getExe cfg.package} ${shell} --alias ${cfg.alias} | source
       '';
 in
 {
@@ -39,6 +40,8 @@ in
     programs.pay-respects = {
       enable = mkEnableOption "pay-respects, an app which corrects your previous console command";
 
+      package = mkPackageOption pkgs "pay-respects" { };
+
       alias = mkOption {
         default = "f";
         type = str;
@@ -83,7 +86,7 @@ in
     environment = mkMerge (
       [
         {
-          systemPackages = [ pkgs.pay-respects ];
+          systemPackages = [ cfg.package ];
         }
       ]
       ++ map (rule: {
