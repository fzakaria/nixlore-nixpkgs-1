From: "ulic-youthlic" <ulic.youthlic@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dioxionary: init at 1.1.4
Date: Sun, 16 Mar 2025 00:23:51 +0000
Message-ID: <390260.patch.a5c0bb2639b2@nixpkgs.nixlore.dev>
In-Reply-To: <390260@nixpkgs.nixlore.dev>
References: <390260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390260/commits/a5c0bb2639b219534b8af296c1b0c1bafe2b52ae
X-GitHub-Login: ulic-youthlic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dioxionary/package.nix | 59 ++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/di/dioxionary/package.nix

diff --git a/pkgs/by-name/di/dioxionary/package.nix b/pkgs/by-name/di/dioxionary/package.nix
new file mode 100644
index 000000000000..a4de07a41b84
--- /dev/null
+++ b/pkgs/by-name/di/dioxionary/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  stdenv,
+  installShellFiles,
+  nix-update-script,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "dioxionary";
+  version = "1.1.4";
+  src = fetchFromGitHub {
+    owner = "vaaandark";
+    repo = "dioxionary";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7Kex5o518L7v5EAhlr4BGoT7LynTe5JmDU8Urn0H3vA=";
+    # enable fetchSubmodules since the tests require dictionaries from the submodules
+    fetchSubmodules = true;
+  };
+
+  cargoHash = "sha256-3Cny2OtEoevlUilL0/xtYbyHcuBsFGEFZG6EX35PL+M=";
+  useFetchCargoVendor = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
+  buildInputs = [ openssl.dev ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd dioxionary \
+      --bash <($out/bin/dioxionary completion bash) \
+      --zsh <($out/bin/dioxionary completion zsh) \
+      --fish <($out/bin/dioxionary completion fish)
+  '';
+
+  checkFlags = [
+    # skip these tests since they require internet access
+    "--skip=dict::online::test::look_up_online_by_chinese"
+    "--skip=dict::online::test::look_up_online_by_english"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Rusty stardict. Enables terminal-based word lookup and vocabulary memorization using offline or online dictionaries";
+    homepage = "https://github.com/vaaandark/dioxionary";
+    changelog = "https://github.com/vaaandark/dioxionary/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ ulic-youthlic ];
+    mainProgram = "dioxionary";
+  };
+})
