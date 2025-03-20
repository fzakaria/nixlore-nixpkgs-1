From: "Silvio Ankermann" <silvio@booq.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openstack-rs: init at 0.10.0
Date: Thu, 20 Mar 2025 19:50:14 +0000
Message-ID: <391649.patch.3c6a660329bc@nixpkgs.nixlore.dev>
In-Reply-To: <391649@nixpkgs.nixlore.dev>
References: <391649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391649/commits/3c6a660329bc3a6b667963bec0a0e6ce064d6745
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openstack-rs/package.nix | 48 ++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/op/openstack-rs/package.nix

diff --git a/pkgs/by-name/op/openstack-rs/package.nix b/pkgs/by-name/op/openstack-rs/package.nix
new file mode 100644
index 000000000000..54ba07dbecb0
--- /dev/null
+++ b/pkgs/by-name/op/openstack-rs/package.nix
@@ -0,0 +1,48 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  installShellFiles,
+  versionCheckHook,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "openstack-rs";
+  version = "0.10.0";
+  src = fetchFromGitHub {
+    owner = "gtema";
+    repo = "openstack";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NDiqIhpKP7iGEAgAnaBekqjjWM7KqZPpdtPu/mEp1NU=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-S4FivjHkWC5tA1l4cheJsTECRfv8zyQbR88BqCeKFuc=";
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd osc \
+      --bash <($out/bin/osc completion bash) \
+      --fish <($out/bin/osc completion fish) \
+      --zsh <($out/bin/osc completion zsh)
+  '';
+
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "OpenStack CLI and TUI implemented in Rust";
+    homepage = "https://github.com/gtema/openstack";
+    changelog = "https://github.com/gtema/openstack/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ lykos153 ];
+    mainProgram = "osc";
+  };
+})
