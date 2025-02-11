From: "Charlie Egan" <charlieegan3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opa-envoy-plugin: init at 1.1.0-envoy-1
Date: Tue, 11 Feb 2025 15:36:44 +0000
Message-ID: <381198.patch.3a142c5ca1af@nixpkgs.nixlore.dev>
In-Reply-To: <381198@nixpkgs.nixlore.dev>
References: <381198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381198/commits/3a142c5ca1afe303e97db1cdd8934da61a3ad0b7
X-GitHub-Login: charlieegan3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opa-envoy-plugin/package.nix | 82 ++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/op/opa-envoy-plugin/package.nix

diff --git a/pkgs/by-name/op/opa-envoy-plugin/package.nix b/pkgs/by-name/op/opa-envoy-plugin/package.nix
new file mode 100644
index 000000000000..07df9758c624
--- /dev/null
+++ b/pkgs/by-name/op/opa-envoy-plugin/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+
+  enableWasmEval ? false,
+}:
+
+assert
+  enableWasmEval && stdenv.hostPlatform.isDarwin
+  -> builtins.throw "building with wasm on darwin is failing in nixpkgs";
+
+buildGoModule rec {
+  pname = "opa-envoy-plugin";
+  version = "1.1.0-envoy-1";
+
+  src = fetchFromGitHub {
+    owner = "open-policy-agent";
+    repo = "opa-envoy-plugin";
+    tag = "v${version}";
+    hash = "sha256-IGB3m3xXZnDs8Vb38MYnS01yt/Nk3jHiPn+QjrPIfuQ=";
+  };
+
+  vendorHash = null;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  subPackages = [ "./cmd/opa-envoy-plugin" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/open-policy-agent/opa/v1/version.Version=${version}"
+  ];
+
+  tags = lib.optional enableWasmEval (
+    builtins.trace (
+      "Warning: enableWasmEval breaks reproducability, "
+      + "ensure you need wasm evaluation. "
+      + "`opa build` does not need this feature."
+    ) "opa_wasm"
+  );
+
+  checkPhase = ''
+    go test -v $(go list ./.../ | grep -v 'vendor')
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/opa-envoy-plugin --help
+    $out/bin/opa-envoy-plugin version
+    $out/bin/opa-envoy-plugin version | grep "Version: ${version}"
+
+    ${lib.optionalString enableWasmEval ''
+      # If wasm is enabled verify it works
+      $out/bin/opa eval -t wasm 'trace("hello from wasm")'
+    ''}
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    mainProgram = "opa";
+    homepage = "https://www.openpolicyagent.org/docs/latest/envoy-introduction/";
+    changelog = "https://github.com/open-policy-agent/opa-envoy-plugin/blob/v${version}/CHANGELOG.md";
+    description = "A plugin to enforce OPA policies with Envoy";
+    longDescription = ''
+      OPA-Envoy extends OPA with a gRPC server that implements the Envoy
+      External Authorization API. You can use this version of OPA to enforce
+      fine-grained, context-aware access control policies with Envoy without
+      modifying your microservice.
+    '';
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      charlieegan3
+    ];
+  };
+}
