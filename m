From: "Kim Eik" <kim@heldig.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tektoncd-cli-pac: init at 0.37.0
Date: Tue, 27 May 2025 10:30:06 +0000
Message-ID: <411357.patch.1e66baf758ea@nixpkgs.nixlore.dev>
In-Reply-To: <411357@nixpkgs.nixlore.dev>
References: <411357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411357/commits/1e66baf758ea888bb7e3fe67bd81038131465bfd
X-GitHub-Login: netbrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tektoncd-cli-pac/package.nix | 62 ++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/te/tektoncd-cli-pac/package.nix

diff --git a/pkgs/by-name/te/tektoncd-cli-pac/package.nix b/pkgs/by-name/te/tektoncd-cli-pac/package.nix
new file mode 100644
index 000000000000..d205e517dcc8
--- /dev/null
+++ b/pkgs/by-name/te/tektoncd-cli-pac/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  stdenv,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "tektoncd-cli-pac";
+  version = "0.37.0";
+
+  src = fetchFromGitHub {
+    owner = "openshift-pipelines";
+    repo = "pipelines-as-code";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ti8IDslgSPTITrzjVRio1zsV92u505ySr16GfRKxtp8=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/openshift-pipelines/pipelines-as-code/pkg/params/version.Version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  subPackages = [ "cmd/tkn-pac" ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd tkn-pac \
+      --bash <($out/bin/tkn-pac completion bash) \
+      --fish <($out/bin/tkn-pac completion fish) \
+      --zsh <($out/bin/tkn-pac completion zsh)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://pipelinesascode.com";
+    changelog = "https://github.com/openshift-pipelines/pipelines-as-code/releases/tag/v${finalAttrs.version}";
+    description = "CLI for interacting with Tekton Pipelines as Code";
+    longDescription = ''
+      tkn-pac CLI Plugin – Easily manage Pipelines-as-Code repositories.
+    '';
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      netbrain
+      vdemeester
+      chmouel
+    ];
+    mainProgram = "tkn-pac";
+  };
+})
