From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.mergecal: init at 0.5.0
Date: Fri, 28 Feb 2025 13:37:04 +0000
Message-ID: <385801.patch.56d7ffe96dc1@nixpkgs.nixlore.dev>
In-Reply-To: <385801@nixpkgs.nixlore.dev>
References: <385801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385801/commits/56d7ffe96dc1f556d11ce53207f2d41263e88d83
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mergecal/default.nix       | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/mergecal/default.nix

diff --git a/pkgs/development/python-modules/mergecal/default.nix b/pkgs/development/python-modules/mergecal/default.nix
new file mode 100644
index 000000000000..25d038f02b36
--- /dev/null
+++ b/pkgs/development/python-modules/mergecal/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  icalendar,
+  rich,
+  typer,
+  x-wr-timezone,
+  pytestCheckHook,
+  pytest-cov-stub,
+}:
+
+buildPythonPackage rec {
+  pname = "mergecal";
+  version = "0.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mergecal";
+    repo = "python-mergecal";
+    tag = "v${version}";
+    hash = "sha256-Je3gFREu97Ycofszhr6pKOCiK76oBuzb3ji4LAf5aE8=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    icalendar
+    rich
+    typer
+    x-wr-timezone
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+  ];
+
+  pythonImportChecks = [ "mergecal" ];
+
+  meta = {
+    homepage = "https://mergecal.readthedocs.io/en/latest/";
+    changelog = "https://github.com/mergecal/python-mergecal/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ erictapen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 391b9ced629c..8f71f8bf0b3a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8288,6 +8288,8 @@ self: super: with self; {
 
   merge3 = callPackage ../development/python-modules/merge3 { };
 
+  mergecal = callPackage ../development/python-modules/mergecal { };
+
   mergedb = callPackage ../development/python-modules/mergedb { };
 
   mergedeep = callPackage ../development/python-modules/mergedeep { };
