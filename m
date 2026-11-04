From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mesh-llm-nodejs: init at 0.81.0
Date: Wed, 04 Nov 2026 01:02:32 +0000
Message-ID: <582939.patch.71a4cf253d97@nixpkgs.nixlore.dev>
In-Reply-To: <582939@nixpkgs.nixlore.dev>
References: <582939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582939/commits/71a4cf253d97dfda68f3165f3c027d1b741fed06
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (gemini-2.5-pro)
Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/me/mesh-llm-nodejs/package.nix | 92 +++++++++++++++++++++
 1 file changed, 92 insertions(+)
 create mode 100644 pkgs/by-name/me/mesh-llm-nodejs/package.nix

diff --git a/pkgs/by-name/me/mesh-llm-nodejs/package.nix b/pkgs/by-name/me/mesh-llm-nodejs/package.nix
new file mode 100644
index 000000000000..48df6c39cfe2
--- /dev/null
+++ b/pkgs/by-name/me/mesh-llm-nodejs/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  pkg-config,
+  nodejs,
+  writableTmpDirAsHomeHook,
+  mesh-llm,
+}:
+
+# nixpkgs-update: no auto update
+# mesh-llm's update script updates the release.
+rustPlatform.buildRustPackage {
+  pname = "mesh-llm-nodejs";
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
+    "mesh-llm-nodejs"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  # mesh-llm runs the workspace's tests, this crate's included.
+  doCheck = false;
+
+  installPhase = ''
+    runHook preInstall
+    sdk=$out/lib/node_modules/@mesh-llm/sdk
+    mkdir -p $sdk/native
+    # What package.json's "files" publishes, without console/: the release puts a
+    # prebuilt web console there, which nothing in the SDK reads.
+    cp LICENSE $sdk/
+    (cd mesh/sdk/node && cp -r package.json index.js index.d.ts inference.js models.js \
+      live-transcription.js memberships.js native-runtime.js README.md $sdk/)
+    install -Dm755 target/*/release/libmesh_llm_nodejs${stdenv.hostPlatform.extensions.sharedLibrary} \
+      $sdk/native/mesh_llm_nodejs.node
+    runHook postInstall
+  '';
+
+  # Some tests start an embedded node on 127.0.0.1.
+  __darwinAllowLocalNetworking = true;
+  # On Darwin, iroh's interface detection reads ICU data from the system, as for mesh-llm.
+  sandboxProfile = ''
+    (allow file-read* (subpath "/usr/share/icu"))
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    nodejs
+    writableTmpDirAsHomeHook
+  ];
+  # Upstream's test suite (npm test) against the installed package, which loads the addon.
+  installCheckPhase = ''
+    runHook preInstallCheck
+    cp -r $out/lib/node_modules/@mesh-llm/sdk $TMPDIR/sdk
+    chmod -R u+w $TMPDIR/sdk
+    cp -r mesh/sdk/node/test $TMPDIR/sdk/
+    (cd $TMPDIR/sdk && node --test test/*.test.js)
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Node.js and TypeScript SDK with the native addon for MeshLLM";
+    longDescription = ''
+      By default the SDK downloads upstream's prebuilt llama.cpp runtime, which
+      doesn't run on NixOS. Set the variables in
+      `mesh-llm.passthru.runtimeEnvironment` (`MESH_LLM_NATIVE_RUNTIME_BUNDLE_DIR`)
+      to use the runtimes built by Nixpkgs instead.
+    '';
+    homepage = "https://github.com/Mesh-LLM/mesh-llm/tree/main/mesh/sdk/node";
+    inherit (mesh-llm.meta) changelog;
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ kleinbem ];
+    inherit (mesh-llm.meta) platforms;
+  };
+}
