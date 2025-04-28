From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python312Packages.findspark: init at 2.0.1
Date: Mon, 28 Apr 2025 12:54:56 +0000
Message-ID: <402533.patch.01ea739747b0@nixpkgs.nixlore.dev>
In-Reply-To: <402533@nixpkgs.nixlore.dev>
References: <402533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402533/commits/01ea739747b04264059adc839afb8d60bafaf51e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/findspark/default.nix      | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/findspark/default.nix

diff --git a/pkgs/development/python-modules/findspark/default.nix b/pkgs/development/python-modules/findspark/default.nix
new file mode 100644
index 000000000000..9a0e3f5ff82d
--- /dev/null
+++ b/pkgs/development/python-modules/findspark/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "findspark";
+  version = "2.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "minrk";
+    repo = "findspark";
+    tag = version;
+    hash = "sha256-/+b1Pf+ySwlv6XP1wtHx1tx4WfYdu6GuxJVQkcX3MY8=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [ "findspark" ];
+
+  # No tests
+  doCheck = false;
+
+  meta = {
+    description = "Find pyspark to make it importable";
+    homepage = "https://github.com/minrk/findspark";
+    changelog = "https://github.com/minrk/findspark/blob/${version}/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 725886628211..5613aef78020 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4900,6 +4900,8 @@ self: super: with self; {
 
   findpython = callPackage ../development/python-modules/findpython { };
 
+  findspark = callPackage ../development/python-modules/findspark { };
+
   finetuning-scheduler = callPackage ../development/python-modules/finetuning-scheduler { };
 
   fingerprints = callPackage ../development/python-modules/fingerprints { };
