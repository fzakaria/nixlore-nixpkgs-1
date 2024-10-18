From: "jakob" <jak.gerhardt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kubectl-fuzzy: init at 1.9.0
Date: Fri, 18 Oct 2024 20:07:56 +0000
Message-ID: <349623.patch.86739c1a92c6@nixpkgs.nixlore.dev>
In-Reply-To: <349623@nixpkgs.nixlore.dev>
References: <349623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349623/commits/86739c1a92c60d9d09632310e404ace46d585b9e
X-GitHub-Login: DrRuhe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubectl-fuzzy/package.nix | 39 +++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ku/kubectl-fuzzy/package.nix

diff --git a/pkgs/by-name/ku/kubectl-fuzzy/package.nix b/pkgs/by-name/ku/kubectl-fuzzy/package.nix
new file mode 100644
index 000000000000..80a383d0ade5
--- /dev/null
+++ b/pkgs/by-name/ku/kubectl-fuzzy/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  kubectl-fuzzy,
+  testers,
+}:
+
+buildGoModule rec {
+  pname = "kubectl-fuzzy";
+  version = "1.9.0";
+
+  src = fetchFromGitHub {
+    owner = "d-kuro";
+    repo = "kubectl-fuzzy";
+    rev = "v${version}";
+    hash = "sha256-sqFP0PDu4nFn9hONpqvyc2I5BtpsDuJfkVdz4Ae43fw=";
+  };
+
+  vendorHash = "sha256-0cXT0x19s57q1ocLJvE0zlw4ce+hdW+KXwTTXQvD72c=";
+
+  CGO_ENABLED = 0;
+
+  subPackages = [ "cmd/kubectl-fuzzy" ];
+
+  passthru.tests.version = testers.testVersion {
+    package = kubectl-fuzzy;
+    command = "kubectl-fuzzy version || true"; # mask non-zero return code if no kubeconfig present
+    version = "v${version}";
+  };
+
+  meta = {
+    description = "Use fzf-like fuzzy finder to search Kubernetes resources.";
+    mainProgram = "kubectl-fuzzy";
+    homepage = "https://github.com/d-kuro/kubectl-fuzzy";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.DrRuhe ];
+  };
+}
