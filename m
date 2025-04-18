From: "Garklein" <garklein97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/exwm: add option to specify Emacs package
Date: Fri, 18 Apr 2025 20:06:21 +0000
Message-ID: <399840.patch.a8358f64e168@nixpkgs.nixlore.dev>
In-Reply-To: <399840@nixpkgs.nixlore.dev>
References: <399840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399840/commits/a8358f64e168a1ca389573b818b8aee82903bf0b
X-GitHub-Login: Garklein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows a custom Emacs package to be used for EXWM (see #99424)

Co-authored-by: Lin Jian <me@linj.tech>
---
 nixos/modules/services/x11/window-managers/exwm.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/window-managers/exwm.nix b/nixos/modules/services/x11/window-managers/exwm.nix
index 301a3c85d9e1..f6a52ea808e3 100644
--- a/nixos/modules/services/x11/window-managers/exwm.nix
+++ b/nixos/modules/services/x11/window-managers/exwm.nix
@@ -13,7 +13,7 @@ let
     ${cfg.loadScript}
   '';
   packages = epkgs: cfg.extraPackages epkgs ++ [ epkgs.exwm ];
-  exwm-emacs = pkgs.emacs.pkgs.withPackages packages;
+  exwm-emacs = cfg.package.pkgs.withPackages packages;
 in
 {
 
@@ -38,6 +38,10 @@ in
           file.
         '';
       };
+      package = mkPackageOption pkgs "Emacs" {
+        default = "emacs";
+        example = [ "emacs-gtk" ];
+      };
       extraPackages = mkOption {
         type = types.functionTo (types.listOf types.package);
         default = epkgs: [ ];
