From: "Michael Rowland" <michael@mikansystems.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kubectl-slice: init at 1.4.2
Date: Thu, 17 Apr 2025 04:05:43 +0000
Message-ID: <399375.patch.aad059a6f6b9@nixpkgs.nixlore.dev>
In-Reply-To: <399375@nixpkgs.nixlore.dev>
References: <399375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399375/commits/aad059a6f6b96727c412db49aecc8c6298d0e781
X-GitHub-Login: mikansoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubectl-slice/package.nix | 28 +++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/ku/kubectl-slice/package.nix

diff --git a/pkgs/by-name/ku/kubectl-slice/package.nix b/pkgs/by-name/ku/kubectl-slice/package.nix
new file mode 100644
index 000000000000..68d4ef60b9b9
--- /dev/null
+++ b/pkgs/by-name/ku/kubectl-slice/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildGo124Module,
+  fetchFromGitHub,
+}:
+
+buildGo124Module rec {
+  pname = "kubectl-slice";
+  version = "1.4.2";
+
+  src = fetchFromGitHub {
+    owner = "patrickdappollonio";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-C9YxMP9MCKJXh3wQ1JoilpzI3nIH3LnsTeVPMzri5h8=";
+  };
+
+  vendorHash = "sha256-Lly8gGLkpBAT+h1TJNkt39b5CCrn7xuVqrOjl7RWX7w=";
+
+  meta = {
+    description = "Split multiple Kubernetes files into smaller files with ease.";
+    mainProgram = "kubectl-slice";
+    homepage = "https://github.com/patrickdappollonio/kubectl-slice";
+    changelog = "https://github.com/patrickdappollonio/kubectl-slice/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mikansoro ];
+  };
+}
