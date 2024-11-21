From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python312Packages.schematics: init at 2.1.1
Date: Thu, 21 Nov 2024 16:58:11 +0000
Message-ID: <357939.patch.c0230c6c5c09@nixpkgs.nixlore.dev>
In-Reply-To: <357939@nixpkgs.nixlore.dev>
References: <357939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357939/commits/c0230c6c5c091f84b5dfadcf9b95a9e2fd3e2539
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/schematics/default.nix     | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/schematics/default.nix

diff --git a/pkgs/development/python-modules/schematics/default.nix b/pkgs/development/python-modules/schematics/default.nix
new file mode 100644
index 000000000000..fbef7daab49b
--- /dev/null
+++ b/pkgs/development/python-modules/schematics/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  setuptools,
+  mo-installer,
+
+  pytestCheckHook,
+  python-dateutil,
+  mock,
+  pymongo,
+  coverage,
+}:
+let
+  version = "2.1.1";
+
+  src = fetchFromGitHub {
+    owner = "schematics";
+    repo = "schematics";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-jclKcX/4QbRCuWKdKq97Wo3q10Rbkt7/R8AJQTwnwVk=";
+  };
+in
+buildPythonPackage {
+  pname = "schematics";
+  inherit version src;
+  pyproject = true;
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "'pytest-runner'," ""
+  '';
+
+  build-system = [
+    setuptools
+    mo-installer
+  ];
+
+  pythonImportsCheck = [ "schematics" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    python-dateutil
+    mock
+    pymongo
+    coverage
+  ];
+
+  meta = {
+    description = "Python Data Structures for Humans";
+    homepage = "https://schematics.readthedocs.io/";
+    changelog = "https://github.com/s-ball/mo_installer/blob/${src.rev}/HISTORY.rst";
+    license = with lib.licenses; [ bsd3 ];
+    maintainers = with lib.maintainers; [ pluiedev ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ee06dd91bc14..7b60728aa9d8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14228,6 +14228,8 @@ self: super: with self; {
 
   schema-salad = callPackage ../development/python-modules/schema-salad { };
 
+  schematics = callPackage ../development/python-modules/schematics { };
+
   schemdraw = callPackage ../development/python-modules/schemdraw { };
 
   schiene = callPackage ../development/python-modules/schiene { };
