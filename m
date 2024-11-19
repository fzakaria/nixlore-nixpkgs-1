From: "Benjamin Manuel" <ben@benmanuel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copacetic: init at 0.9.0
Date: Tue, 19 Nov 2024 21:56:06 +0000
Message-ID: <357407.patch.08239ae70716@nixpkgs.nixlore.dev>
In-Reply-To: <357407@nixpkgs.nixlore.dev>
References: <357407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357407/commits/08239ae70716a9d11d13a3ea73f405b2e6a4289c
X-GitHub-Login: bmanuel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copacetic/package.nix | 68 +++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/co/copacetic/package.nix

diff --git a/pkgs/by-name/co/copacetic/package.nix b/pkgs/by-name/co/copacetic/package.nix
new file mode 100644
index 000000000000..188f3341b9b3
--- /dev/null
+++ b/pkgs/by-name/co/copacetic/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  installShellFiles,
+  versionCheckHook,
+}:
+buildGoModule rec {
+  pname = "copacetic";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "project-copacetic";
+    repo = "copacetic";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-hvSbjkqrd//thUex2It31Z4Vrj1u07WEAQFAnWiPo6M=";
+  };
+
+  vendorHash = "sha256-eefYbB88wXQME8ehm/ieVBtOmmtxHkZSsjE05yeQ7Gw=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  CGO_ENABLED = "0";
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/project-copacetic/copacetic/pkg/version.GitVersion=${version}"
+    "-X main.version=${version}"
+  ];
+
+  checkFlags =
+    let
+      # Skip tests that require network access
+      skippedTests = [
+        "TestNewClient/custom_buildkit_addr"
+        "TestPatch"
+        "TestPlugins/docker.io"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
+
+  postInstall =
+    ''
+      mv $out/bin/copacetic $out/bin/copa
+    ''
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd copa \
+        --bash <($out/bin/copa completion bash) \
+        --fish <($out/bin/copa completion fish) \
+        --zsh <($out/bin/copa completion zsh)
+    '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://project-copacetic.github.io/copacetic/";
+    description = "Tool for directly patching vulnerabilities in container images";
+    license = lib.licenses.asl20;
+    mainProgram = "copa";
+    maintainers = with lib.maintainers; [ bmanuel ];
+  };
+}
