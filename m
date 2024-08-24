From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/23] qemu-riscv32: init at 8.2.0-20240122
Date: Sat, 24 Aug 2024 11:26:47 +0000
Message-ID: <336992.patch.8168eb890c52@nixpkgs.nixlore.dev>
In-Reply-To: <336992@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992/commits/8168eb890c52f8f88796bb84143ff27a21a604ad
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/esp-idf/qemu-riscv32.nix | 43 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/es/esp-idf/qemu-riscv32.nix

diff --git a/pkgs/by-name/es/esp-idf/qemu-riscv32.nix b/pkgs/by-name/es/esp-idf/qemu-riscv32.nix
new file mode 100644
index 000000000000..51a5e8ada57b
--- /dev/null
+++ b/pkgs/by-name/es/esp-idf/qemu-riscv32.nix
@@ -0,0 +1,43 @@
+{
+  autoPatchelfHook,
+  fetchurl,
+  glib,
+  lib,
+  libgcrypt,
+  libslirp,
+  libz,
+  SDL2,
+  sourceInfo ?
+    (builtins.fromJSON (builtins.readFile ./source-info.json)).tools.${stdenv.system}.qemu-riscv32,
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
+    install_name_tool \
+      -change \
+        /opt/homebrew/opt/libgcrypt/lib/libgcrypt.20.dylib \
+        ${lib.getLib libgcrypt}/lib/libgcrypt.20.dylib \
+      -change \
+        /opt/homebrew/opt/sdl2/lib/libSDL2-2.0.0.dylib \
+        ${lib.getLib SDL2}/lib/libSDL2-2.0.0.dylib \
+      -change \
+        /opt/homebrew/opt/libslirp/lib/libslirp.0.dylib \
+        ${lib.getLib libslirp}/lib/libslirp.0.dylib \
+      $out/bin/qemu-system-riscv32
+  '';
+
+  nativeBuildInputs = lib.optional stdenv.isLinux autoPatchelfHook;
+  buildInputs = [
+    glib
+    libgcrypt
+    libslirp
+    libz
+    SDL2
+  ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c9cd8b8ae593..c465e3ece19c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32969,6 +32969,8 @@ with pkgs;
     userOnly = true;
   };
 
+  qemu-riscv32 = callPackage ../by-name/es/esp-idf/qemu-riscv32.nix { };
+
   canokey-qemu = callPackage ../applications/virtualization/qemu/canokey-qemu.nix { };
 
   wrapQemuBinfmtP = callPackage ../applications/virtualization/qemu/binfmt-p-wrapper.nix { };
