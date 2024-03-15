From: "peterparser" <massimo.schembri18@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] (kwokctl): init at v0.5.1
Date: Fri, 15 Mar 2024 16:20:02 +0000
Message-ID: <296188.patch.3b3abeba5d97@nixpkgs.nixlore.dev>
In-Reply-To: <296188@nixpkgs.nixlore.dev>
References: <296188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296188/commits/3b3abeba5d9726c1dae1af0175c98af3fd4974e7
X-GitHub-Login: peterparser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix            |  6 ++++
 pkgs/development/tools/kwokctl/default.nix | 41 ++++++++++++++++++++++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/tools/kwokctl/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 337629c1ef37..a3229e6542eb 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15055,6 +15055,12 @@
     githubId = 722550;
     name = "Peter Hoeg";
   };
+  peterparser = {
+    email = "massimo.schembri18@gmail.com";
+    github = "peterparser";
+    githubId = 32139342;
+    name = "peterparser";
+  };
   peterromfeldhk = {
     email = "peter.romfeld.hk@gmail.com";
     github = "peterromfeldhk";
diff --git a/pkgs/development/tools/kwokctl/default.nix b/pkgs/development/tools/kwokctl/default.nix
new file mode 100644
index 000000000000..30a8831167eb
--- /dev/null
+++ b/pkgs/development/tools/kwokctl/default.nix
@@ -0,0 +1,41 @@
+{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
+
+buildGoModule rec {
+  pname = "kwokctl";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    rev = "v${version}";
+    owner = "kubernetes-sigs";
+    repo = "kwok";
+    sha256 = "sha256-BTlg9zg3S1fwG6Gb4PYAcnlgPNC8sGkP1K9wYmuOPmU=";
+  };
+
+  vendorHash = "sha256-Wr7MZ2LLxKE84wmItEnJj8LhxMca4rooadiv4ubx/38=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  subPackages = ["cmd/kwokctl" ];
+
+  CGO_ENABLED = 0;
+
+  ldflags = [ "-s" "-w" ];
+
+  doCheck = false;
+
+  postInstall = ''
+    installShellCompletion --cmd kwokctl \
+      --bash <($out/bin/kwokctl completion bash) \
+      --fish <($out/bin/kwokctl completion fish) \
+      --zsh <($out/bin/kwokctl completion zsh)
+  '';
+
+  meta = with lib; {
+    description = "Kubernetes WithOut Kubelet - Simulates thousands of Nodes and Clusters. ";
+    homepage = "https://github.com/kubernetes-sigs/kwok";
+    maintainers = with maintainers; [ peterparser ];
+    license = licenses.asl20;
+    mainProgram = "kwokctl";
+  };
+}
+
