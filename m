From: "Gwenn Le Bihan" <gwenn.lebihan7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] issurge: init at 1.2.0
Date: Fri, 23 May 2025 13:27:25 +0000
Message-ID: <410164.patch.111db677c623@nixpkgs.nixlore.dev>
In-Reply-To: <410164@nixpkgs.nixlore.dev>
References: <410164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410164/commits/111db677c6239e09591ade093f049eb01b6f85e0
X-GitHub-Login: gwennlbh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/issurge/package.nix | 61 +++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/is/issurge/package.nix

diff --git a/pkgs/by-name/is/issurge/package.nix b/pkgs/by-name/is/issurge/package.nix
new file mode 100644
index 000000000000..a7989c973691
--- /dev/null
+++ b/pkgs/by-name/is/issurge/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  gh,
+  glab,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "issurge";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "gwennlbh";
+    repo = "issurge";
+    tag = "v${version}";
+    hash = "sha256-kpiI3WFqbQdJDXQCrjAalN7Fv4deLh0yH8+AlW+U8hI=";
+  };
+
+  build-system = [
+    python3Packages.hatchling
+  ];
+
+  dependencies = with python3Packages; [
+    docopt
+    rich
+  ];
+
+  buildInputs = [
+    gh
+    glab
+  ];
+
+  makeWrapperArgs = [
+    "--prefix PATH : ${
+      lib.makeBinPath [
+        gh
+        glab
+      ]
+    }"
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    pytest-cov
+  ];
+
+  pythonImportsCheck = [
+    "issurge"
+  ];
+
+  meta = {
+    description = "Deal with your client's feedback efficiently by creating a bunch of issues in bulk from a text file";
+    homepage = "https://github.com/gwennlbh/issurge";
+    changelog = "https://github.com/gwennlbh/issurge/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gwennlbh ];
+    mainProgram = "issurge";
+  };
+}
