From: "P." <d.ol.rod@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.pytest-archon: init at 0.0.6-unstable-2023-12-18
Date: Wed, 24 Jan 2024 15:34:22 +0000
Message-ID: <283526.patch.819da7de92a2@nixpkgs.nixlore.dev>
In-Reply-To: <283526@nixpkgs.nixlore.dev>
References: <283526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283526/commits/819da7de92a2ede8ebbec9e83729945ede3e1fbf
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-archon/default.nix  | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-archon/default.nix

diff --git a/pkgs/development/python-modules/pytest-archon/default.nix b/pkgs/development/python-modules/pytest-archon/default.nix
new file mode 100644
index 000000000000..5b2172c70dd3
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-archon/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, setuptools
+, setuptools-scm
+, pytest
+, pytestCheckHook
+}:
+
+buildPythonPackage {
+  pname = "pytest-archon";
+  # According to Pypi, it is 0.0.6
+  # Using the recommended naming, I get Invalid version: '0.0.6-unstable-2023-12-18'
+  version = "0.0.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jwbargsten";
+    repo = "pytest-archon";
+    rev = "ac5a8763d4fd85f2079f0b8340831fc3e70834e4";
+    hash = "sha256-ZKs7ifqgazEywszPGxkcPCf2WD2tEpEsbh8kHN/PL7s=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    pytest
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "pytest_archon" ];
+
+  meta = {
+    description = "Rule your architecture like a real developer";
+    homepage = "https://github.com/jwbargsten/pytest-archon";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ wolfangaukang ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2936cd7202a1..b54319cebace 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1451,6 +1451,8 @@ self: super: with self; {
 
   betterproto = callPackage ../development/python-modules/betterproto { };
 
+  better-exceptions = callPackage ../development/python-modules/better-exceptions { };
+
   beziers = callPackage ../development/python-modules/beziers { };
 
   bibtexparser = callPackage ../development/python-modules/bibtexparser { };
@@ -11449,6 +11451,8 @@ self: super: with self; {
 
   pytest-ansible = callPackage ../development/python-modules/pytest-ansible { };
 
+  pytest-archon = callPackage ../development/python-modules/pytest-archon { };
+
   pytest-arraydiff = callPackage ../development/python-modules/pytest-arraydiff { };
 
   pytest-astropy = callPackage ../development/python-modules/pytest-astropy { };
