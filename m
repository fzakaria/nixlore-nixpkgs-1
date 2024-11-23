From: "Vincent Haupert" <vincent.haupert@yaxi.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] codecov-cli: init at 9.1.1
Date: Sat, 23 Nov 2024 16:39:42 +0000
Message-ID: <358490.patch.d377d2b0a509@nixpkgs.nixlore.dev>
In-Reply-To: <358490@nixpkgs.nixlore.dev>
References: <358490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358490/commits/d377d2b0a509cf67c5005053516b668e19ebd7bb
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codecov-cli/package.nix | 44 +++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/co/codecov-cli/package.nix

diff --git a/pkgs/by-name/co/codecov-cli/package.nix b/pkgs/by-name/co/codecov-cli/package.nix
new file mode 100644
index 000000000000..63f7a7ce0457
--- /dev/null
+++ b/pkgs/by-name/co/codecov-cli/package.nix
@@ -0,0 +1,44 @@
+{
+  fetchPypi,
+  lib,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "codecov-cli";
+  version = "9.1.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-jaljYA2x2nZUOn9vy/CdtxfGjQKHtrtY13WmBdsICTA=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  pythonRelaxDeps = [
+    "httpx"
+    "responses"
+    "tree-sitter"
+  ];
+
+  dependencies = with python3Packages; [
+    click
+    httpx
+    ijson
+    pyyaml
+    regex
+    responses
+    test-results-parser
+    tree-sitter
+  ];
+
+  meta = {
+    description = "Codecov Command Line Interface";
+    homepage = "https://github.com/codecov/codecov-cli";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ veehaitch ];
+  };
+}
