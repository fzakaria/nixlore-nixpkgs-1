From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/23] esp32ulp-elf: init at 2.38_20240113
Date: Sat, 24 Aug 2024 11:26:45 +0000
Message-ID: <336992.patch.5bc285b30ea1@nixpkgs.nixlore.dev>
In-Reply-To: <336992@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992/commits/5bc285b30ea157af83baaba48e4125ac9ffe24a4
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/esp-idf/esp32ulp-elf.nix | 17 +++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/by-name/es/esp-idf/esp32ulp-elf.nix

diff --git a/pkgs/by-name/es/esp-idf/esp32ulp-elf.nix b/pkgs/by-name/es/esp-idf/esp32ulp-elf.nix
new file mode 100644
index 000000000000..a8649088842e
--- /dev/null
+++ b/pkgs/by-name/es/esp-idf/esp32ulp-elf.nix
@@ -0,0 +1,17 @@
+{
+  autoPatchelfHook,
+  fetchurl,
+  lib,
+  sourceInfo ?
+    (builtins.fromJSON (builtins.readFile ./source-info.json)).tools.${stdenvNoCC.system}.esp32ulp-elf,
+  stdenvNoCC,
+}:
+stdenvNoCC.mkDerivation {
+  inherit (sourceInfo) pname version;
+  src = fetchurl { inherit (sourceInfo) name url sha256; };
+
+  dontBuild = true;
+  installPhase = "cp -R . $out";
+
+  nativeBuildInputs = lib.optional stdenvNoCC.isLinux autoPatchelfHook;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8661056076ab..1cc60d579113 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29735,6 +29735,8 @@ with pkgs;
 
   esp-rom-elfs = callPackage ../by-name/es/esp-idf/esp-rom-elfs.nix { };
 
+  esp32ulp-elf = callPackage ../by-name/es/esp-idf/esp32ulp-elf.nix { };
+
   espeak-classic = callPackage ../applications/audio/espeak { };
 
   espeak-ng = callPackage ../applications/audio/espeak-ng {
