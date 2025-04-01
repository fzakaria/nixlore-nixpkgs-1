From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/amdvlk: enable 32 bit drivers properly
Date: Tue, 01 Apr 2025 09:08:39 +0000
Message-ID: <395121.patch.a8af572ad9ce@nixpkgs.nixlore.dev>
In-Reply-To: <395121@nixpkgs.nixlore.dev>
References: <395121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395121/commits/a8af572ad9ce146651c3b027922197e24eb62c11
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes https://github.com/NixOS/nixpkgs/issues/395087

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 nixos/modules/services/hardware/amdvlk.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/hardware/amdvlk.nix b/nixos/modules/services/hardware/amdvlk.nix
index 295f7ed64ea2..95aeec16c02a 100644
--- a/nixos/modules/services/hardware/amdvlk.nix
+++ b/nixos/modules/services/hardware/amdvlk.nix
@@ -37,11 +37,15 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    hardware.graphics = {
-      enable = true;
-      extraPackages = [ cfg.package ];
-      extraPackages32 = [ cfg.support32Bit.package ];
-    };
+    hardware.graphics =
+      {
+        enable = true;
+        extraPackages = [ cfg.package ];
+      }
+      // lib.optionalAttrs cfg.support32Bit.enable {
+        enable32Bit = true;
+        extraPackages32 = [ cfg.support32Bit.package ];
+      };
 
     environment.sessionVariables = lib.mkIf cfg.supportExperimental.enable {
       AMDVLK_ENABLE_DEVELOPING_EXT = "all";
