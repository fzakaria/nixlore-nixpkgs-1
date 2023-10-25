From: "Robert Gerus" <ar@is-a.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/klipper: allow overriding firmware package
Date: Wed, 25 Oct 2023 15:58:59 +0000
Message-ID: <263365.patch.556fd110eecd@nixpkgs.nixlore.dev>
In-Reply-To: <263365@nixpkgs.nixlore.dev>
References: <263365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263365/commits/556fd110eecdb67ff088f5bb895b13f820ad6bbd
X-GitHub-Login: arachnist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/klipper.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
index 67a217c994e4..99f62299cd4b 100644
--- a/nixos/modules/services/misc/klipper.nix
+++ b/nixos/modules/services/misc/klipper.nix
@@ -125,6 +125,9 @@ in
                 type = path;
                 description = lib.mdDoc "Path to firmware config which is generated using `klipper-genconf`";
               };
+              package = lib.mkPackageOptionMD pkgs "klipper-firmware" {
+                extraDescription = "The klipper-firmware package to use for this printer.";
+              };
             };
           });
       };
@@ -217,9 +220,9 @@ in
       let
         default = a: b: if a != null then a else b;
         firmwares = filterAttrs (n: v: v != null) (mapAttrs
-          (mcu: { enable, enableKlipperFlash, configFile, serial }:
+          (mcu: { enable, enableKlipperFlash, configFile, serial, package }:
             if enable then
-              pkgs.klipper-firmware.override
+              package.override
                 {
                   mcu = lib.strings.sanitizeDerivationName mcu;
                   firmwareConfig = configFile;
