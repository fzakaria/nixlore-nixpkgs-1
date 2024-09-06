From: "Gabriel Fontes" <hi@m7.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/matterbridge: add services.matterbridge.package option
Date: Fri, 06 Sep 2024 20:10:25 +0000
Message-ID: <340180.patch.13f6e6da3561@nixpkgs.nixlore.dev>
In-Reply-To: <340180@nixpkgs.nixlore.dev>
References: <340180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340180/commits/13f6e6da35612830da7d4918545102520370bfd3
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/matterbridge.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/matterbridge.nix b/nixos/modules/services/networking/matterbridge.nix
index cdcb69070dfb..6ba15ba950fb 100644
--- a/nixos/modules/services/networking/matterbridge.nix
+++ b/nixos/modules/services/networking/matterbridge.nix
@@ -19,6 +19,8 @@ in
     services.matterbridge = {
       enable = mkEnableOption "Matterbridge chat platform bridge";
 
+      package = mkPackageOption pkgs "matterbridge" { };
+
       configPath = mkOption {
         type = with types; nullOr str;
         default = null;
@@ -111,7 +113,7 @@ in
       serviceConfig = {
         User = cfg.user;
         Group = cfg.group;
-        ExecStart = "${pkgs.matterbridge}/bin/matterbridge -conf ${matterbridgeConfToml}";
+        ExecStart = "${cfg.package}/bin/matterbridge -conf ${matterbridgeConfToml}";
         Restart = "always";
         RestartSec = "10";
       };
