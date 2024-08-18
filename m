From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] nixos/hardware.flipperzero: remove `with lib;`
Date: Sun, 18 Aug 2024 13:15:49 +0000
Message-ID: <335603.patch.6f3aef9bde9c@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/6f3aef9bde9cb88209c90f5a138c48ce25242c86
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/flipperzero.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/hardware/flipperzero.nix b/nixos/modules/hardware/flipperzero.nix
index 3a6d29d0f9eb..bda2e2c8e0a5 100644
--- a/nixos/modules/hardware/flipperzero.nix
+++ b/nixos/modules/hardware/flipperzero.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
 
   cfg = config.hardware.flipperzero;
@@ -9,9 +6,9 @@ let
 in
 
 {
-  options.hardware.flipperzero.enable = mkEnableOption "udev rules and software for Flipper Zero devices";
+  options.hardware.flipperzero.enable = lib.mkEnableOption "udev rules and software for Flipper Zero devices";
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     environment.systemPackages = [ pkgs.qFlipper ];
     services.udev.packages = [ pkgs.qFlipper ];
   };
