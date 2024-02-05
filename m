From: "Edmund Miller" <git@edmundmiller.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python31{1,2}Packages.pytest-workflow: init at 2.0.1
Date: Mon, 05 Feb 2024 14:12:11 +0000
Message-ID: <286496.patch.cb530375ad01@nixpkgs.nixlore.dev>
In-Reply-To: <286496@nixpkgs.nixlore.dev>
References: <286496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286496/commits/cb530375ad013f882e784160655e1bcc9118a1d1
X-GitHub-Login: edmundmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytest-workflow/default.nix               | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-workflow/default.nix

diff --git a/pkgs/development/python-modules/pytest-workflow/default.nix b/pkgs/development/python-modules/pytest-workflow/default.nix
new file mode 100644
index 000000000000..f279df55a1db
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-workflow/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  jsonschema,
+  pytest,
+  pyyaml,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-workflow";
+  version = "2.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "LUMC";
+    repo = "pytest-workflow";
+    rev = "v${version}";
+    hash = "sha256-ztR4TW41qVAnCLXPUsWaiMuD1ESL0Kvd5KAsOf8tcE0=";
+  };
+
+  build-system = [ setuptools ];
+
+  buildInputs = [ pytest ];
+
+  dependencies = [
+    jsonschema
+    pyyaml
+  ];
+
+  pythonImportsCheck = [ "pytest_workflow" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Configure workflow/pipeline tests using yaml files";
+    homepage = "https://github.com/LUMC/pytest-workflow";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ edmundmiller ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 567d083a9a21..0a1797c9bc72 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12666,6 +12666,8 @@ self: super: with self; {
 
   pytest-watch = callPackage ../development/python-modules/pytest-watch { };
 
+  pytest-workflow = callPackage ../development/python-modules/pytest-workflow { };
+
   pytest-xdist = callPackage ../development/python-modules/pytest-xdist { };
 
   pytest-xprocess = callPackage ../development/python-modules/pytest-xprocess { };
