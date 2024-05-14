From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] cewler: init at 1.2.0
Date: Tue, 14 May 2024 23:57:35 +0000
Message-ID: <311795.patch.335505c0e37f@nixpkgs.nixlore.dev>
In-Reply-To: <311795@nixpkgs.nixlore.dev>
References: <311795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311795/commits/335505c0e37f976d2662363a4bfc87dfe21a2922
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cewler/package.nix | 46 ++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ce/cewler/package.nix

diff --git a/pkgs/by-name/ce/cewler/package.nix b/pkgs/by-name/ce/cewler/package.nix
new file mode 100644
index 000000000000..d0a4a2b15dea
--- /dev/null
+++ b/pkgs/by-name/ce/cewler/package.nix
@@ -0,0 +1,46 @@
+{ lib
+, python3
+, fetchFromGitHub
+, gitUpdater
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "cewler";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "roys";
+    repo = "cewler";
+    rev = "v${version}";
+    hash = "sha256-nlF+B7Z1GRo3ZrGhG58c0vLcJAW+PvXT2tfFoyElw7w=";
+  };
+
+  nativeBuildInputs = with python3.pkgs; [
+    setuptools
+    wheel
+    pythonRelaxDepsHook
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    pypdf
+    rich
+    scrapy
+    tld
+    twisted
+  ];
+
+  pythonRelaxDeps = true;
+  # Tests require network access
+  doCheck = false;
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = with lib; {
+    description = "Custom Word List generator Redefined";
+    mainProgram = "cewler";
+    homepage = "https://github.com/roys/cewler";
+    license = licenses.cc-by-nc-40;
+    maintainers = with maintainers; [ emilytrau ];
+  };
+}
