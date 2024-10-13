From: "Robert Krahn" <robert.krahn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kubectl-graph: init at 0.7.0
Date: Sun, 13 Oct 2024 15:51:38 +0000
Message-ID: <348297.patch.9b7877aa1fc7@nixpkgs.nixlore.dev>
In-Reply-To: <348297@nixpkgs.nixlore.dev>
References: <348297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348297/commits/9b7877aa1fc7b61d4803d995eed207f54af10a5a
X-GitHub-Login: rksm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubectl-graph/package.nix | 28 +++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/ku/kubectl-graph/package.nix

diff --git a/pkgs/by-name/ku/kubectl-graph/package.nix b/pkgs/by-name/ku/kubectl-graph/package.nix
new file mode 100644
index 000000000000..f0bbb4906e91
--- /dev/null
+++ b/pkgs/by-name/ku/kubectl-graph/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+
+buildGoModule rec {
+  pname = "kubectl-graph";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "steveteuber";
+    repo = "kubectl-graph";
+    rev = "v${version}";
+    hash = "sha256-5N1eC8J0nHEgFUCHEn5b3kUDj6MWejouQBKkdJKsaAo=";
+  };
+
+  vendorHash = "sha256-fvn+CoOyMRjsIemMRXitMjTlbbhjrlDIHu398b4/ZZ0=";
+
+  meta = {
+    description = "Kubectl plugin to visualize Kubernetes resources and relationships";
+    homepage = "https://github.com/steveteuber/kubectl-graph";
+    changelog = "https://github.com/steveteuber/kubectl-graph/releases/tag/v${version}";
+    mainProgram = "kubectl-graph";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.rksm ];
+  };
+}
