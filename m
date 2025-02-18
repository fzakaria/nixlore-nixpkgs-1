From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/mobilizon: remove `with lib;` and unused `rec`
Date: Tue, 18 Feb 2025 13:34:19 +0000
Message-ID: <383106.patch.47f261dc9dd6@nixpkgs.nixlore.dev>
In-Reply-To: <383106@nixpkgs.nixlore.dev>
References: <383106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383106/commits/47f261dc9dd6ccb89821d04873a9f0a6385459f4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 142d7c0f8825f85877b51ac9d5d1a76bbd899f37)
---
 nixos/modules/services/web-apps/mobilizon.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/mobilizon.nix b/nixos/modules/services/web-apps/mobilizon.nix
index e64fb3766522..b139fc836125 100644
--- a/nixos/modules/services/web-apps/mobilizon.nix
+++ b/nixos/modules/services/web-apps/mobilizon.nix
@@ -5,9 +5,17 @@
   ...
 }:
 
-with lib;
-
 let
+  inherit (lib)
+    mkEnableOption
+    mkPackageOption
+    mkOption
+    mkDefault
+    mkIf
+    types
+    literalExpression
+    ;
+
   cfg = config.services.mobilizon;
 
   user = "mobilizon";
@@ -20,7 +28,7 @@ let
   # Make a package containing launchers with the correct envirenment, instead of
   # setting it with systemd services, so that the user can also use them without
   # troubles
-  launchers = pkgs.stdenv.mkDerivation rec {
+  launchers = pkgs.stdenv.mkDerivation {
     pname = "${cfg.package.pname}-launchers";
     inherit (cfg.package) version;
 
