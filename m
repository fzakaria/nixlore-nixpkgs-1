From: "Maxwell Rupp" <gig@gignsky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/28] nixos/nufetch: fixed nufetch patched version in module
Date: Wed, 28 May 2025 15:49:05 +0000
Message-ID: <411780.patch.28ca2b9a9f75@nixpkgs.nixlore.dev>
In-Reply-To: <411780@nixpkgs.nixlore.dev>
References: <411780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411780/commits/28ca2b9a9f75a5f9a8a84ee13a7ace99e48fbb41
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/nufetch/nufetch.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/programs/nufetch/nufetch.nix b/nixos/modules/programs/nufetch/nufetch.nix
index 7ce602db534a..d946e11d51dd 100644
--- a/nixos/modules/programs/nufetch/nufetch.nix
+++ b/nixos/modules/programs/nufetch/nufetch.nix
@@ -2,10 +2,15 @@
   pkgs,
   lib,
   config,
+  stdenv,
+  nixosTests,
   ...
 }:
 
 let
+  nufetchForNixosModule = import ./package.nix {
+    inherit lib stdenv pkgs nixosTests;
+  };
   cfg = config.programs.nufetch;
   configFile = pkgs.writeText "nufetch.conf" (import ./lib/config-maker.nix { inherit cfg lib; });
 in
@@ -14,12 +19,11 @@ in
   config = lib.mkIf config.programs.nufetch.enable {
     environment.systemPackages = [
       (pkgs.writeShellScriptBin "neofetch" ''
-        exec ${lib.getExe pkgs.nufetch-for-nixos-module} --config /etc/nufetch.conf "$@"
+        exec ${lib.getExe nufetchForNixosModule} --config /etc/nufetch.conf "$@"
       '')
       (pkgs.writeShellScriptBin "nufetch" ''
-        exec ${lib.getExe pkgs.nufetch-for-nixos-module} --config /etc/nufetch.conf "$@"
+        exec ${lib.getExe nufetchForNixosModule} --config /etc/nufetch.conf "$@"
       '')
-      pkgs.nufetch-for-nixos-module
     ];
     environment.etc."nufetch.conf".source = configFile;
   };
@@ -28,8 +32,8 @@ in
     enable = lib.mkEnableOption "Enable Neofetch with custom options, a command-line utility to display system information.";
     package = lib.mkOption {
       type = lib.types.package;
-      default = pkgs.nufetch-for-nixos-module;
-      defaultText = "pkgs.nufetch-for-nixos-module";
+      default = nufetchForNixosModule;
+      defaultText = "./package.nix";
       description = "Set version of nufetch package to use.";
     };
     os = lib.mkOption {
