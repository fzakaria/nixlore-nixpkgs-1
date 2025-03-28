From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] az-pim-cli: init at 1.6.0
Date: Fri, 28 Mar 2025 05:36:09 +0000
Message-ID: <393900.patch.e38440d5c46f@nixpkgs.nixlore.dev>
In-Reply-To: <393900@nixpkgs.nixlore.dev>
References: <393900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393900/commits/e38440d5c46fd4a0af4e1500cbbfae9d57ec1340
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/az-pim-cli/package.nix | 54 ++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/az/az-pim-cli/package.nix

diff --git a/pkgs/by-name/az/az-pim-cli/package.nix b/pkgs/by-name/az/az-pim-cli/package.nix
new file mode 100644
index 000000000000..8878135ed3e8
--- /dev/null
+++ b/pkgs/by-name/az/az-pim-cli/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  stdenv,
+  buildPackages,
+  versionCheckHook,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "az-pim-cli";
+  version = "1.6.0";
+
+  src = fetchFromGitHub {
+    owner = "netr0m";
+    repo = "az-pim-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Zi/DNTroMews4PvPCeLWSq74xWdZ22NO2VtmW91zcfs=";
+  };
+
+  vendorHash = "sha256-g4NcRNmHXS3mOtE0nbV96vFFoVzGFbAvcj/vkdXshoU=";
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+    let
+      emulator = stdenv.hostPlatform.emulator buildPackages;
+    in
+    ''
+      installShellCompletion --cmd az-pim-cli \
+        --bash <(${emulator} $out/bin/az-pim-cli completion bash) \
+        --fish <(${emulator} $out/bin/az-pim-cli completion fish) \
+        --zsh <(${emulator} $out/bin/az-pim-cli completion zsh)
+    ''
+  );
+
+  doInstallCheck = true;
+  nativeInstallCheck = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "List and activate Azure Entra ID Privileged Identity Management roles from the CLI";
+    homepage = "https://github.com/netr0m/az-pim-cli";
+    changelog = "https://github.com/netr0m/az-pim-cli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.awwpotato ];
+    mainProgram = "az-pim-cli";
+  };
+})
