From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mesh-llm-ffi: init at 0.81.0
Date: Wed, 04 Nov 2026 01:02:30 +0000
Message-ID: <582939.patch.46654004ea96@nixpkgs.nixlore.dev>
In-Reply-To: <582939@nixpkgs.nixlore.dev>
References: <582939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582939/commits/46654004ea96fcc163a6a82644ad741ac4769d99
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (gemini-2.5-pro)
Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/me/mesh-llm-ffi/package.nix | 59 ++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/me/mesh-llm-ffi/package.nix

diff --git a/pkgs/by-name/me/mesh-llm-ffi/package.nix b/pkgs/by-name/me/mesh-llm-ffi/package.nix
new file mode 100644
index 000000000000..694833d4125b
--- /dev/null
+++ b/pkgs/by-name/me/mesh-llm-ffi/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  pkg-config,
+  mesh-llm,
+}:
+
+# nixpkgs-update: no auto update
+# mesh-llm's update script updates the release.
+rustPlatform.buildRustPackage {
+  pname = "mesh-llm-ffi";
+
+  __structuredAttrs = true;
+
+  inherit (mesh-llm)
+    version
+    src
+    cargoDeps
+    postPatch
+    env
+    buildInputs
+    ;
+
+  cargoBuildFlags = [
+    "--package"
+    "mesh-llm-ffi"
+  ];
+  # As upstream's mesh/scripts/package-native-sdk.sh; the feature is still empty in 0.81.0.
+  buildNoDefaultFeatures = true;
+  buildFeatures = [ "embedded-runtime" ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  # mesh-llm runs the workspace's tests, this crate's included.
+  doCheck = false;
+
+  # Only the shared library the SDKs load; cargo's install would also ship the
+  # static library and rlib the crate builds.
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 target/*/release/libmeshllm_ffi${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/libmeshllm_ffi${stdenv.hostPlatform.extensions.sharedLibrary}
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Native FFI bridge for MeshLLM language bindings";
+    homepage = "https://github.com/Mesh-LLM/mesh-llm";
+    inherit (mesh-llm.meta) changelog;
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ kleinbem ];
+    inherit (mesh-llm.meta) platforms;
+  };
+}
