From: "eymeric" <eymericdechelette@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter_rust_bridge_codegen: init a 2.6.0
Date: Thu, 14 Nov 2024 11:32:35 +0000
Message-ID: <355888.patch.806bc3ef482a@nixpkgs.nixlore.dev>
In-Reply-To: <355888@nixpkgs.nixlore.dev>
References: <355888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355888/commits/806bc3ef482a4141431b07327cf79b1c06cc63a8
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
index 000000000000..9df9e77cccb5
--- /dev/null
+++ b/pkgs/by-name/fl/flutter_rust_bridge_codegen/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  flutter,
+  cargo-expand,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "flutter_rust_bridge_codegen";
+  version = "2.6.0";
+
+  src = fetchFromGitHub {
+    owner = "fzyzcjy";
+    repo = "flutter_rust_bridge";
+    rev = "v${version}";
+    hash = "sha256-U7Z349D3U83YLrcwSh2zMTNPScxtXpEM2n/H/S0RqhY=";
+  };
+
+  cargoHash = "sha256-b+duVR3vn1HrhUcVucHfzjTDhbru3+IYVNS3ji6LGto=";
+  cargoTestFlags = "--package ${pname}";
+  cargoBuildFlags = "--package ${pname}";
+
+  nativeBuildInputs = [ cargo-expand ];
+  buildInputs = [ flutter ];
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
+    description = "Flutter/Dart <-> Rust binding generator, feature-rich, but seamless and simple";
+    homepage = "https://fzyzcjy.github.io/flutter_rust_bridge/";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.eymeric ];
+  };
+}
