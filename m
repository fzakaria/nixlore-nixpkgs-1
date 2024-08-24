From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/23] xtensa-esp-elf: init at 13.2.0_20240530
Date: Sat, 24 Aug 2024 11:26:52 +0000
Message-ID: <336992.patch.d1969d3f6ea9@nixpkgs.nixlore.dev>
In-Reply-To: <336992@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992/commits/d1969d3f6ea9c3eed5c30e0e113f524dd9d5dc68
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/esp-idf/xtensa-esp-elf.nix | 27 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/es/esp-idf/xtensa-esp-elf.nix

diff --git a/pkgs/by-name/es/esp-idf/xtensa-esp-elf.nix b/pkgs/by-name/es/esp-idf/xtensa-esp-elf.nix
new file mode 100644
index 000000000000..918db742f9c7
--- /dev/null
+++ b/pkgs/by-name/es/esp-idf/xtensa-esp-elf.nix
@@ -0,0 +1,27 @@
+{
+  autoPatchelfHook,
+  darwin,
+  fetchurl,
+  lib,
+  sourceInfo ?
+    (builtins.fromJSON (builtins.readFile ./source-info.json)).tools.${stdenv.system}.xtensa-esp-elf,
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
+    for lib in $out/lib/*.so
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
index b7b7689a74e4..b97e62e9c0bf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24295,6 +24295,8 @@ with pkgs;
 
   xlslib = callPackage ../development/libraries/xlslib { };
 
+  xtensa-esp-elf = callPackage ../by-name/es/esp-idf/xtensa-esp-elf.nix { };
+
   xtensa-esp-elf-gdb = callPackage ../by-name/es/esp-idf/xtensa-esp-elf-gdb.nix { };
 
   xtensor = callPackage ../development/libraries/xtensor { };
