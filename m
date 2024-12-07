From: "alex" <alexostresso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/evremap: incorporate changes from review
Date: Sat, 07 Dec 2024 03:08:13 +0000
Message-ID: <362661.patch.e68ea6914dea@nixpkgs.nixlore.dev>
In-Reply-To: <362661@nixpkgs.nixlore.dev>
References: <362661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362661/commits/e68ea6914dea5b038412c429ee347e06aaa52bb0
X-GitHub-Login: pixL404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/evremap.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/misc/evremap.nix b/nixos/modules/services/misc/evremap.nix
index 6fffc62f6eef..a82719f89717 100644
--- a/nixos/modules/services/misc/evremap.nix
+++ b/nixos/modules/services/misc/evremap.nix
@@ -7,6 +7,8 @@
 let
   cfg = config.services.evremap;
   format = pkgs.formats.toml { };
+  settings = lib.attrsets.filterAttrs (n: v: v != null) cfg.settings;
+  configFile = format.generate "evremap.toml" settings;
 
   key = lib.types.strMatching "(BTN|KEY)_[[:upper:]]+" // {
     description = "key ID prefixed with BTN_ or KEY_";
@@ -68,10 +70,10 @@ in
             default = null;
             example = "usb-0000:07:00.3-2.1.1/input0";
             description = ''
-              If you have multiple devices with the same name, you can optionally
-              specify this attribute.
+              The physical device name to listen on.
 
-              If available, the value will be printed when running `evremap list-devices` with elevated permissions.
+              This attribute may be specified to disambiguate multiple devices with the same device name.
+              The physical device names of each device can be obtained by running `evremap list-devices` with elevated permissions.
             '';
           };
 
@@ -129,9 +131,7 @@ in
       description = "evremap - keyboard input remapper";
       wantedBy = [ "multi-user.target" ];
 
-      script = "${lib.getExe pkgs.evremap} remap ${
-        format.generate "evremap.toml" (lib.attrsets.filterAttrs (n: v: v != null) cfg.settings)
-      }";
+      script = "${lib.getExe pkgs.evremap} remap ${configFile}";
 
       serviceConfig = {
         DynamicUser = true;
