From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/23] openocd-esp32: init at 0.12.0-esp32-20240318
Date: Sat, 24 Aug 2024 11:26:46 +0000
Message-ID: <336992.patch.844fb46aa8c9@nixpkgs.nixlore.dev>
In-Reply-To: <336992@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992/commits/844fb46aa8c9b8a90d995e441fb07057cf9da7bc
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/esp-idf/openocd-esp32.nix | 24 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/es/esp-idf/openocd-esp32.nix

diff --git a/pkgs/by-name/es/esp-idf/openocd-esp32.nix b/pkgs/by-name/es/esp-idf/openocd-esp32.nix
new file mode 100644
index 000000000000..d73ebea5cd7c
--- /dev/null
+++ b/pkgs/by-name/es/esp-idf/openocd-esp32.nix
@@ -0,0 +1,24 @@
+{
+  autoPatchelfHook,
+  fetchurl,
+  lib,
+  libusb1,
+  libz,
+  sourceInfo ?
+    (builtins.fromJSON (builtins.readFile ./source-info.json)).tools.${stdenvNoCC.system}.openocd-esp32,
+  stdenvNoCC,
+  systemd,
+}:
+stdenvNoCC.mkDerivation {
+  inherit (sourceInfo) pname version;
+  src = fetchurl { inherit (sourceInfo) name url sha256; };
+
+  dontBuild = true;
+  installPhase = "cp -R . $out";
+
+  nativeBuildInputs = lib.optional stdenvNoCC.isLinux autoPatchelfHook;
+  buildInputs = lib.optional stdenvNoCC.isLinux systemd ++ [
+    libusb1
+    libz
+  ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1cc60d579113..c9cd8b8ae593 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18595,6 +18595,8 @@ with pkgs;
 
   openocd = callPackage ../development/embedded/openocd { };
 
+  openocd-esp32 = callPackage ../by-name/es/esp-idf/openocd-esp32.nix { };
+
   openocd-rp2040 = openocd.overrideAttrs (old: {
     pname = "openocd-rp2040";
     src = fetchFromGitHub {
