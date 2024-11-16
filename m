From: "eymeric" <eymericdechelette@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter_rust_bridge_codegen: init a 2.6.0
Date: Sat, 16 Nov 2024 21:42:58 +0000
Message-ID: <356576.patch.de031293aa0f@nixpkgs.nixlore.dev>
In-Reply-To: <356576@nixpkgs.nixlore.dev>
References: <356576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356576/commits/de031293aa0fa9042e2b643f8326e7fd4cd7f91b
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flutter_rust_bridge_codegen/package.nix   | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/fl/flutter_rust_bridge_codegen/package.nix

diff --git a/pkgs/by-name/fl/flutter_rust_bridge_codegen/package.nix b/pkgs/by-name/fl/flutter_rust_bridge_codegen/package.nix
new file mode 100644
index 000000000000..096368cba962
--- /dev/null
+++ b/pkgs/by-name/fl/flutter_rust_bridge_codegen/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  cargo-expand,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "flutter_rust_bridge_codegen";
+  version = "2.6.0";
+
+  src = fetchFromGitHub {
+    owner = "fzyzcjy";
+    repo = "flutter_rust_bridge";
+    rev = "v${version}";
+    hash = "sha256-SGbl1l2jtANO9QMNz9GDXI794RY/K+ldpmDxLkqAa+Y=";
+    fetchSubmodules = true;
+  };
+
+  cargoHash = "sha256-b+duVR3vn1HrhUcVucHfzjTDhbru3+IYVNS3ji6LGto=";
+  cargoBuildFlags = "--package flutter_rust_bridge_codegen";
+  cargoTestFlags = "--package flutter_rust_bridge_codegen";
+
+  # needed to get tests running
+  nativeBuildInputs = [ cargo-expand ];
+
+  # needed to run text (see https://github.com/fzyzcjy/flutter_rust_bridge/blob/ae970bfafdf80b9eb283a2167b972fb2e6504511/frb_codegen/src/library/utils/logs.rs#L43)
+  logLevel = "debug";
+  checkFlags = [
+    # Disabled because these tests need a different version of anyhow than the package itself
+    "--skip=tests::test_execute_generate_on_frb_example_dart_minimal"
+    "--skip=tests::test_execute_generate_on_frb_example_pure_dart"
+  ];
+
+  meta = {
+    mainProgram = "flutter_rust_bridge_codegen";
+    description = "Flutter/Dart <-> Rust binding generator, feature-rich, but seamless and simple";
+    homepage = "https://fzyzcjy.github.io/flutter_rust_bridge";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.eymeric ];
+  };
+}
