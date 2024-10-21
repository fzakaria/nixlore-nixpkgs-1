From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] nixos/graphics: use new drivers modules
Date: Mon, 21 Oct 2024 06:59:05 +0000
Message-ID: <350161.patch.ffecc2d7bc88@nixpkgs.nixlore.dev>
In-Reply-To: <350161@nixpkgs.nixlore.dev>
References: <350161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350161/commits/ffecc2d7bc881cde2d10716465382eb4529907a9
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/drivers/default.nix |  1 +
 nixos/modules/hardware/graphics.nix        | 29 ++++++++--------------
 2 files changed, 11 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/hardware/drivers/default.nix b/nixos/modules/hardware/drivers/default.nix
index c684b51a70ef..04023a0059cc 100644
--- a/nixos/modules/hardware/drivers/default.nix
+++ b/nixos/modules/hardware/drivers/default.nix
@@ -42,6 +42,7 @@ in
       // mkOption { default = false; };
   };
   imports = [
+    (lib.mkRenamedOptionModule [ "hardware" "graphics" "enable32Bit"] [ "hardware" "drivers" "support32Bit" ])
     # (mkRemovedOptionModule
     #   [
     #     "hardware"
diff --git a/nixos/modules/hardware/graphics.nix b/nixos/modules/hardware/graphics.nix
index 2d6b377ae5fb..472e6d19aa8c 100644
--- a/nixos/modules/hardware/graphics.nix
+++ b/nixos/modules/hardware/graphics.nix
@@ -42,15 +42,6 @@ in
       default = false;
     };
 
-    enable32Bit = lib.mkOption {
-      description = ''
-        On 64-bit systems, whether to also install 32-bit drivers for
-        32-bit applications (such as Wine).
-      '';
-      type = lib.types.bool;
-      default = false;
-    };
-
     package = lib.mkOption {
       description = ''
         The package that provides the default driver set.
@@ -109,16 +100,16 @@ in
       }
     ];
 
-    systemd.tmpfiles.settings.graphics-driver = {
-      "/run/opengl-driver"."L+".argument = toString driversEnv;
-      "/run/opengl-driver-32" =
-        if pkgs.stdenv.hostPlatform.isi686 then
-          { "L+".argument = "opengl-driver"; }
-        else if cfg.enable32Bit then
-          { "L+".argument = toString driversEnv32; }
-        else
-          { "r" = {}; };
-    };
+    # Implement these legacy options using the new drivers options infra
+    # TODO VK and VAAPI too
+    hardware.acceleration.api.opengl.enable = lib.mkDefault true;
+
+    hardware.drivers.mesa.enable = lib.mkDefault true;
+    hardware.drivers.mesa.package =
+      pkgs: if pkgs.stdenv.hostPlatform.is32bit then cfg.package32 else cfg.package;
+    hardware.drivers.packages = [
+      (pkgs: if pkgs.stdenv.hostPlatform.is32bit then cfg.extraPackages32 else cfg.extraPackages)
+    ];
 
     hardware.graphics.package = lib.mkDefault pkgs.mesa.drivers;
     hardware.graphics.package32 = lib.mkDefault pkgs.pkgsi686Linux.mesa.drivers;
