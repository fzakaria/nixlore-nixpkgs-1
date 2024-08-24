From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/23] xtensa-esp-elf-gdb: init at 14.2_20240403
Date: Sat, 24 Aug 2024 11:26:51 +0000
Message-ID: <336992.patch.49e002c9123b@nixpkgs.nixlore.dev>
In-Reply-To: <336992@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992/commits/49e002c9123b1939f2078184bfa9c5664fcdf396
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/es/esp-idf/xtensa-esp-elf-gdb.nix | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/es/esp-idf/xtensa-esp-elf-gdb.nix

diff --git a/pkgs/by-name/es/esp-idf/xtensa-esp-elf-gdb.nix b/pkgs/by-name/es/esp-idf/xtensa-esp-elf-gdb.nix
new file mode 100644
index 000000000000..362d3645faf6
--- /dev/null
+++ b/pkgs/by-name/es/esp-idf/xtensa-esp-elf-gdb.nix
@@ -0,0 +1,33 @@
+{
+  autoPatchelfHook,
+  fetchurl,
+  lib,
+  python3,
+  sourceInfo ?
+    (builtins.fromJSON (builtins.readFile ./source-info.json))
+    .tools.${stdenvNoCC.system}.xtensa-esp-elf-gdb,
+  stdenvNoCC,
+}:
+stdenvNoCC.mkDerivation {
+  inherit (sourceInfo) pname version;
+  src = fetchurl { inherit (sourceInfo) name url sha256; };
+
+  dontBuild = true;
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -R include lib package.json share $out
+    # avoid xtensa-esp-elf-gdb-3.X for other python versions
+    cp \
+      bin/xtensa-esp-elf-gdb-3.${python3.sourceVersion.minor} \
+      bin/xtensa-esp-elf-gdb-add-index \
+      bin/xtensa-esp-elf-gdb-no-python \
+      bin/xtensa-esp-elf-gprof \
+      bin/xtensa-esp32-elf-gdb \
+      bin/xtensa-esp32s2-elf-gdb \
+      bin/xtensa-esp32s3-elf-gdb \
+      $out/bin
+  '';
+
+  nativeBuildInputs = lib.optional stdenvNoCC.isLinux autoPatchelfHook;
+  buildInputs = [ python3 ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 497a299df777..b7b7689a74e4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24295,6 +24295,8 @@ with pkgs;
 
   xlslib = callPackage ../development/libraries/xlslib { };
 
+  xtensa-esp-elf-gdb = callPackage ../by-name/es/esp-idf/xtensa-esp-elf-gdb.nix { };
+
   xtensor = callPackage ../development/libraries/xtensor { };
 
   xtl = callPackage ../development/libraries/xtl { };
