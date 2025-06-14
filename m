From: "deng232" <deng232@purdue.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/29] remove file path option, merge suggested
Date: Sat, 14 Jun 2025 02:01:22 +0000
Message-ID: <416571.patch.9fca8d78b659@nixpkgs.nixlore.dev>
In-Reply-To: <416571@nixpkgs.nixlore.dev>
References: <416571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416571/commits/9fca8d78b659d9e24fd20a02480e547222c068a7
X-GitHub-Login: deng232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/proxy-ns.nix | 18 +-----------------
 1 file changed, 1 insertion(+), 17 deletions(-)

diff --git a/nixos/modules/services/networking/proxy-ns.nix b/nixos/modules/services/networking/proxy-ns.nix
index 3f2dc9663170..bd81638748f4 100644
--- a/nixos/modules/services/networking/proxy-ns.nix
+++ b/nixos/modules/services/networking/proxy-ns.nix
@@ -8,9 +8,6 @@ let
 
   cfg = config.services.proxy-ns;
   configFormat = pkgs.formats.json { };
-    name = "config.json";
-    text = builtins.toJSON cfg.config;
-  };
 in
 {
   options.services.proxy-ns = {
@@ -47,28 +44,15 @@ in
   config = lib.mkIf cfg.enable {
     assertions = [
       {
-        assertion = isNull cfg.config != isNull cfg.configFile;
         message = "can't have both setting and settingFile defined ";
       }
     ];
     environment.systemPackages = [ cfg.package ];
     environment.etc.proxy-ns =
-      let
-        _enable = {
-          enable = true;
-          target = "proxy-ns/config.json";
-        };
-      in
       if !isNull cfg.config then
         {
-          source = config_path;
-        }
-        // _enable
-      else if !isNull cfg.configFile then
-        {
-          source = cfg.configFile;
+          source = builtins.toJSON cfg.config;
         }
-        // _enable
       else
         { };
     security.wrappers.proxy-ns = {
