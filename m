From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ansible-lint: 24.12.2 -> 25.2.1
Date: Mon, 14 Apr 2025 22:58:43 +0000
Message-ID: <398705.patch.4c9acd05a67d@nixpkgs.nixlore.dev>
In-Reply-To: <398705@nixpkgs.nixlore.dev>
References: <398705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398705/commits/4c9acd05a67dea18c2862586c6a7d6283e65a800
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansible-lint/package.nix | 49 ++++++++++++------------
 1 file changed, 25 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/an/ansible-lint/package.nix b/pkgs/by-name/an/ansible-lint/package.nix
index aacb554af567..0b730c94d4d1 100644
--- a/pkgs/by-name/an/ansible-lint/package.nix
+++ b/pkgs/by-name/an/ansible-lint/package.nix
@@ -1,37 +1,34 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchPypi,
   ansible,
+  writableTmpDirAsHomeHook,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "ansible-lint";
-  version = "24.12.2";
-  format = "pyproject";
+  version = "25.2.1";
+  pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "ansible_lint";
-    hash = "sha256-9jYwnE5/ck/BpUTfUpxMI1T1TPNe3hHXUDZq+xFYpGQ=";
+    hash = "sha256-7Esfz6i+8T9Uf+76IupoZN79kCs6Jn749MU0GXb0X/E=";
   };
 
   postPatch = ''
     # it is fine if lint tools are missing
     substituteInPlace conftest.py \
-      --replace "sys.exit(1)" ""
+      --replace-fail "sys.exit(1)" ""
   '';
 
-  nativeBuildInputs = with python3.pkgs; [
+  build-system = with python3Packages; [
     setuptools
     setuptools-scm
   ];
 
-  pythonRelaxDeps = [
-    "ruamel.yaml"
-  ];
-
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3Packages; [
     # https://github.com/ansible/ansible-lint/blob/master/.config/requirements.in
     ansible-core
     ansible-compat
@@ -48,20 +45,24 @@ python3.pkgs.buildPythonApplication rec {
     yamllint
   ];
 
+  pythonRelaxDeps = [ "ruamel.yaml" ];
+
   # tests can't be easily run without installing things from ansible-galaxy
   doCheck = false;
 
-  nativeCheckInputs = with python3.pkgs; [
-    flaky
-    pytest-xdist
-    pytestCheckHook
-  ];
+  nativeCheckInputs =
+    with python3Packages;
+    [
+      flaky
+      pytest-xdist
+      pytestCheckHook
+    ]
+    ++ [
+      writableTmpDirAsHomeHook
+      ansible
+    ];
 
   preCheck = ''
-    # ansible wants to write to $HOME and crashes if it can't
-    export HOME=$(mktemp -d)
-    export PATH=$PATH:${lib.makeBinPath [ ansible ]}
-
     # create a working ansible-lint executable
     export PATH=$PATH:$PWD/src/ansiblelint
     ln -rs src/ansiblelint/__main__.py src/ansiblelint/ansible-lint
@@ -88,12 +89,12 @@ python3.pkgs.buildPythonApplication rec {
 
   makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ ansible ]}" ];
 
-  meta = with lib; {
+  meta = {
     description = "Best practices checker for Ansible";
     mainProgram = "ansible-lint";
     homepage = "https://github.com/ansible/ansible-lint";
     changelog = "https://github.com/ansible/ansible-lint/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ sengaya ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sengaya ];
   };
 }
