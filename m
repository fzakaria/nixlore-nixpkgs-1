From: "moni" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] elf2uf2-rs: move to by-name
Date: Mon, 02 Dec 2024 20:47:52 +0000
Message-ID: <361211.patch.e968cf7ca0de@nixpkgs.nixlore.dev>
In-Reply-To: <361211@nixpkgs.nixlore.dev>
References: <361211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361211/commits/e968cf7ca0de1f18e6d90259b1efe29e19b36dc8
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elf2uf2-rs/package.nix        | 33 +++++++++++++++++++
 .../embedded/elf2uf2-rs/default.nix           | 33 -------------------
 pkgs/top-level/all-packages.nix               |  4 ---
 3 files changed, 33 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/el/elf2uf2-rs/package.nix
 delete mode 100644 pkgs/development/embedded/elf2uf2-rs/default.nix

diff --git a/pkgs/by-name/el/elf2uf2-rs/package.nix b/pkgs/by-name/el/elf2uf2-rs/package.nix
new file mode 100644
index 000000000000..239ffbbeb96b
--- /dev/null
+++ b/pkgs/by-name/el/elf2uf2-rs/package.nix
@@ -0,0 +1,33 @@
+{ lib, stdenv, rustPlatform, fetchCrate, pkg-config, udev, CoreFoundation, DiskArbitration, Foundation }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "elf2uf2-rs";
+  version = "2.0.0";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-cmiCOykORue0Cg2uUUWa/nXviX1ddbGNC5gRKe+1kYs=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = lib.optional stdenv.hostPlatform.isLinux udev
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      CoreFoundation
+      DiskArbitration
+      Foundation
+    ];
+
+  cargoHash = "sha256-TBH3pLB6vQVGnfShLtFPNKjciuUIuTkvp3Gayzo+X9E=";
+
+  meta = with lib; {
+    description = "Convert ELF files to UF2 for USB Flashing Bootloaders";
+    mainProgram = "elf2uf2-rs";
+    homepage = "https://github.com/JoNil/elf2uf2-rs";
+    license = with licenses; [ bsd0 ];
+    platforms = platforms.linux ++ platforms.darwin;
+    maintainers = with maintainers; [ polygon moni ];
+  };
+}
diff --git a/pkgs/development/embedded/elf2uf2-rs/default.nix b/pkgs/development/embedded/elf2uf2-rs/default.nix
deleted file mode 100644
index 239ffbbeb96b..000000000000
--- a/pkgs/development/embedded/elf2uf2-rs/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib, stdenv, rustPlatform, fetchCrate, pkg-config, udev, CoreFoundation, DiskArbitration, Foundation }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "elf2uf2-rs";
-  version = "2.0.0";
-
-  src = fetchCrate {
-    inherit pname version;
-    hash = "sha256-cmiCOykORue0Cg2uUUWa/nXviX1ddbGNC5gRKe+1kYs=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = lib.optional stdenv.hostPlatform.isLinux udev
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      CoreFoundation
-      DiskArbitration
-      Foundation
-    ];
-
-  cargoHash = "sha256-TBH3pLB6vQVGnfShLtFPNKjciuUIuTkvp3Gayzo+X9E=";
-
-  meta = with lib; {
-    description = "Convert ELF files to UF2 for USB Flashing Bootloaders";
-    mainProgram = "elf2uf2-rs";
-    homepage = "https://github.com/JoNil/elf2uf2-rs";
-    license = with licenses; [ bsd0 ];
-    platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ polygon moni ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f5025337999c..540e0d47c81a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8206,10 +8206,6 @@ with pkgs;
 
   edb = libsForQt5.callPackage ../development/tools/misc/edb { };
 
-  elf2uf2-rs = darwin.apple_sdk_11_0.callPackage ../development/embedded/elf2uf2-rs {
-    inherit (darwin.apple_sdk_11_0.frameworks) CoreFoundation DiskArbitration Foundation;
-  };
-
   license_finder = callPackage ../development/tools/license_finder { };
 
   # NOTE: Override and set useIcon = false to use Awk instead of Icon.
