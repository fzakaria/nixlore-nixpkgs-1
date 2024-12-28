From: "moni-dz" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] elf2uf2-rs: move to by-name
Date: Sat, 28 Dec 2024 12:44:37 +0000
Message-ID: <368805.patch.cd3f0d979c13@nixpkgs.nixlore.dev>
In-Reply-To: <368805@nixpkgs.nixlore.dev>
References: <368805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368805/commits/cd3f0d979c1398388200e8313111bc94e0fd03d7
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elf2uf2-rs/package.nix        | 28 +++++++++++++++++++
 .../embedded/elf2uf2-rs/default.nix           | 28 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 28 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/by-name/el/elf2uf2-rs/package.nix
 delete mode 100644 pkgs/development/embedded/elf2uf2-rs/default.nix

diff --git a/pkgs/by-name/el/elf2uf2-rs/package.nix b/pkgs/by-name/el/elf2uf2-rs/package.nix
new file mode 100644
index 000000000000..1191c68c9fd7
--- /dev/null
+++ b/pkgs/by-name/el/elf2uf2-rs/package.nix
@@ -0,0 +1,28 @@
+{ lib, stdenv, rustPlatform, fetchCrate, pkg-config, udev }:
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
+  cargoHash = "sha256-TBH3pLB6vQVGnfShLtFPNKjciuUIuTkvp3Gayzo+X9E=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = lib.optional stdenv.hostPlatform.isLinux udev;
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
index 1191c68c9fd7..000000000000
--- a/pkgs/development/embedded/elf2uf2-rs/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, stdenv, rustPlatform, fetchCrate, pkg-config, udev }:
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
-  cargoHash = "sha256-TBH3pLB6vQVGnfShLtFPNKjciuUIuTkvp3Gayzo+X9E=";
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = lib.optional stdenv.hostPlatform.isLinux udev;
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
index c5489cfd03da..b684fcbd661f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8059,8 +8059,6 @@ with pkgs;
 
   edb = libsForQt5.callPackage ../development/tools/misc/edb { };
 
-  elf2uf2-rs = callPackage ../development/embedded/elf2uf2-rs {};
-
   license_finder = callPackage ../development/tools/license_finder { };
 
   # NOTE: Override and set useIcon = false to use Awk instead of Icon.
