From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/impure-drivers: do not hardcode driverLink
Date: Sun, 24 Dec 2023 22:18:05 +0000
Message-ID: <276558.patch.e01d1a3882d9@nixpkgs.nixlore.dev>
In-Reply-To: <276558@nixpkgs.nixlore.dev>
References: <276558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276558/commits/e01d1a3882d95dc0232581113a91b3ed9d93fc0e
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/opengl.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/hardware/opengl.nix b/nixos/modules/hardware/opengl.nix
index 2b87c5910f0a..3f726e4e55ca 100644
--- a/nixos/modules/hardware/opengl.nix
+++ b/nixos/modules/hardware/opengl.nix
@@ -6,6 +6,9 @@ let
 
   cfg = config.hardware.impure-drivers;
 
+  impurePath = pkgs.addDriverRunpath.driverLink;
+  impurePath32 = pkgs.pkgsi686Linux.addDriverRunpath.driverLink;
+
   kernelPackages = config.boot.kernelPackages;
 
   videoDrivers = config.services.xserver.videoDrivers;
@@ -163,19 +166,19 @@ in
     ];
 
     systemd.tmpfiles.rules = [
-      "L+ /run/opengl-driver - - - - ${package}"
+      "L+ ${impurePath} - - - - ${package}"
       (
         if pkgs.stdenv.isi686 then
-          "L+ /run/opengl-driver-32 - - - - opengl-driver"
+          "L+ ${impurePath32} - - - - ${impurePath}"
         else if cfg.opengl.driSupport32Bit then
-          "L+ /run/opengl-driver-32 - - - - ${package32}"
+          "L+ ${impurePath32} - - - - ${package32}"
         else
-          "r /run/opengl-driver-32"
+          "r ${impurePath32}"
       )
     ];
 
     environment.sessionVariables.LD_LIBRARY_PATH = mkIf cfg.setLdLibraryPath
-      ([ "/run/opengl-driver/lib" ] ++ optional cfg.driSupport32Bit "/run/opengl-driver-32/lib");
+      ([ "${impurePath}/lib" ] ++ optionals cfg.driSupport32Bit ["${impurePath32}/lib"]);
 
     hardware.impure-drivers.opengl.package = mkDefault pkgs.mesa.drivers;
     hardware.impure-drivers.opengl.package32 = mkDefault pkgs.pkgsi686Linux.mesa.drivers;
