From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/23] riscv32-esp-elf: init at 13.2.0_20240530
Date: Sat, 24 Aug 2024 11:26:50 +0000
Message-ID: <336992.patch.5bd48756162f@nixpkgs.nixlore.dev>
In-Reply-To: <336992@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992/commits/5bd48756162f2db05ad9c5cf1d305d58165380ea
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/esp-idf/riscv32-esp-elf.nix | 27 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/es/esp-idf/riscv32-esp-elf.nix

diff --git a/pkgs/by-name/es/esp-idf/riscv32-esp-elf.nix b/pkgs/by-name/es/esp-idf/riscv32-esp-elf.nix
new file mode 100644
index 000000000000..ae852750a6ef
--- /dev/null
+++ b/pkgs/by-name/es/esp-idf/riscv32-esp-elf.nix
@@ -0,0 +1,27 @@
+{
+  autoPatchelfHook,
+  darwin,
+  fetchurl,
+  lib,
+  sourceInfo ?
+    (builtins.fromJSON (builtins.readFile ./source-info.json)).tools.${stdenv.system}.riscv32-esp-elf,
+  stdenv,
+}:
+stdenv.mkDerivation {
+  inherit (sourceInfo) pname version;
+  src = fetchurl { inherit (sourceInfo) name url sha256; };
+
+  dontBuild = true;
+  installPhase = "cp -R . $out";
+
+  preFixup = lib.optionalString stdenv.isDarwin ''
+    for lib in $out/libexec/gcc/riscv32-esp-elf/${builtins.head (lib.splitString "_" sourceInfo.version)}/*.so
+    do install_name_tool -id $lib $lib
+    done
+  '';
+
+  nativeBuildInputs =
+    lib.optional stdenv.isLinux autoPatchelfHook
+    ++ lib.optional stdenv.isDarwin darwin.autoSignDarwinBinariesHook;
+  buildInputs = [ stdenv.cc.cc.lib ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c1facd18170f..497a299df777 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27063,6 +27063,8 @@ with pkgs;
 
   riscv-pk = callPackage ../misc/riscv-pk { };
 
+  riscv32-esp-elf = callPackage ../by-name/es/esp-idf/riscv32-esp-elf.nix { };
+
   riscv32-esp-elf-gdb = callPackage ../by-name/es/esp-idf/riscv32-esp-elf-gdb.nix { };
 
   ristate = callPackage ../tools/misc/ristate { };
