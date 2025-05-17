From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ty: init at 0.0.1-alpha.5
Date: Sat, 17 May 2025 21:09:49 +0000
Message-ID: <408145.patch.71666466ed80@nixpkgs.nixlore.dev>
In-Reply-To: <408145@nixpkgs.nixlore.dev>
References: <408145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408145/commits/71666466ed8059614ffc39d4d7d81d270685fd45
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 73c6a4b92a8a75d6ccd04aaed6921507a8e29d7d)
---
 pkgs/by-name/ty/ty/package.nix | 88 ++++++++++++++++++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100644 pkgs/by-name/ty/ty/package.nix

diff --git a/pkgs/by-name/ty/ty/package.nix b/pkgs/by-name/ty/ty/package.nix
new file mode 100644
index 000000000000..80338e0caf61
--- /dev/null
+++ b/pkgs/by-name/ty/ty/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+
+  # nativeBuildInputs
+  installShellFiles,
+
+  buildPackages,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ty";
+  version = "0.0.1-alpha.5";
+
+  src = fetchFromGitHub {
+    owner = "astral-sh";
+    repo = "ty";
+    tag = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-F3q6IpS7dk0jISG+aREKpPxwWHO5UdSfslOnclYa0R8=";
+  };
+
+  # For Darwin platforms, remove the integration test for file notifications,
+  # as these tests fail in its sandboxes.
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    rm ${finalAttrs.cargoRoot}/crates/ty/tests/file_watching.rs
+  '';
+
+  cargoRoot = "ruff";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  cargoBuildFlags = [ "--package=ty" ];
+
+  cargoHash = "sha256-NXhO+xYHCz269jxEuiB8yMgaX21Z8wAySVl9XOc7W60=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  # `ty`'s tests use `insta-cmd`, which depends on the structure of the `target/` directory,
+  # and also fails to find the environment variable `$CARGO_BIN_EXE_ty`, which leads to tests failing.
+  # Instead, we specify the path ourselves and forgo the lookup.
+  # As the patches occur solely in test code, they have no effect on the packaged `ty` binary itself.
+  #
+  # `stdenv.hostPlatform.rust.cargoShortTarget` is taken from `cargoSetupHook`'s `installPhase`,
+  # which constructs a path as below to reference the built binary.
+  preCheck = ''
+    export CARGO_BIN_EXE_ty="$PWD"/target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/ty
+  '';
+
+  # All the packages referenced in `crates/ty/README.md`, plus `crates/ty` itself.
+  cargoTestFlags = [
+    "--package=ty" # CLI tests; file-watching tests only on Linux platforms
+    "--package=ty_python_semantic" # core type checking tests
+    "--package=ty_test" # test framework tests
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+    let
+      emulator = stdenv.hostPlatform.emulator buildPackages;
+    in
+    ''
+      installShellCompletion --cmd ty \
+        --bash <(${emulator} $out/bin/ty generate-shell-completion bash) \
+        --fish <(${emulator} $out/bin/ty generate-shell-completion fish) \
+        --zsh <(${emulator} $out/bin/ty generate-shell-completion zsh)
+    ''
+  );
+
+  passthru = {
+    updateScript = nix-update-script { extraArgs = [ "--version=unstable" ]; };
+  };
+
+  meta = {
+    description = "Extremely fast Python type checker and language server, written in Rust";
+    homepage = "https://github.com/astral-sh/ty";
+    changelog = "https://github.com/astral-sh/ty/blob/${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "ty";
+    maintainers = [ lib.maintainers.bengsparks ];
+  };
+})
