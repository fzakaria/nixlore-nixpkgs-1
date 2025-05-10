From: "Marco Santonastaso" <marco@santonastaso.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/59] conduktor-ctl: init at 0.4.0
Date: Sat, 10 May 2025 08:36:46 +0000
Message-ID: <405825.patch.b5e8ee3b3abf@nixpkgs.nixlore.dev>
In-Reply-To: <405825@nixpkgs.nixlore.dev>
References: <405825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405825/commits/b5e8ee3b3abf2f1af37eef75d62fdaf582f488fa
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conduktor-ctl/package.nix | 60 +++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/co/conduktor-ctl/package.nix

diff --git a/pkgs/by-name/co/conduktor-ctl/package.nix b/pkgs/by-name/co/conduktor-ctl/package.nix
new file mode 100644
index 000000000000..2b5cd8832535
--- /dev/null
+++ b/pkgs/by-name/co/conduktor-ctl/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  stdenv,
+  versionCheckHook,
+}:
+buildGoModule rec {
+  pname = "conduktor-ctl";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "conduktor";
+    repo = "ctl";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-NNhaYBhLCCVXBbZKKefPRk1CD8GQm98FvChgeHvPDKs=";
+  };
+
+  vendorHash = "sha256-kPCBzLU6aH6MNlKZcKKFcli99ZmdOtPV5+5gxPs5GH4=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [ "-X github.com/conduktor/ctl/utils.version=${version}" ];
+
+  checkPhase = ''
+    go test ./...
+  '';
+
+  postInstall =
+    ''
+      mv $out/bin/ctl $out/bin/conduktor
+    ''
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd conduktor \
+        --bash <($out/bin/conduktor completion bash) \
+        --fish <($out/bin/conduktor completion fish) \
+        --zsh <($out/bin/conduktor completion zsh)
+    '';
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  versionCheckProgram = "${placeholder "out"}/bin/conduktor";
+
+  versionCheckProgramArg = "version";
+
+  meta = {
+    description = "CLI tool to interact with the Conduktor Console and Gateway";
+    mainProgram = "conduktor";
+    homepage = "https://github.com/conduktor/ctl";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      conduktorbot
+      marnas
+    ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
