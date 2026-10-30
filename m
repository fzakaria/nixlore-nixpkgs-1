From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] skippy: init at 0.80.13
Date: Fri, 30 Oct 2026 23:26:46 +0000
Message-ID: <581182.patch.b2c6836927c7@nixpkgs.nixlore.dev>
In-Reply-To: <581182@nixpkgs.nixlore.dev>
References: <581182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581182/commits/b2c6836927c7ff6f4f537b92ee5d408e17ec8544
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (gemini-2.5-pro)
Assisted-by: Antigravity (Gemini 4 Carbon)
Assisted-by: Claude Code (claude-opus-5-5)
---
 .../sk/skippy-native-runtime/package.nix      |   4 +-
 pkgs/by-name/sk/skippy/package.nix            | 162 ++++++++++++++++++
 2 files changed, 164 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/sk/skippy/package.nix

diff --git a/pkgs/by-name/sk/skippy-native-runtime/package.nix b/pkgs/by-name/sk/skippy-native-runtime/package.nix
index 1d2591179b6e..ef765c0de7cd 100644
--- a/pkgs/by-name/sk/skippy-native-runtime/package.nix
+++ b/pkgs/by-name/sk/skippy-native-runtime/package.nix
@@ -293,8 +293,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Patched llama.cpp libraries that Skippy and MeshLLM load for inference (${backend} backend)";
     longDescription = ''
-      The inference engine of mesh-llm, which bundles it; install mesh-llm
-      instead. The backend is chosen with `cudaSupport`, `rocmSupport`,
+      The inference engine of skippy and mesh-llm, which bundle it; install
+      those instead. The backend is chosen with `cudaSupport`, `rocmSupport`,
       `vulkanSupport` and `metalSupport` (the default on macOS), otherwise
       it is CPU only.
     '';
diff --git a/pkgs/by-name/sk/skippy/package.nix b/pkgs/by-name/sk/skippy/package.nix
new file mode 100644
index 000000000000..3a32b5d61838
--- /dev/null
+++ b/pkgs/by-name/sk/skippy/package.nix
@@ -0,0 +1,162 @@
+{
+  lib,
+  rustPlatform,
+  aws-lc,
+  buildPackages,
+  curl,
+  fetchurl,
+  jq,
+  makeBinaryWrapper,
+  oniguruma,
+  pkg-config,
+  runCommand,
+  versionCheckHook,
+  mesh-llm,
+  skippy-native-runtime,
+}:
+
+let
+  runtime = skippy-native-runtime;
+  # Where skippy finds the bundle, and what it needs it to know.
+  runtimeEnvironment = runtime.hostEnvironment // {
+    SKIPPY_NATIVE_RUNTIME_BUNDLE_DIR = "${runtime}/share/mesh-llm/runtimes";
+  };
+  # The GPU-detection programs mesh-llm runs, which come from the same Skippy crates.
+  inherit (mesh-llm) runtimePrograms;
+  # GPU runtimes on Linux require a matching device at startup.
+  gpuRuntime =
+    !lib.elem runtime.backend [
+      "cpu"
+      "metal"
+    ];
+in
+# nixpkgs-update: no auto update
+# mesh-llm's update script updates the Skippy release it pins.
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "skippy";
+
+  __structuredAttrs = true;
+  # The release the runtime is built from.
+  inherit (runtime) version;
+  src = runtime.skippySrc;
+
+  cargoHash = "sha256-gU/Z8oAhw7+cwEZffXyUwq48Y6NnKGhLnai3nbuYjv4=";
+
+  # skippy-cli, the workspace's default member.
+  cargoBuildFlags = [
+    "--bin"
+    "skippy"
+  ];
+  # Load the runtime from a bundle instead of linking llama.cpp statically.
+  buildFeatures = [ "dynamic-native-runtime" ];
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    pkg-config
+  ];
+
+  # Found through pkg-config by aws-lc-sys and tokenizers' onig_sys.
+  buildInputs = [
+    aws-lc
+    oniguruma
+  ];
+
+  postPatch = ''
+    # Upstream's cargo config routes builds through its own linker drivers.
+    rm .cargo/config.toml
+  '';
+
+  env = {
+    RUSTONIG_SYSTEM_LIBONIG = true;
+    # nixpkgs' protoc instead of the prebuilt one from protoc-bin-vendored.
+    PROTOC = lib.getExe' buildPackages.protobuf "protoc";
+  };
+
+  # Some tests start servers on 127.0.0.1.
+  __darwinAllowLocalNetworking = true;
+
+  postInstall = ''
+    wrapProgram $out/bin/skippy ${
+      lib.escapeShellArgs (
+        lib.concatLists (
+          lib.mapAttrsToList (name: value: [
+            "--set-default"
+            name
+            value
+          ]) runtimeEnvironment
+        )
+        ++ lib.optionals (runtimePrograms != [ ]) [
+          "--prefix"
+          "PATH"
+          ":"
+          (lib.makeBinPath runtimePrograms)
+        ]
+      )
+    }
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.tests = lib.optionalAttrs (!gpuRuntime) {
+    # Serves a model with the bundled runtime, offline, and completes a prompt.
+    serve =
+      runCommand "skippy-serve"
+        {
+          nativeBuildInputs = [
+            finalAttrs.finalPackage
+            curl
+            jq
+          ];
+          # The 1 MB model of the NixOS test.
+          model = fetchurl {
+            url = "https://huggingface.co/ggml-org/models-moved/resolve/499bc8821c6b12b4e53c5bffcb21ec206f212d81/tinyllamas/stories260K.gguf";
+            hash = "sha256-Jwy6G9UQn0LQM1D2BAYCRWBGTbFzwOOH2R8EJtO9JW0=";
+          };
+          __darwinAllowLocalNetworking = true;
+        }
+        ''
+          export HOME=$TMPDIR/home XDG_CACHE_HOME=$TMPDIR/cache
+          # Metal can't create a command queue in the Darwin sandbox; run on the
+          # CPU, as llama-cpp's tests do.
+          export GGML_METAL_DEVICES=0
+          skippy serve --model "$model" --bind-addr 127.0.0.1:19337 > serve.log 2>&1 &
+          pid=$!
+          trap '[ -e $out ] || cat serve.log' EXIT
+          for i in $(seq 240); do
+            curl -fsS http://127.0.0.1:19337/v1/models 2>/dev/null | grep -q '"id"' && break
+            kill -0 $pid || { echo "skippy exited before serving" >&2; exit 1; }
+            [ $i -lt 240 ] || { echo "skippy listed no model within 2 minutes" >&2; exit 1; }
+            sleep 0.5
+          done
+          id=$(curl -fsS http://127.0.0.1:19337/v1/models | jq -r '.data[0].id')
+          curl -fsS http://127.0.0.1:19337/v1/completions -H 'Content-Type: application/json' \
+            -d "{\"model\": \"$id\", \"prompt\": \"Once upon a time\", \"max_tokens\": 8}" \
+            | jq -e '.choices[0].text | length > 0'
+          kill -INT $pid
+          timeout 30 tail --pid=$pid -f /dev/null || { echo "skippy did not stop after SIGINT" >&2; exit 1; }
+          touch $out
+        '';
+  };
+
+  meta = {
+    description = "Serve a language model locally behind OpenAI- and Anthropic-compatible APIs";
+    longDescription = ''
+      Skippy is the model-serving engine of MeshLLM, usable on its own: it
+      downloads models, sizes the context to the available memory and serves
+      one model on this machine. By default it bundles the Metal runtime on
+      macOS and the CPU runtime on Linux; GPU backends on Linux are enabled
+      with the nixpkgs settings `cudaSupport` (unfree) or `rocmSupport`, and
+      Vulkan with an overlay that sets `vulkanSupport = true` on
+      skippy-native-runtime.
+    '';
+    homepage = "https://github.com/Mesh-LLM/skippy";
+    inherit (runtime.meta) changelog platforms badPlatforms;
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ kleinbem ];
+    mainProgram = "skippy";
+  };
+})
