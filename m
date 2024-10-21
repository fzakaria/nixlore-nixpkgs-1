From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] nixos/drivers: remove setLdLibraryPath
Date: Mon, 21 Oct 2024 06:59:04 +0000
Message-ID: <350161.patch.4ddaa764f214@nixpkgs.nixlore.dev>
In-Reply-To: <350161@nixpkgs.nixlore.dev>
References: <350161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350161/commits/4ddaa764f2142cdbca35d332c17dbf778744fe86
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was removed in the meantime
---
 nixos/modules/hardware/drivers/default.nix | 18 ------------------
 1 file changed, 18 deletions(-)

diff --git a/nixos/modules/hardware/drivers/default.nix b/nixos/modules/hardware/drivers/default.nix
index 0cae0560f040..c684b51a70ef 100644
--- a/nixos/modules/hardware/drivers/default.nix
+++ b/nixos/modules/hardware/drivers/default.nix
@@ -11,7 +11,6 @@ let
     mkIf
     mkRemovedOptionModule
     mkEnableOption
-    optional
     types
     ;
 
@@ -41,19 +40,6 @@ in
     support32Bit =
       mkEnableOption "32 bit drivers usable by 32 bit applications"
       // mkOption { default = false; };
-
-    setLdLibraryPath = mkOption {
-      type = types.bool;
-      internal = true;
-      default = false;
-      description = ''
-        Whether the `LD_LIBRARY_PATH` environment variable
-        should be set to the locations of driver libraries. Drivers which
-        rely on overriding libraries should set this to true. Drivers which
-        support `libglvnd` and other dispatch libraries
-        instead of overriding libraries should not set this.
-      '';
-    };
   };
   imports = [
     # (mkRemovedOptionModule
@@ -89,9 +75,5 @@ in
           "r /run/opengl-driver-32"
       )
     ];
-
-    environment.sessionVariables.LD_LIBRARY_PATH = mkIf this.setLdLibraryPath (
-      [ "/run/opengl-driver/lib" ] ++ optional this.support32Bit "/run/opengl-driver-32/lib"
-    );
   };
 }
