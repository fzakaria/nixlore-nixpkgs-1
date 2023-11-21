From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/systemd: Refactor `package` option
Date: Tue, 21 Nov 2023 16:51:38 +0000
Message-ID: <268997.patch.f1b17edaea28@nixpkgs.nixlore.dev>
In-Reply-To: <268997@nixpkgs.nixlore.dev>
References: <268997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268997/commits/f1b17edaea281783b6fc52917e615f4dda71ce66
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 476ff5fdd2b9..f6c734f47a90 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -179,12 +179,7 @@ in
 
   options.systemd = {
 
-    package = mkOption {
-      default = pkgs.systemd;
-      defaultText = literalExpression "pkgs.systemd";
-      type = types.package;
-      description = lib.mdDoc "The systemd package.";
-    };
+    package = mkPackageOption pkgs "systemd" {};
 
     units = mkOption {
       description = "Definition of systemd units.";
