From: "Litchi Pi" <litchi.pi@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] Add package, fixup module
Date: Thu, 01 Aug 2024 13:10:33 +0000
Message-ID: <331524.patch.fbcd3392128f@nixpkgs.nixlore.dev>
In-Reply-To: <331524@nixpkgs.nixlore.dev>
References: <331524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331524/commits/fbcd3392128f801128b453ea7e8d32b33b6ec0e9
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Litchi Pi <litchi.pi@proton.me>
---
 .../web-apps/firefly-iii-data-importer.nix    |  8 ++---
 .../fi/firefly-iii-data-importer/package.nix  | 32 +++++++++++++++++++
 2 files changed, 36 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/fi/firefly-iii-data-importer/package.nix

diff --git a/nixos/modules/services/web-apps/firefly-iii-data-importer.nix b/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
index 66088c7aaea7..19b6ed8b0f9b 100644
--- a/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
+++ b/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
@@ -1,9 +1,8 @@
-{ config, lib, pkgs, ... }:
+{ pkgs, config, lib, ... }:
 let cfg = config.services.firefly-iii.data-importer;
 in {
   options.services.firefly-iii.data-importer = {
-    enable =
-      lib.mkEnableOption { description = "Firefly-iii Data importer service"; };
+    enable = lib.mkEnableOption "Firefly-iii Data importer service";
 
     listenAddress = lib.mkOption {
       type = lib.types.str;
@@ -14,7 +13,8 @@ in {
     port = lib.mkOption {
       type = lib.types.port;
       default = 9000;
-      description = "Port on which to serve the Firefly-iii Data importer service.";
+      description =
+        "Port on which to serve the Firefly-iii Data importer service.";
     };
 
     settings = lib.mkOption {
diff --git a/pkgs/by-name/fi/firefly-iii-data-importer/package.nix b/pkgs/by-name/fi/firefly-iii-data-importer/package.nix
new file mode 100644
index 000000000000..fe9c8285eece
--- /dev/null
+++ b/pkgs/by-name/fi/firefly-iii-data-importer/package.nix
@@ -0,0 +1,32 @@
+{
+  stdenv,
+  unzip,
+}: let
+  version = "1.5.2";
+in stdenv.mkDerivation rec {
+  pname = "firefly-iii-data-importer";
+  inherit version;
+
+  src = builtins.fetchurl { 
+    url = "https://github.com/firefly-iii/data-importer/releases/download/v${version}/DataImporter-v${version}.zip";
+    sha256 = "sha256:1ssxhgd6x4lp8ak5zkgj02hvpvdsgxafli9syb9lwrkkr9z8lyyg";
+  };
+
+  buildInputs = [ unzip ];
+
+  phases = [ "unpackPhase" "patchPhase" "installPhase" ];
+
+  unpackPhase = ''
+    unzip $src
+  '';
+
+  postPatch = ''
+    # Get the storage directory from the env variable instead of in the nix store
+    sed -i "s/app()->storagePath/env('FF3_DATA_IMPORTER_STORAGE') . '\/' . \$path; #/g" \
+      vendor/laravel/framework/src/Illuminate/Foundation/helpers.php
+  '';
+
+  installPhase = ''
+    cp -r . $out
+  '';
+}
