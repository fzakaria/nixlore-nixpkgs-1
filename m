From: "e0" <eliasoderso@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/kutt: use wrapper for kutt & knex
Date: Sun, 08 Jun 2025 16:14:19 +0000
Message-ID: <415055.patch.790741401982@nixpkgs.nixlore.dev>
In-Reply-To: <415055@nixpkgs.nixlore.dev>
References: <415055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415055/commits/790741401982fb123369934cc5e97cf97524d963
X-GitHub-Login: e042
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/kutt.nix | 11 ++---------
 pkgs/by-name/ku/kutt/package.nix         | 11 +++++++----
 2 files changed, 9 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/web-apps/kutt.nix b/nixos/modules/services/web-apps/kutt.nix
index 18dbcadd0ee7..53fd2635f3ff 100644
--- a/nixos/modules/services/web-apps/kutt.nix
+++ b/nixos/modules/services/web-apps/kutt.nix
@@ -42,12 +42,6 @@ in
       enable = mkEnableOption "Kutt, a free modern URL shortener";
 
       package = mkPackageOption pkgs "kutt" { };
-      nodePackage = mkOption {
-        type = types.package;
-        default = pkgs.nodejs_22;
-        defaultText = literalExpression "pkgs.nodejs_24";
-        description = "Node.js package to use.";
-      };
 
       environmentFile = mkOption {
         type = types.path;
@@ -131,8 +125,8 @@ in
       wants = [ "postgresql.service" ];
       wantedBy = [ "multi-user.target" ];
 
-      preStart = "${cfg.package}/lib/node_modules/kutt/node_modules/.bin/knex migrate:latest";
-      script = "${cfg.nodePackage}/bin/node server/server.js --production";
+      preStart = "${cfg.package}/bin/kutt-knex migrate:latest";
+      script = "${cfg.package}/bin/kutt --production";
 
       environment = settings;
 
@@ -140,7 +134,6 @@ in
         Type = "simple";
         User = cfg.user;
         Group = cfg.group;
-        WorkingDirectory = "${cfg.package}/lib/node_modules/kutt";
         EnvironmentFile = cfg.environmentFile;
         Restart = "always";
 
diff --git a/pkgs/by-name/ku/kutt/package.nix b/pkgs/by-name/ku/kutt/package.nix
index 8548ab7e9764..6c64491cc6e0 100644
--- a/pkgs/by-name/ku/kutt/package.nix
+++ b/pkgs/by-name/ku/kutt/package.nix
@@ -2,10 +2,7 @@
   buildNpmPackage,
   fetchFromGitHub,
   lib,
-  pkg-config,
-  python3,
-  stdenv,
-  nodejs_22,
+  pkgs,
 }:
 buildNpmPackage (finalAttrs: {
   pname = "kutt";
@@ -23,10 +20,16 @@ buildNpmPackage (finalAttrs: {
   dontNpmBuild = true;
   npmPackFlags = [ "--ignore-scripts" ];
 
+  postInstall = ''
+    makeWrapper ${pkgs.nodejs_22}/bin/node $out/bin/kutt --chdir $out/lib/node_modules/kutt --add-flag server/server.js
+    makeWrapper $out/lib/node_modules/kutt/node_modules/.bin/knex $out/bin/kutt-knex --chdir $out/lib/node_modules/kutt
+  '';
+
   meta = {
     description = "Free modern URL shortener";
     homepage = "https://kutt.it";
     license = lib.licenses.mit;
+    mainProgram = "kutt";
     maintainers = with lib.maintainers; [ e0 ];
   };
 })
