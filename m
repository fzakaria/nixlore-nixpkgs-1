From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] Add package override option, further simplify
Date: Mon, 21 Oct 2024 11:27:00 +0000
Message-ID: <350219.patch.02c4b8f1ae18@nixpkgs.nixlore.dev>
In-Reply-To: <350219@nixpkgs.nixlore.dev>
References: <350219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350219/commits/02c4b8f1ae18c6ce29a11bfcc68316af08046c44
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/apple-touchbar.nix | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/hardware/apple-touchbar.nix b/nixos/modules/hardware/apple-touchbar.nix
index 091f3fb1ac9d..700ef173a907 100644
--- a/nixos/modules/hardware/apple-touchbar.nix
+++ b/nixos/modules/hardware/apple-touchbar.nix
@@ -13,13 +13,15 @@ in
 {
   options.hardware.apple.touchBar = {
     enable = lib.mkEnableOption "support for the Touch Bar on some Apple laptops using tiny-dfr";
+    package = lib.mkPackageOption pkgs "tiny-dfr" { };
 
     settings = lib.mkOption {
       type = format.type;
       default = { };
       description = ''
-        Configuration for tiny-dfr. See
-        <https://github.com/WhatAmISupposedToPutHere/tiny-dfr/blob/master/share/tiny-dfr/config.toml>
+        Configuration for tiny-dfr. See [example configuration][1] for available options.
+
+        [1]: https://github.com/WhatAmISupposedToPutHere/tiny-dfr/blob/master/share/tiny-dfr/config.toml
       '';
       example = lib.literalExpression ''
         {
@@ -32,18 +34,10 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    assertions = [
-      {
-        assertion = cfg.enable -> config.services.udev.enable;
-        message = "Touch Bar support via tiny-dfr requires udev.";
-      }
-    ];
+    systemd.packages = [ cfg.package ];
+    services.udev.packages = [ cfg.package ];
 
     environment.etc."tiny-dfr/config.toml".source = cfgFile;
-
-    systemd.packages = with pkgs; [ tiny-dfr ];
-    services.udev.packages = with pkgs; [ tiny-dfr ];
-
     systemd.services.tiny-dfr.restartTriggers = [ cfgFile ];
   };
 }
