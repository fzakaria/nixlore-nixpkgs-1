From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] nixos/services.alice-lg: remove `with lib;`
Date: Sun, 18 Aug 2024 15:35:15 +0000
Message-ID: <335631.patch.46dc82d47797@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/46dc82d477974182407123a5d9deeb47909df849
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/alice-lg.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/alice-lg.nix b/nixos/modules/services/networking/alice-lg.nix
index dab2d38ca353..c43f898bd7d3 100644
--- a/nixos/modules/services/networking/alice-lg.nix
+++ b/nixos/modules/services/networking/alice-lg.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.alice-lg;
   settingsFormat = pkgs.formats.ini { };
@@ -9,17 +6,17 @@ in
 {
   options = {
     services.alice-lg = {
-      enable = mkEnableOption "Alice Looking Glass";
+      enable = lib.mkEnableOption "Alice Looking Glass";
 
-      package = mkPackageOption pkgs "alice-lg" { };
+      package = lib.mkPackageOption pkgs "alice-lg" { };
 
-      settings = mkOption {
+      settings = lib.mkOption {
         type = settingsFormat.type;
         default = { };
         description = ''
           alice-lg configuration, for configuration options see the example on [github](https://github.com/alice-lg/alice-lg/blob/main/etc/alice-lg/alice.example.conf)
         '';
-        example = literalExpression ''
+        example = lib.literalExpression ''
           {
             server = {
               # configures the built-in webserver and provides global application settings
