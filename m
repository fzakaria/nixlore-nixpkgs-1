From: "Avraham Ben Aram" <avrahambenaramsouza@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evremap: init at unstable-2024-03-11
Date: Mon, 11 Mar 2024 23:12:11 +0000
Message-ID: <295153.patch.4ad5de101d5f@nixpkgs.nixlore.dev>
In-Reply-To: <295153@nixpkgs.nixlore.dev>
References: <295153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295153/commits/4ad5de101d5fc77c0343c8c32c83e1f137b54e43
X-GitHub-Login: avrahambenaram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/evremap/default.nix | 37 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/tools/inputmethods/evremap/default.nix

diff --git a/pkgs/tools/inputmethods/evremap/default.nix b/pkgs/tools/inputmethods/evremap/default.nix
new file mode 100644
index 000000000000..407e24efd3d7
--- /dev/null
+++ b/pkgs/tools/inputmethods/evremap/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, libevdev
+, pkg-config
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "evremap";
+  version = "unstable-2024-03-11";
+
+  src = fetchFromGitHub {
+    owner = "wez";
+    repo = "evremap";
+    rev = "d0e8eb231fdeaf9c6457b36c1f04164150a82ad0";
+    hash = "sha256-FRUJ2n6+/7xLHVFTC+iSaigwhy386jXccukoMiRD+bw=";
+  };
+  cargoLock.lockFile = "${src}/Cargo.lock";
+
+  nativeBuildInputs = [
+    libevdev
+    pkg-config
+  ];
+
+  cargoHash = lib.fakeHash;
+  cargoBuildFlags = [ "--release" "--all-features" ];
+
+  RUSTUP_TOOLCHAIN = "stable";
+  PKG_CONFIG_PATH = "${libevdev}/lib/pkgconfig";
+
+  meta = with lib; {
+    description = "A keyboard input remapper for Linux/Wayland systems, written by @wez";
+    homepage = https://github.com/wez/evremap;
+    license = licenses.mit;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ae6de2f99b33..6e09049e3d67 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6933,6 +6933,8 @@ with pkgs;
 
   evdevremapkeys = callPackage ../tools/inputmethods/evdevremapkeys { };
 
+  evremap = callPackage ../tools/inputmethods/evremap { };
+
   evsieve = callPackage ../tools/inputmethods/evsieve { };
 
   eyedropper = callPackage ../applications/graphics/eyedropper { };
