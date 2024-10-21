From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] acceleration/opengl format
Date: Mon, 21 Oct 2024 06:59:02 +0000
Message-ID: <350161.patch.99ec25232ca0@nixpkgs.nixlore.dev>
In-Reply-To: <350161@nixpkgs.nixlore.dev>
References: <350161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350161/commits/99ec25232ca0f3918472fe80caeb0e253891dedd
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/acceleration/opengl.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/hardware/acceleration/opengl.nix b/nixos/modules/hardware/acceleration/opengl.nix
index df164b604eab..0f4e22b96aeb 100644
--- a/nixos/modules/hardware/acceleration/opengl.nix
+++ b/nixos/modules/hardware/acceleration/opengl.nix
@@ -1,7 +1,13 @@
 { lib, config, ... }:
 
 let
-  inherit (lib) mkEnableOption mkOption mkIf attrValues filterAttrs;
+  inherit (lib)
+    mkEnableOption
+    mkOption
+    mkIf
+    attrValues
+    filterAttrs
+    ;
   inherit (lib.types) attrsOf nullOr packageSelector;
 
   this = config.hardware.acceleration.api.opengl;
@@ -17,7 +23,7 @@ in
 
     drivers = mkOption {
       default = { };
-      type = attrsOf (nullOr (packageSelector));
+      type = attrsOf (nullOr packageSelector);
     };
   };
 
