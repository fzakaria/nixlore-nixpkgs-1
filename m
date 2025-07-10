From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pyprojectize: init at 1a6
Date: Thu, 10 Jul 2025 11:16:41 +0000
Message-ID: <424021.patch.5d87f9e393d2@nixpkgs.nixlore.dev>
In-Reply-To: <424021@nixpkgs.nixlore.dev>
References: <424021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424021/commits/5d87f9e393d21055fe6869b1e4b9c969af1612d7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool to convert a RPM spec file from %py3_build etc. macros to pyproject

https://github.com/hroncok/pyprojectize
---
 pkgs/by-name/py/pyprojectize/package.nix | 41 ++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/py/pyprojectize/package.nix

diff --git a/pkgs/by-name/py/pyprojectize/package.nix b/pkgs/by-name/py/pyprojectize/package.nix
new file mode 100644
index 000000000000..018963f2a6fc
--- /dev/null
+++ b/pkgs/by-name/py/pyprojectize/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "pyprojectize";
+  version = "1a6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "hroncok";
+    repo = "pyprojectize";
+    tag = version;
+    hash = "sha256-NW74IoGdghtX2Wlxocosx8zb3Htfqq6zN9iNpICdffs=";
+  };
+
+  build-system = with python3.pkgs; [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = with python3.pkgs; [
+    packaging
+    specfile
+  ];
+
+  nativeCheckInputs = with python3.pkgs; [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "pyprojectize" ];
+
+  meta = {
+    description = "Tool to convert a RPM spec file from %py3_build etc. macros to pyproject";
+    homepage = "https://github.com/hroncok/pyprojectize";
+    changelog = "https://github.com/hroncok/pyprojectize/releases/tag/${src.tag}";
+    license = lib.licenses.mit0;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "pyprojectize";
+  };
+}
