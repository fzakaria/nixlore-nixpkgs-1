From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/scrutiny: enable collector by default if scrutiny is enabled
Date: Mon, 22 Jul 2024 04:14:50 +0000
Message-ID: <329069.patch.0b78ad380e1b@nixpkgs.nixlore.dev>
In-Reply-To: <329069@nixpkgs.nixlore.dev>
References: <329069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329069/commits/0b78ad380e1b4fca3f3ceec5810a700affc841e9
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/scrutiny.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/scrutiny.nix b/nixos/modules/services/monitoring/scrutiny.nix
index c649d333e401..ab546a829535 100644
--- a/nixos/modules/services/monitoring/scrutiny.nix
+++ b/nixos/modules/services/monitoring/scrutiny.nix
@@ -110,7 +110,11 @@ in
       };
 
       collector = {
-        enable = mkEnableOption "the Scrutiny metrics collector";
+        enable = lib.mkOption {
+          type = bool;
+          default = cfg.enable;
+          description = "Enable the Scrutiny metrics collector";
+        };
 
         package = mkPackageOption pkgs "scrutiny-collector" { };
 
