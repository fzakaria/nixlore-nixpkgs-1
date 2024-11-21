From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.crochet: init at 2.1.1
Date: Thu, 21 Nov 2024 14:56:54 +0000
Message-ID: <357919.patch.1519ccc296b4@nixpkgs.nixlore.dev>
In-Reply-To: <357919@nixpkgs.nixlore.dev>
References: <357919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357919/commits/1519ccc296b457a4e2e11a1290de9a98cb33b614
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/crochet/default.nix        | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/crochet/default.nix

diff --git a/pkgs/development/python-modules/crochet/default.nix b/pkgs/development/python-modules/crochet/default.nix
new file mode 100644
index 000000000000..92422757e8c3
--- /dev/null
+++ b/pkgs/development/python-modules/crochet/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchPypi,
+  setuptools,
+  versioneer,
+  configparser,
+  twisted,
+  wrapt,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "crochet";
+  version = "2.1.1";
+
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-fs5p3hzo5j/8CvjiMx7E64mNke1Ccar6TMw5hSO4HPk=";
+  };
+
+  # Remove vendored versioneer
+  postPatch = ''
+    rm versioneer.py
+  '';
+
+  build-system = [
+    setuptools
+    versioneer
+  ];
+
+  dependencies = [
+    twisted
+    wrapt
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = pname;
+
+  meta = with lib; {
+    description = "Library that makes it easier to use Twisted from regular blocking code";
+    homepage = "https://github.com/itamarst/crochet";
+    changelog = "https://github.com/itamarst/crochet/blob/${version}/docs/news.rst";
+    license = licenses.mit;
+    maintainers = with maintainers; [ erictapen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9e898838e9c6..f72fe86f7459 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2688,6 +2688,8 @@ self: super: with self; {
 
   criticality-score = callPackage ../development/python-modules/criticality-score { };
 
+  crochet = callPackage ../development/python-modules/crochet { };
+
   crocoddyl = toPythonModule (pkgs.crocoddyl.override {
     pythonSupport = true;
     python3Packages = self;
