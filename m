From: "alex" <alexostresso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/evremap: add option phys
Date: Sat, 07 Dec 2024 03:08:10 +0000
Message-ID: <362661.patch.d7ad16e525c1@nixpkgs.nixlore.dev>
In-Reply-To: <362661@nixpkgs.nixlore.dev>
References: <362661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362661/commits/d7ad16e525c18f36e2ca193194dfba8b25774722
X-GitHub-Login: pixL404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adds the optional attribute `phys` to uniquely identify a single device, if multiple
devices share the same name
---
 nixos/modules/services/misc/evremap.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/services/misc/evremap.nix b/nixos/modules/services/misc/evremap.nix
index 24832adba10a..1dd7310d73d7 100644
--- a/nixos/modules/services/misc/evremap.nix
+++ b/nixos/modules/services/misc/evremap.nix
@@ -63,6 +63,18 @@ in
             '';
           };
 
+          phys = lib.mkOption {
+            type = lib.types.nullOr lib.types.str;
+            default = null;
+            example = "usb-0000:07:00.3-2.1.1/input0";
+            description = ''
+              If you have multiple devices with the same name, you can optionally
+              specify this attribute.
+              
+              If available, the value will be printed when running `evremap list-devices` with elevated permissions.
+            '';
+          };
+
           dual_role = lib.mkOption {
             type = lib.types.listOf dualRoleModule;
             default = [ ];
