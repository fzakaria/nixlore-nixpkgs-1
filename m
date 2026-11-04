From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.mesh-llm: init at 0.76.1
Date: Wed, 04 Nov 2026 01:02:31 +0000
Message-ID: <582939.patch.dd8e55993b69@nixpkgs.nixlore.dev>
In-Reply-To: <582939@nixpkgs.nixlore.dev>
References: <582939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582939/commits/dd8e55993b691c354f0b93af805c72ea9d7ec23c
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (gemini-2.5-pro)
Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/mesh-llm/default.nix       | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/mesh-llm/default.nix

diff --git a/pkgs/development/python-modules/mesh-llm/default.nix b/pkgs/development/python-modules/mesh-llm/default.nix
new file mode 100644
index 000000000000..7fd0d4377189
--- /dev/null
+++ b/pkgs/development/python-modules/mesh-llm/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  hatchling,
+  mesh-llm-ffi,
+  pytestCheckHook,
+}:
+
+# nixpkgs-update: no auto update
+# Follows the mesh-llm release, which mesh-llm's update script updates.
+buildPythonPackage {
+  pname = "mesh-llm";
+  # The SDK ships with each MeshLLM release but has its own version
+  # (mesh/sdk/python/pyproject.toml). Its generated bindings must match
+  # mesh-llm-ffi's native library, so it builds from the same release source.
+  version = "0.76.1";
+  inherit (mesh-llm-ffi) src;
+  pyproject = true;
+
+  sourceRoot = "${mesh-llm-ffi.src.name}/mesh/sdk/python";
+
+  build-system = [
+    hatchling
+  ];
+
+  preBuild = ''
+    cp ${mesh-llm-ffi}/lib/libmeshllm_ffi${stdenv.hostPlatform.extensions.sharedLibrary} \
+      src/meshllm/_generated/libuniffi${stdenv.hostPlatform.extensions.sharedLibrary}
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # The tests put src/ first on sys.path; without it they import the installed package.
+  preCheck = ''
+    rm -r src
+  '';
+
+  pythonImportsCheck = [ "meshllm" ];
+
+  meta = {
+    description = "Python SDK and in-process native node for the MeshLLM mesh";
+    longDescription = ''
+      Client mode needs no model runtime. To serve models, set the variables in
+      `mesh-llm.passthru.runtimeEnvironment` (`MESH_LLM_NATIVE_RUNTIME_BUNDLE_DIR`)
+      to use the runtimes built by Nixpkgs; upstream's prebuilt runtimes don't run
+      on NixOS.
+    '';
+    homepage = "https://github.com/Mesh-LLM/mesh-llm/tree/main/mesh/sdk/python";
+    inherit (mesh-llm-ffi.meta) changelog platforms;
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ kleinbem ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 656f9a5ab5f3..4ff5ac2c2149 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11005,6 +11005,8 @@ self: super: with self; {
 
   meross-iot = callPackage ../development/python-modules/meross-iot { };
 
+  mesh-llm = callPackage ../development/python-modules/mesh-llm { };
+
   meshcat = callPackage ../development/python-modules/meshcat { };
 
   meshcore = callPackage ../development/python-modules/meshcore { };
