From: "Ulrik Strid" <ulrik@strid.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] streamcontroller module: Add kdotools when using plasma
Date: Wed, 12 Mar 2025 15:12:35 +0000
Message-ID: <389259.patch.eea56c4c0845@nixpkgs.nixlore.dev>
In-Reply-To: <389259@nixpkgs.nixlore.dev>
References: <389259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389259/commits/eea56c4c0845cec5072978adead979186229719b
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update nixos/modules/programs/streamcontroller.nix

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/programs/streamcontroller.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/streamcontroller.nix b/nixos/modules/programs/streamcontroller.nix
index 2f85d37625c8..10298e491ff7 100644
--- a/nixos/modules/programs/streamcontroller.nix
+++ b/nixos/modules/programs/streamcontroller.nix
@@ -10,7 +10,14 @@ in
 {
   options.programs.streamcontroller = {
     enable = lib.mkEnableOption "StreamController";
-    package = lib.mkPackageOption pkgs "streamcontroller" { default = [ "streamcontroller" ]; };
+    package = lib.mkOption {
+      default = pkgs.streamcontroller.override { isKde = config.services.desktopManager.plasma6.enable; };
+      defaultText = lib.literalExpression "pkgs.streamcontroller";
+      type = lib.types.package;
+      description = ''
+        The StreamController package to use
+      '';
+    };
   };
 
   config = lib.mkIf cfg.enable {
