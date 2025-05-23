From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] limine, nixos/limine, nixosTests.limine: inherit pkgs.limine maintainers
Date: Fri, 23 May 2025 09:37:21 +0000
Message-ID: <410094.patch.88d5e40fcb21@nixpkgs.nixlore.dev>
In-Reply-To: <410094@nixpkgs.nixlore.dev>
References: <410094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410094/commits/88d5e40fcb215f34703754f54d2cfb7b1359f9ff
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also adds @programmerlexi to limine package maintainers

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 nixos/modules/system/boot/loader/limine/limine.nix |  8 +++-----
 nixos/tests/limine/checksum.nix                    | 11 +++++------
 nixos/tests/limine/secure-boot.nix                 |  9 +++++----
 nixos/tests/limine/specialisations.nix             | 11 +++++------
 nixos/tests/limine/uefi.nix                        | 11 +++++------
 pkgs/by-name/li/limine/package.nix                 |  1 +
 6 files changed, 24 insertions(+), 27 deletions(-)

diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
index 50a000380287..956aa09a131d 100644
--- a/nixos/modules/system/boot/loader/limine/limine.nix
+++ b/nixos/modules/system/boot/loader/limine/limine.nix
@@ -39,11 +39,9 @@ let
   defaultWallpaper = pkgs.nixos-artwork.wallpapers.simple-dark-gray-bootloader.gnomeFilePath;
 in
 {
-  meta.maintainers = with lib.maintainers; [
-    lzcunt
-    phip1611
-    programmerlexi
-  ];
+  meta = {
+    inherit (pkgs.limine.meta) maintainers;
+  };
 
   options.boot.loader.limine = {
     enable = lib.mkEnableOption "the Limine Bootloader";
diff --git a/nixos/tests/limine/checksum.nix b/nixos/tests/limine/checksum.nix
index db01f8ccea92..c9434c890cd7 100644
--- a/nixos/tests/limine/checksum.nix
+++ b/nixos/tests/limine/checksum.nix
@@ -1,11 +1,10 @@
-{ lib, ... }:
+{ lib, pkgs, ... }:
 {
   name = "checksum";
-  meta.maintainers = with lib.maintainers; [
-    lzcunt
-    phip1611
-    programmerlexi
-  ];
+  meta = {
+    inherit (pkgs.limine.meta) maintainers;
+  };
+
   nodes.machine =
     { ... }:
     {
diff --git a/nixos/tests/limine/secure-boot.nix b/nixos/tests/limine/secure-boot.nix
index 9f7969e626a0..52508f7eb385 100644
--- a/nixos/tests/limine/secure-boot.nix
+++ b/nixos/tests/limine/secure-boot.nix
@@ -1,9 +1,10 @@
-{ lib, ... }:
+{ lib, pkgs, ... }:
 {
   name = "secureBoot";
-  meta.maintainers = with lib.maintainers; [
-    programmerlexi
-  ];
+  meta = {
+    inherit (pkgs.limine.meta) maintainers;
+  };
+
   meta.platforms = [
     "aarch64-linux"
     "i686-linux"
diff --git a/nixos/tests/limine/specialisations.nix b/nixos/tests/limine/specialisations.nix
index 7d7e24a184e3..c9babbec34fd 100644
--- a/nixos/tests/limine/specialisations.nix
+++ b/nixos/tests/limine/specialisations.nix
@@ -1,11 +1,10 @@
-{ lib, ... }:
+{ lib, pkgs, ... }:
 {
   name = "specialisations";
-  meta.maintainers = with lib.maintainers; [
-    lzcunt
-    phip1611
-    programmerlexi
-  ];
+  meta = {
+    inherit (pkgs.limine.meta) maintainers;
+  };
+
   nodes.machine =
     { ... }:
     {
diff --git a/nixos/tests/limine/uefi.nix b/nixos/tests/limine/uefi.nix
index 4c9d0309d25b..750be9dbcd9a 100644
--- a/nixos/tests/limine/uefi.nix
+++ b/nixos/tests/limine/uefi.nix
@@ -1,11 +1,10 @@
-{ lib, ... }:
+{ lib, pkgs, ... }:
 {
   name = "uefi";
-  meta.maintainers = with lib.maintainers; [
-    lzcunt
-    phip1611
-    programmerlexi
-  ];
+  meta = {
+    inherit (pkgs.limine.meta) maintainers;
+  };
+
   nodes.machine =
     { ... }:
     {
diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index 06fc33255a1b..12dc6377c81c 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -114,6 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
       lzcunt
       phip1611
       prince213
+      programmerlexi
       surfaceflinger
     ];
   };
