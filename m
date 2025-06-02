From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] nixos/taler: explicitly specify configFile
Date: Mon, 02 Jun 2025 07:39:04 +0000
Message-ID: <413157.patch.bd80179c8538@nixpkgs.nixlore.dev>
In-Reply-To: <413157@nixpkgs.nixlore.dev>
References: <413157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413157/commits/bd80179c85389f1edddea5689dac712c7ad30f86
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

else the executables fail to work.

(cherry picked from commit 5db5bd097c8602f5362fea980ff1ce63cbd6391e)
---
 nixos/modules/services/finance/taler/exchange.nix | 6 ++++--
 nixos/modules/services/finance/taler/merchant.nix | 6 ++++--
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/finance/taler/exchange.nix b/nixos/modules/services/finance/taler/exchange.nix
index 16428a43d78d..4a940cddb104 100644
--- a/nixos/modules/services/finance/taler/exchange.nix
+++ b/nixos/modules/services/finance/taler/exchange.nix
@@ -25,6 +25,8 @@ let
     "secmod-eddsa"
     "secmod-rsa"
   ];
+
+  configFile = config.environment.etc."taler/taler.conf".source;
 in
 
 {
@@ -140,14 +142,14 @@ in
           lib.pipe servicesDB [
             (map (name: ''
               GRANT SELECT,INSERT,UPDATE${deletePerm name} ON ALL TABLES IN SCHEMA exchange TO "taler-exchange-${name}";
-              GRANT USAGE ON SCHEMA exchange TO "taler-exchange-${name}";
+              GRANT USAGE ON ALL SEQUENCES IN SCHEMA exchange TO "taler-exchange-${name}";
             ''))
             lib.concatStrings
           ]
         );
       in
       ''
-        ${lib.getExe' cfg.package "taler-exchange-dbinit"}
+        ${lib.getExe' cfg.package "taler-exchange-dbinit"} -c ${configFile}
         psql -U taler-exchange-httpd -f ${dbScript}
       '';
   };
diff --git a/nixos/modules/services/finance/taler/merchant.nix b/nixos/modules/services/finance/taler/merchant.nix
index e5a2f2ce5d10..1426882ac050 100644
--- a/nixos/modules/services/finance/taler/merchant.nix
+++ b/nixos/modules/services/finance/taler/merchant.nix
@@ -19,6 +19,8 @@ let
     "depositcheck"
     "exchange"
   ];
+
+  configFile = config.environment.etc."taler/taler.conf".source;
 in
 {
   imports = [
@@ -95,13 +97,13 @@ in
           lib.concatStrings (
             map (name: ''
               GRANT SELECT,INSERT,UPDATE,DELETE ON ALL TABLES IN SCHEMA merchant TO "taler-merchant-${name}";
-              GRANT USAGE ON SCHEMA merchant TO "taler-merchant-${name}";
+              GRANT USAGE ON ALL SEQUENCES IN SCHEMA merchant TO "taler-merchant-${name}";
             '') servicesDB
           )
         );
       in
       ''
-        ${lib.getExe' cfg.package "taler-merchant-dbinit"}
+        ${lib.getExe' cfg.package "taler-merchant-dbinit"} -c ${configFile}
         psql -U taler-${talerComponent}-httpd -f ${dbScript}
       '';
   };
