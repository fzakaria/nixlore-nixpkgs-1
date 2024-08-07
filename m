From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k8s-manifest-sigstore: init at 0.5.4
Date: Wed, 07 Aug 2024 20:30:39 +0000
Message-ID: <333076.patch.af1a940b2734@nixpkgs.nixlore.dev>
In-Reply-To: <333076@nixpkgs.nixlore.dev>
References: <333076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333076/commits/af1a940b2734d3ee638ca262c7d818560709f5d6
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../k8/k8s-manifest-sigstore/package.nix      | 66 +++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/k8/k8s-manifest-sigstore/package.nix

diff --git a/pkgs/by-name/k8/k8s-manifest-sigstore/package.nix b/pkgs/by-name/k8/k8s-manifest-sigstore/package.nix
new file mode 100644
index 000000000000..17c12ad9e415
--- /dev/null
+++ b/pkgs/by-name/k8/k8s-manifest-sigstore/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  testers,
+  k8s-manifest-sigstore,
+  gitUpdater,
+}:
+
+buildGoModule rec {
+  pname = "k8s-manifest-sigstore";
+  version = "0.5.4";
+
+  src = fetchFromGitHub {
+    owner = "sigstore";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-BDBkPXDg9DruIt5f7RrpStFeuTGiOOpsb6JiKaCTOOk=";
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  vendorHash = "sha256-dIReCe+Qoq/chBrd/X5s4hucuDquvd7OTUSj0WpcIDE=";
+
+  subPackages = [ "cmd/kubectl-sigstore" ];
+
+  ldflags =
+    let
+      prefix = "github.com/sigstore/k8s-manifest-sigstore/pkg/util";
+    in
+    [
+      "-s"
+      "-w"
+      # https://github.com/sigstore/k8s-manifest-sigstore/blob/e740581a4652dd44eb65495ed071fd0258dcbeb4/Makefile#L22
+      "-X ${prefix}.buildDate=1970-01-01T00:00:00Z"
+      "-X ${prefix}.gitCommit=v${version}"
+      "-X ${prefix}.gitTreeState=clean"
+      "-X ${prefix}.GitVersion=v${version}"
+    ];
+
+  postInstall = ''
+    installShellCompletion --cmd kubectl-sigstore \
+      --bash <($out/bin/kubectl-sigstore completion bash) \
+      --fish <($out/bin/kubectl-sigstore completion fish) \
+      --zsh <($out/bin/kubectl-sigstore completion zsh)
+  '';
+
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+    tests.version = testers.testVersion {
+      package = k8s-manifest-sigstore;
+      command = "kubectl-sigstore version";
+      version = "v${version}";
+    };
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/sigstore/k8s-manifest-sigstore";
+    changelog = "https://github.com/sigstore/k8s-manifest-sigstore/releases/tag/v${version}";
+    description = "Kubectl plugin for signing Kubernetes manifest YAML files with sigstore";
+    mainProgram = "kubectl-sigstore";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ bbigras ];
+  };
+}
