From: "Ryota" <rytswd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kubernetes-kcp: init at 0.26.0
Date: Wed, 20 Nov 2024 02:04:51 +0000
Message-ID: <357444.patch.2d04db6ed961@nixpkgs.nixlore.dev>
In-Reply-To: <357444@nixpkgs.nixlore.dev>
References: <357444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357444/commits/2d04db6ed96192877a84903498d41326cfe65030
X-GitHub-Login: rytswd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/applications/networking/cluster/kcp/default.nix

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>

Update pkgs/applications/networking/cluster/kcp/default.nix

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>

Update pkgs/applications/networking/cluster/kcp/default.nix

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>

Move package to pkgs/by-name/ku/kubernetes-kcp

Fix format error
---
 pkgs/by-name/ku/kubernetes-kcp/package.nix | 68 ++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/ku/kubernetes-kcp/package.nix

diff --git a/pkgs/by-name/ku/kubernetes-kcp/package.nix b/pkgs/by-name/ku/kubernetes-kcp/package.nix
new file mode 100644
index 000000000000..7a5ff9afea4b
--- /dev/null
+++ b/pkgs/by-name/ku/kubernetes-kcp/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  testers,
+}:
+
+buildGoModule rec {
+  pname = "kubernetes-kcp";
+  version = "0.26.0";
+
+  src = fetchFromGitHub {
+    owner = "kcp-dev";
+    repo = "kcp";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-ZEgDeILo2weSAZgBsfR2EQyzym/I/+3P99b47E5Tfrw=";
+  };
+  vendorHash = "sha256-IONbTih48LKAiEPFNFdBkJDMI2sjHWxiqVbEJCskyio=";
+
+  subPackages = [ "cmd/kcp" ];
+
+  # TODO: The upstream has the additional version information pulled from go.mod
+  # dependencies.
+  ldflags = [
+    "-X k8s.io/client-go/pkg/version.gitCommit=unknown"
+    "-X k8s.io/client-go/pkg/version.gitTreeState=clean"
+    "-X k8s.io/client-go/pkg/version.gitVersion=v${version}"
+    # "-X k8s.io/client-go/pkg/version.gitMajor=${KUBE_MAJOR_VERSION}"
+    # "-X k8s.io/client-go/pkg/version.gitMinor=${KUBE_MINOR_VERSION}"
+    "-X k8s.io/client-go/pkg/version.buildDate=unknown"
+    "-X k8s.io/component-base/version.gitCommit=unknown"
+    "-X k8s.io/component-base/version.gitTreeState=clean"
+    "-X k8s.io/component-base/version.gitVersion=v${version}"
+    # "-X k8s.io/component-base/version.gitMajor=${KUBE_MAJOR_VERSION}"
+    # "-X k8s.io/component-base/version.gitMinor=${KUBE_MINOR_VERSION}"
+    "-X k8s.io/component-base/version.buildDate=unknown"
+  ];
+
+  # TODO: Check if this is necessary.
+  # __darwinAllowLocalNetworking = true;
+
+  nativeBuildInputs = [ installShellFiles ];
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    $out/bin/kcp completion bash > kcp.bash
+    $out/bin/kcp completion zsh > kcp.zsh
+    $out/bin/kcp completion fish > kcp.fish
+    installShellCompletion kcp.{bash,zsh,fish}
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    command = "kcp --version";
+    # NOTE: Once the go.mod version is pulled in, the version info here needs
+    # to be also updated.
+    version = "v${version}";
+  };
+
+  meta = {
+    homepage = "https://kcp.io";
+    description = "Kubernetes-like control planes for form-factors and use-cases beyond Kubernetes and container workloads";
+    mainProgram = "kcp";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      rytswd
+    ];
+  };
+}
