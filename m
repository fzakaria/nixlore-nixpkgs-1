From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fwupd: 2.0.6 -> 2.0.7
Date: Tue, 25 Mar 2025 16:46:27 +0000
Message-ID: <393130.patch.22e7be86f4b5@nixpkgs.nixlore.dev>
In-Reply-To: <393130@nixpkgs.nixlore.dev>
References: <393130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393130/commits/22e7be86f4b51d19415089b04ded2d68f13598a7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fwupd/fwupd/compare/refs/tags/2.0.6...2.0.7

Changelog: https://github.com/fwupd/fwupd/releases/tag/2.0.7
---
 pkgs/by-name/fw/fwupd/package.nix | 25 ++-----------------------
 1 file changed, 2 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/fw/fwupd/package.nix b/pkgs/by-name/fw/fwupd/package.nix
index 7468ee58c715..e94c689b31c4 100644
--- a/pkgs/by-name/fw/fwupd/package.nix
+++ b/pkgs/by-name/fw/fwupd/package.nix
@@ -84,17 +84,6 @@
 let
   isx86 = stdenv.hostPlatform.isx86;
 
-  # Dell isn't supported on Aarch64
-  haveDell = isx86;
-
-  # only redfish for x86_64
-  haveRedfish = stdenv.hostPlatform.isx86_64;
-
-  # only use msr if x86 (requires cpuid)
-  haveMSR = isx86;
-
-  # # Currently broken on Aarch64
-  # haveFlashrom = isx86;
   # Experimental
   haveFlashrom = isx86 && enableFlashrom;
 
@@ -141,7 +130,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fwupd";
-  version = "2.0.6";
+  version = "2.0.7";
 
   # libfwupd goes to lib
   # daemon, plug-ins and libfwupdplugin go to out
@@ -159,7 +148,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "fwupd";
     repo = "fwupd";
     tag = finalAttrs.version;
-    hash = "sha256-//y2kkCrj6E3kKxZIEK2bBUiZezB9j4xzR6WrBdcpqQ=";
+    hash = "sha256-Rus/GaLdoxC1vZskcZeKYE26ys7iBq6szgl2dh1UPsM=";
   };
 
   patches = [
@@ -262,7 +251,6 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.mesonEnable "docs" true)
       # We are building the official releases.
       (lib.mesonEnable "supported_build" true)
-      (lib.mesonEnable "launchd" false)
       (lib.mesonOption "systemd_root_prefix" "${placeholder "out"}")
       (lib.mesonOption "installed_test_prefix" "${placeholder "installedTests"}")
       "--localstatedir=/var"
@@ -281,17 +269,8 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals (!enablePassim) [
       (lib.mesonEnable "passim" false)
     ]
-    ++ lib.optionals (!haveDell) [
-      (lib.mesonEnable "plugin_synaptics_mst" false)
-    ]
-    ++ lib.optionals (!haveRedfish) [
-      (lib.mesonEnable "plugin_redfish" false)
-    ]
     ++ lib.optionals (!haveFlashrom) [
       (lib.mesonEnable "plugin_flashrom" false)
-    ]
-    ++ lib.optionals (!haveMSR) [
-      (lib.mesonEnable "plugin_msr" false)
     ];
 
   # TODO: wrapGAppsHook3 wraps efi capsule even though it is not ELF
