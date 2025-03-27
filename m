From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/octoprint: add package option
Date: Thu, 27 Mar 2025 16:40:15 +0000
Message-ID: <393772.patch.74f94b0a3e8c@nixpkgs.nixlore.dev>
In-Reply-To: <393772@nixpkgs.nixlore.dev>
References: <393772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393772/commits/74f94b0a3e8c406b707081545322e20bd31f2248
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #392870

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 nixos/modules/services/misc/octoprint.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/octoprint.nix b/nixos/modules/services/misc/octoprint.nix
index 193e4222a37e..45c631a36dfd 100644
--- a/nixos/modules/services/misc/octoprint.nix
+++ b/nixos/modules/services/misc/octoprint.nix
@@ -18,9 +18,7 @@ let
 
   cfgUpdate = pkgs.writeText "octoprint-config.yaml" (builtins.toJSON fullConfig);
 
-  pluginsEnv = package.python.withPackages (ps: [ ps.octoprint ] ++ (cfg.plugins ps));
-
-  package = pkgs.octoprint;
+  pluginsEnv = cfg.package.python.withPackages (ps: [ ps.octoprint ] ++ (cfg.plugins ps));
 
 in
 {
@@ -30,6 +28,8 @@ in
 
     services.octoprint = {
 
+      package = lib.mkPackageOption pkgs "octoprint" { };
+
       enable = lib.mkEnableOption "OctoPrint, web interface for 3D printers";
 
       host = lib.mkOption {
