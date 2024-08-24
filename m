From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/23] esp-rom-elfs: init at 20240305
Date: Sat, 24 Aug 2024 11:26:44 +0000
Message-ID: <336992.patch.b684e298651d@nixpkgs.nixlore.dev>
In-Reply-To: <336992@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992/commits/b684e298651dac5196f0c169c96ae4507eeb72a7
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/esp-idf/esp-rom-elfs.nix | 15 +++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/by-name/es/esp-idf/esp-rom-elfs.nix

diff --git a/pkgs/by-name/es/esp-idf/esp-rom-elfs.nix b/pkgs/by-name/es/esp-idf/esp-rom-elfs.nix
new file mode 100644
index 000000000000..be546a7b97e9
--- /dev/null
+++ b/pkgs/by-name/es/esp-idf/esp-rom-elfs.nix
@@ -0,0 +1,15 @@
+{
+  fetchurl,
+  sourceInfo ? (builtins.fromJSON (builtins.readFile ./source-info.json)).tools.any.esp-rom-elfs,
+  stdenvNoCC,
+}:
+stdenvNoCC.mkDerivation {
+  inherit (sourceInfo) pname version;
+  src = fetchurl { inherit (sourceInfo) name url sha256; };
+
+  # work around "unpacker appears to have produced no directories"
+  sourceRoot = ".";
+
+  dontBuild = true;
+  installPhase = "cp -R . $out";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7eda728bc7a7..8661056076ab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29733,6 +29733,8 @@ with pkgs;
 
   esp-clang = callPackage ../by-name/es/esp-idf/esp-clang.nix { };
 
+  esp-rom-elfs = callPackage ../by-name/es/esp-idf/esp-rom-elfs.nix { };
+
   espeak-classic = callPackage ../applications/audio/espeak { };
 
   espeak-ng = callPackage ../applications/audio/espeak-ng {
