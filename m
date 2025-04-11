From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cloud-provider-kind: init at 0.6.0
Date: Fri, 11 Apr 2025 13:33:52 +0000
Message-ID: <397940.patch.d05cf49610be@nixpkgs.nixlore.dev>
In-Reply-To: <397940@nixpkgs.nixlore.dev>
References: <397940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397940/commits/d05cf49610be237b07782c4c39742a9f39a4aec0
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cl/cloud-provider-kind/package.nix        | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/cl/cloud-provider-kind/package.nix

diff --git a/pkgs/by-name/cl/cloud-provider-kind/package.nix b/pkgs/by-name/cl/cloud-provider-kind/package.nix
new file mode 100644
index 000000000000..9e72d5706137
--- /dev/null
+++ b/pkgs/by-name/cl/cloud-provider-kind/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  gitUpdater,
+}:
+buildGoModule rec {
+  pname = "cloud-provider-kind";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "kubernetes-sigs";
+    repo = "cloud-provider-kind";
+    tag = "v${version}";
+    hash = "sha256-6HdP6/uUCtLyZ7vjFGB2NLqe73v/yolRTUE5s/KyIIk=";
+  };
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  vendorHash = null;
+
+  meta = {
+    description = "Load Balancer implementation for Kubernetes-in-Docker";
+    homepage = "https://github.com/kubernetes-sigs/cloud-provider-kind";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nicoo ];
+    mainProgram = "cloud-provider-kind";
+  };
+}
