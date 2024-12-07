From: "alex" <alexostresso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/evremap: add option phys
Date: Sat, 07 Dec 2024 03:08:14 +0000
Message-ID: <362661.patch.6a5dc7cbd5a7@nixpkgs.nixlore.dev>
In-Reply-To: <362661@nixpkgs.nixlore.dev>
References: <362661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362661/commits/6a5dc7cbd5a711815eb72a9d2815bbc4d238153f
X-GitHub-Login: pixL404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adds the optional attribute `phys` to uniquely identify a single device, if multiple
devices share the same name

nixos/evremap: fix toml config generation

filter out attrsets with a `null` value as toml doesn't support it

nixos/evremap: use nixfmt

nixos/evremap: incorporate changes from review
---
 nixos/modules/services/misc/evremap.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/evremap.nix b/nixos/modules/services/misc/evremap.nix
index 24832adba10a..a82719f89717 100644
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
@@ -63,6 +65,18 @@ in
             '';
           };
 
+          phys = lib.mkOption {
+            type = lib.types.nullOr lib.types.str;
+            default = null;
+            example = "usb-0000:07:00.3-2.1.1/input0";
+            description = ''
+              The physical device name to listen on.
+
+              This attribute may be specified to disambiguate multiple devices with the same device name.
+              The physical device names of each device can be obtained by running `evremap list-devices` with elevated permissions.
+            '';
+          };
+
           dual_role = lib.mkOption {
             type = lib.types.listOf dualRoleModule;
             default = [ ];
@@ -117,7 +131,7 @@ in
       description = "evremap - keyboard input remapper";
       wantedBy = [ "multi-user.target" ];
 
-      script = "${lib.getExe pkgs.evremap} remap ${format.generate "evremap.toml" cfg.settings}";
+      script = "${lib.getExe pkgs.evremap} remap ${configFile}";
 
       serviceConfig = {
         DynamicUser = true;
