From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] openssl_3: rename to openssl_3_0
Date: Wed, 02 Oct 2024 18:59:37 +0000
Message-ID: <345998.patch.9ad695b9860f@nixpkgs.nixlore.dev>
In-Reply-To: <345998@nixpkgs.nixlore.dev>
References: <345998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345998/commits/9ad695b9860f4e7625a0b2ebe35d560399917520
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openssl_3 is no longer unambiguous with openssl_3_2 and openssl_3_3 also
present. Rename to openssl_3_0.

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 nixos/modules/virtualisation/azure-agent.nix    | 2 +-
 pkgs/by-name/ca/catppuccinifier-gui/package.nix | 4 ++--
 pkgs/by-name/cw/cwe-client-cli/package.nix      | 4 ++--
 pkgs/by-name/ed/edk2/package.nix                | 4 ++--
 pkgs/development/libraries/openssl/default.nix  | 2 +-
 pkgs/development/tools/poac/default.nix         | 4 ++--
 pkgs/top-level/aliases.nix                      | 1 -
 pkgs/top-level/all-packages.nix                 | 2 +-
 8 files changed, 11 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/virtualisation/azure-agent.nix b/nixos/modules/virtualisation/azure-agent.nix
index 8903bf0985a2..eb8bf7ec30e3 100644
--- a/nixos/modules/virtualisation/azure-agent.nix
+++ b/nixos/modules/virtualisation/azure-agent.nix
@@ -130,7 +130,7 @@ in
         OS.RootDeviceScsiTimeoutPeriod=30
 
         # If "None", the system default version is used.
-        OS.OpensslPath=${pkgs.openssl_3.bin}/bin/openssl
+        OS.OpensslPath=${pkgs.openssl_3_0.bin}/bin/openssl
 
         # Set the SSH ClientAliveInterval
         # OS.SshClientAliveInterval=180
diff --git a/pkgs/by-name/ca/catppuccinifier-gui/package.nix b/pkgs/by-name/ca/catppuccinifier-gui/package.nix
index d4dbc5b39094..0f91887dcce5 100644
--- a/pkgs/by-name/ca/catppuccinifier-gui/package.nix
+++ b/pkgs/by-name/ca/catppuccinifier-gui/package.nix
@@ -10,7 +10,7 @@
   librsvg,
   libsoup,
   fetchzip,
-  openssl_3,
+  openssl_3_0,
   webkitgtk,
   gdk-pixbuf,
   pkg-config,
@@ -46,7 +46,7 @@ stdenv.mkDerivation {
     libsoup
     glib
     dbus
-    openssl_3
+    openssl_3_0
     librsvg
   ];
 
diff --git a/pkgs/by-name/cw/cwe-client-cli/package.nix b/pkgs/by-name/cw/cwe-client-cli/package.nix
index c7ec89733fa8..e9049704b030 100644
--- a/pkgs/by-name/cw/cwe-client-cli/package.nix
+++ b/pkgs/by-name/cw/cwe-client-cli/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   glib,
   dbus,
-  openssl_3,
+  openssl_3_0,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "cwe-client-cli";
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [
     glib
     dbus
-    openssl_3
+    openssl_3_0
   ];
   cargoHash = "sha256-VgbNwqDVcORWJB5QjH39gZZtW1n2Me9FxVUhb4vIg1A=";
 
diff --git a/pkgs/by-name/ed/edk2/package.nix b/pkgs/by-name/ed/edk2/package.nix
index e986e42bd47a..4405a3e602df 100644
--- a/pkgs/by-name/ed/edk2/package.nix
+++ b/pkgs/by-name/ed/edk2/package.nix
@@ -71,10 +71,10 @@ edk2 = stdenv.mkDerivation {
       mkdir -p CryptoPkg/Library/OpensslLib/openssl
       (
       cd CryptoPkg/Library/OpensslLib/openssl
-      tar --strip-components=1 -xf ${buildPackages.openssl_3.src}
+      tar --strip-components=1 -xf ${buildPackages.openssl_3_0.src}
 
       # Apply OpenSSL patches.
-      ${lib.pipe buildPackages.openssl_3.patches [
+      ${lib.pipe buildPackages.openssl_3_0.patches [
         (builtins.filter (
           patch:
           !builtins.elem (baseNameOf patch) [
diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 0c6c8ae98a09..deac0de27043 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -289,7 +289,7 @@ in {
     };
   };
 
-  openssl_3 = common {
+  openssl_3_0 = common {
     version = "3.0.15";
     hash = "sha256-I8Zm0O3yDxQkmz2PA2isrumrWFsJ4d6CEHxm4fPslTM=";
 
diff --git a/pkgs/development/tools/poac/default.nix b/pkgs/development/tools/poac/default.nix
index d6a1ad39bdaf..238140dc0186 100644
--- a/pkgs/development/tools/poac/default.nix
+++ b/pkgs/development/tools/poac/default.nix
@@ -13,7 +13,7 @@
 , lz4
 , mitama-cpp-result
 , ninja
-, openssl_3
+, openssl_3_0
 , package-project-cmake
 , spdlog
 }:
@@ -85,7 +85,7 @@ stdenv.mkDerivation rec {
     libarchive
     libgit2
     lz4
-    openssl_3
+    openssl_3_0
     spdlog
   ];
 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 972743705c9f..8b50c5afd76a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1178,7 +1178,6 @@ mapAliases {
   openlens = throw "Lens Closed its source code, package obsolete/stale - consider lens as replacement"; # Added 2024-09-04
   openlp = throw "openlp has been removed for now because the outdated version depended on insecure and removed packages and it needs help to upgrade and maintain it; see https://github.com/NixOS/nixpkgs/pull/314882"; # Added 2024-07-29
   openmpt123 = libopenmpt; # Added 2021-09-05
-  openssl_3_0 = openssl_3; # Added 2022-06-27
   openvpn_24 = throw "openvpn_24 has been removed, because it went EOL. 2.5.x or newer is still available"; # Added 2023-01-23
   optparse-bash = throw "'optparse-bash' (GitHub: nk412/optparse) has been removed. Use 'argparse' instead"; # Added 2024-01-12
   orchis = orchis-theme; # Added 2021-06-09
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c0e1f87f6bd8..e0cfb3ff0b1c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22515,7 +22515,7 @@ with pkgs;
 
   inherit (callPackages ../development/libraries/openssl { })
     openssl_1_1
-    openssl_3
+    openssl_3_0
     openssl_3_2
     openssl_3_3;
 
