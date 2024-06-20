From: "Ethan Rooke" <ethan@roo.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pytask: init at 0.5.1
Date: Thu, 20 Jun 2024 17:30:35 +0000
Message-ID: <321304.patch.aef583fa260c@nixpkgs.nixlore.dev>
In-Reply-To: <321304@nixpkgs.nixlore.dev>
References: <321304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321304/commits/aef583fa260ca9a8b043ef321b317c5172a04f29
X-GitHub-Login: erooke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytask/default.nix         | 85 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 87 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytask/default.nix

diff --git a/pkgs/development/python-modules/pytask/default.nix b/pkgs/development/python-modules/pytask/default.nix
new file mode 100644
index 000000000000..260b9634b311
--- /dev/null
+++ b/pkgs/development/python-modules/pytask/default.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchFromGitHub,
+  hatchling,
+  hatch-vcs,
+  attrs,
+  click,
+  click-default-group,
+  networkx,
+  optree,
+  packaging,
+  pluggy,
+  rich,
+  sqlalchemy,
+  universal-pathlib,
+  pytestCheckHook,
+  nbmake,
+  pexpect,
+  pytest-xdist,
+  syrupy,
+  git,
+  tomli,
+}:
+buildPythonPackage rec {
+  pname = "pytask";
+  version = "0.5.1";
+  pyproject = true;
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "pytask-dev";
+    repo = "pytask";
+    rev = "v${version}";
+    hash = "sha256-b+sS+l0Rp5bb8Dh6UBv3xHYTYKFp3dD5AuLqxB3n6Go=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = [
+    attrs
+    click
+    click-default-group
+    networkx
+    optree
+    packaging
+    pluggy
+    rich
+    sqlalchemy
+    universal-pathlib
+  ] ++ lib.optionals (pythonOlder "3.11") [ tomli ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    git
+    nbmake
+    pexpect
+    pytest-xdist
+    syrupy
+  ];
+
+  # The test suite runs the installed command for e2e tests
+  preCheck = ''
+    export PATH="$PATH:$out/bin";
+  '';
+
+  disabledTests = [
+    # This accesses the network
+    "test_download_file"
+    # Racy
+    "test_more_nested_pytree_and_python_node_as_return_with_names"
+  ];
+
+  meta = with lib; {
+    description = "Workflow management system that facilitates reproducible data analyses";
+    homepage = "https://github.com/pytask-dev/pytask";
+    changelog = "https://github.com/pytask-dev/pytask/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ erooke ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ae8070db1bb9..929db7d2531c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10412,6 +10412,8 @@ self: super: with self; {
 
   pysyncthru = callPackage ../development/python-modules/pysyncthru { };
 
+  pytask = callPackage ../development/python-modules/pytask { };
+
   pytest-mockito = callPackage ../development/python-modules/pytest-mockito { };
 
   pytest-pudb = callPackage ../development/python-modules/pytest-pudb { };
