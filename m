From: "Luna Simons" <luna@bddvlpr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasm-pkg-tools: init at 0.10.0
Date: Tue, 06 May 2025 12:58:59 +0000
Message-ID: <404629.patch.853d189671db@nixpkgs.nixlore.dev>
In-Reply-To: <404629@nixpkgs.nixlore.dev>
References: <404629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404629/commits/853d189671db54d9a8e9d449af16c17f15f64ce4
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasm-pkg-tools/package.nix | 44 ++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/wa/wasm-pkg-tools/package.nix

diff --git a/pkgs/by-name/wa/wasm-pkg-tools/package.nix b/pkgs/by-name/wa/wasm-pkg-tools/package.nix
new file mode 100644
index 000000000000..222c743a97b5
--- /dev/null
+++ b/pkgs/by-name/wa/wasm-pkg-tools/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "wasm-pkg-tools";
+  version = "0.10.0";
+
+  src = fetchFromGitHub {
+    owner = "bytecodealliance";
+    repo = "wasm-pkg-tools";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VZ+rUZi6o2onMFxK/BMyi6ZjuDS0taJh5w3r33KCZTU=";
+  };
+
+  cargoHash = "sha256-dHhJT/edEYagLQoUcXCLPA4fUJdN9ZoOITLpWAH5p/0=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  checkFlags = [
+    "--skip=build_and_publish_with_metadata"
+    "--skip=publish_and_fetch_smoke_test"
+    "--skip=test_fetch::case_1::output_1_OutputType__Wasm"
+    "--skip=test_fetch::case_1::output_2_OutputType__Wit"
+    "--skip=test_fetch::case_2::output_1_OutputType__Wasm"
+    "--skip=test_fetch::case_2::output_2_OutputType__Wit"
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/wkg";
+
+  meta = {
+    description = "Tools to package up WebAssembly components";
+    homepage = "https://github.com/bytecodealliance/wasm-pkg-tools";
+    changelog = "https://github.com/bytecodealliance/wasm-pkg-tools/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bddvlpr ];
+    mainProgram = "wkg";
+  };
+})
