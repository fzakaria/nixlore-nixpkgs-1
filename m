From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/23] riscv32-esp-elf-gdb: init at 14.2_20240403
Date: Sat, 24 Aug 2024 11:26:49 +0000
Message-ID: <336992.patch.dc847eea09c6@nixpkgs.nixlore.dev>
In-Reply-To: <336992@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992/commits/dc847eea09c6cecdf6fdca8ec17f581b38373dfe
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../es/esp-idf/riscv32-esp-elf-gdb.nix        | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/es/esp-idf/riscv32-esp-elf-gdb.nix

diff --git a/pkgs/by-name/es/esp-idf/riscv32-esp-elf-gdb.nix b/pkgs/by-name/es/esp-idf/riscv32-esp-elf-gdb.nix
new file mode 100644
index 000000000000..c9d408085e8e
--- /dev/null
+++ b/pkgs/by-name/es/esp-idf/riscv32-esp-elf-gdb.nix
@@ -0,0 +1,31 @@
+{
+  autoPatchelfHook,
+  fetchurl,
+  lib,
+  python3,
+  sourceInfo ?
+    (builtins.fromJSON (builtins.readFile ./source-info.json))
+    .tools.${stdenvNoCC.system}.riscv32-esp-elf-gdb,
+  stdenvNoCC,
+}:
+stdenvNoCC.mkDerivation {
+  inherit (sourceInfo) pname version;
+  src = fetchurl { inherit (sourceInfo) name url sha256; };
+
+  dontBuild = true;
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -R include package.json share $out
+    # avoid riscv32-esp-elf-gdb-3.X for other python versions
+    cp \
+      bin/riscv32-esp-elf-gdb \
+      bin/riscv32-esp-elf-gdb-3.${python3.sourceVersion.minor} \
+      bin/riscv32-esp-elf-gdb-add-index \
+      bin/riscv32-esp-elf-gdb-no-python \
+      bin/riscv32-esp-elf-gprof \
+      $out/bin
+  '';
+
+  nativeBuildInputs = lib.optional stdenvNoCC.isLinux autoPatchelfHook;
+  buildInputs = [ python3 ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 823b60462f97..c1facd18170f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27063,6 +27063,8 @@ with pkgs;
 
   riscv-pk = callPackage ../misc/riscv-pk { };
 
+  riscv32-esp-elf-gdb = callPackage ../by-name/es/esp-idf/riscv32-esp-elf-gdb.nix { };
+
   ristate = callPackage ../tools/misc/ristate { };
 
   roccat-tools = callPackage ../os-specific/linux/roccat-tools { };
