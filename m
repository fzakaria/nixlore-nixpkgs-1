From: "Peter Kling" <1018801+pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] format nix code with nixfmt
Date: Sun, 21 Jul 2024 11:48:40 +0000
Message-ID: <328890.patch.a8ac9e0ab446@nixpkgs.nixlore.dev>
In-Reply-To: <328890@nixpkgs.nixlore.dev>
References: <328890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328890/commits/a8ac9e0ab446b8c1380f3d241253bf2c8b5bd467
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../espanso-capdacoverride/default.nix        | 33 +++++++++----------
 1 file changed, 16 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/programs/espanso-capdacoverride/default.nix b/nixos/modules/programs/espanso-capdacoverride/default.nix
index 03af0e5203ca..657466d1eb16 100644
--- a/nixos/modules/programs/espanso-capdacoverride/default.nix
+++ b/nixos/modules/programs/espanso-capdacoverride/default.nix
@@ -36,23 +36,22 @@ in
     };
   };
 
-  config =
-    lib.mkIf cfg.enable {
-      nixpkgs.overlays = [
-        (final: prev: {
-          _espanso-wayland-orig = prev.espanso-wayland;
-          espanso-wayland = pkgs.callPackage ./espanso-capdacoverride.nix {
-            capDacOverrideWrapperDir = "${config.security.wrapperDir}";
-            espanso = cfg.package;
-          };
-        })
-      ];
+  config = lib.mkIf cfg.enable {
+    nixpkgs.overlays = [
+      (final: prev: {
+        _espanso-wayland-orig = prev.espanso-wayland;
+        espanso-wayland = pkgs.callPackage ./espanso-capdacoverride.nix {
+          capDacOverrideWrapperDir = "${config.security.wrapperDir}";
+          espanso = cfg.package;
+        };
+      })
+    ];
 
-      security.wrappers."espanso-wayland" = {
-        source = lib.getExe pkgs.espanso-wayland;
-        capabilities = "cap_dac_override+p";
-        owner = "root";
-        group = "root";
-      };
+    security.wrappers."espanso-wayland" = {
+      source = lib.getExe pkgs.espanso-wayland;
+      capabilities = "cap_dac_override+p";
+      owner = "root";
+      group = "root";
     };
+  };
 }
