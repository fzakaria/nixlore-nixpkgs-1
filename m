From: "Dan Nixon" <dan@dan-nixon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] laze: init at 0.1.35
Date: Wed, 14 May 2025 17:48:54 +0000
Message-ID: <407088.patch.7224f6300c66@nixpkgs.nixlore.dev>
In-Reply-To: <407088@nixpkgs.nixlore.dev>
References: <407088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407088/commits/7224f6300c6636843bc47df996250a0234306100
X-GitHub-Login: DanNixon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/laze/package.nix | 62 ++++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/la/laze/package.nix

diff --git a/pkgs/by-name/la/laze/package.nix b/pkgs/by-name/la/laze/package.nix
new file mode 100644
index 000000000000..7c49d7a0a941
--- /dev/null
+++ b/pkgs/by-name/la/laze/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  makeWrapper,
+  installShellFiles,
+  writableTmpDirAsHomeHook,
+  ninja,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "laze";
+  version = "0.1.35";
+
+  src = fetchFromGitHub {
+    owner = "kaspar030";
+    repo = "laze";
+    tag = finalAttrs.version;
+    hash = "sha256-/ACHYaAR9xtC7r5+bn1mXGr1eM3kV0L68+YMRIgxAsI=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-xiJz+JEF5feytwYgml+mfrarmLPntKbxCAQQvBnwAkI=";
+
+  passthru.updateScript = nix-update-script { };
+
+  nativeBuildInputs = [
+    makeWrapper
+    installShellFiles
+    writableTmpDirAsHomeHook
+  ];
+
+  postInstall =
+    ''
+      wrapProgram "$out/bin/laze" \
+        --suffix PATH : ${lib.makeBinPath [ ninja ]}
+    ''
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd laze \
+        --bash <($out/bin/laze completion --generate bash) \
+        --fish <($out/bin/laze completion --generate fish) \
+        --zsh <($out/bin/laze completion --generate zsh)
+    '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  meta = {
+    description = "Fast, declarative meta build system for C/C++/Rust projects, based on Ninja";
+    mainProgram = "laze";
+    homepage = "https://github.com/kaspar030/laze";
+    changelog = "https://github.com/kaspar030/laze/blob/${finalAttrs.version}/CHANGELOG.md";
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ dannixon ];
+  };
+})
