From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/23] qemu-xtensa: init at 8.2.0-20240122
Date: Sat, 24 Aug 2024 11:26:48 +0000
Message-ID: <336992.patch.7770b926e441@nixpkgs.nixlore.dev>
In-Reply-To: <336992@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992/commits/7770b926e441619340e956844d7d7a7ae33046b2
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/esp-idf/qemu-xtensa.nix | 43 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/es/esp-idf/qemu-xtensa.nix

diff --git a/pkgs/by-name/es/esp-idf/qemu-xtensa.nix b/pkgs/by-name/es/esp-idf/qemu-xtensa.nix
new file mode 100644
index 000000000000..a79af9455bdc
--- /dev/null
+++ b/pkgs/by-name/es/esp-idf/qemu-xtensa.nix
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
+    (builtins.fromJSON (builtins.readFile ./source-info.json)).tools.${stdenv.system}.qemu-xtensa,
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
+      $out/bin/qemu-system-xtensa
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
index c465e3ece19c..823b60462f97 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32971,6 +32971,8 @@ with pkgs;
 
   qemu-riscv32 = callPackage ../by-name/es/esp-idf/qemu-riscv32.nix { };
 
+  qemu-xtensa = callPackage ../by-name/es/esp-idf/qemu-xtensa.nix { };
+
   canokey-qemu = callPackage ../applications/virtualization/qemu/canokey-qemu.nix { };
 
   wrapQemuBinfmtP = callPackage ../applications/virtualization/qemu/binfmt-p-wrapper.nix { };
