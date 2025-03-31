From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.tnefparse: init at 1.4.0
Date: Mon, 31 Mar 2025 19:15:50 +0000
Message-ID: <394986.patch.365f29bf5fed@nixpkgs.nixlore.dev>
In-Reply-To: <394986@nixpkgs.nixlore.dev>
References: <394986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394986/commits/365f29bf5fed252659f3ca4d150df2144fb00c8e
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tnefparse/default.nix      | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/tnefparse/default.nix

diff --git a/pkgs/development/python-modules/tnefparse/default.nix b/pkgs/development/python-modules/tnefparse/default.nix
new file mode 100644
index 000000000000..0317777cc0fb
--- /dev/null
+++ b/pkgs/development/python-modules/tnefparse/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  setuptools,
+
+  compressed-rtf,
+
+  pytestCheckHook,
+  pytest-console-scripts,
+}:
+
+buildPythonPackage rec {
+  pname = "tnefparse";
+  version = "1.4.0";
+
+  pyproject = true;
+  build-system = [ setuptools ];
+
+  src = fetchFromGitHub {
+    owner = "koodaamo";
+    repo = "tnefparse";
+    tag = version;
+    hash = "sha256-t2ouuuy6fzwb6SZNpxeGSleL/11SgTT8Ce28/ST1glw=";
+  };
+
+  optional-dependencies = {
+    compressed-rtf = [ compressed-rtf ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-console-scripts
+
+    # tests always require this.
+    compressed-rtf
+  ];
+
+  disabledTests = [
+    # ensures there's a "optional argument" in the CLI usage, and its output has changed since.
+    "test_help_is_printed"
+  ];
+
+  pythonImportsCheck = [ "tnefparse" ];
+
+  meta = {
+    description = "TNEF decoding library written in python, without external dependencies";
+    homepage = "https://github.com/koodaamo/tnefparse";
+    changelog = "https://github.com/koodaamo/tnefparse/releases/tag/${version}";
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [
+      flokli
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 547981297dc2..ed5a3926f847 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17191,6 +17191,8 @@ self: super: with self; {
 
   tmb = callPackage ../development/python-modules/tmb { };
 
+  tnefparse = callPackage ../development/python-modules/tnefparse { };
+
   todoist = callPackage ../development/python-modules/todoist { };
 
   todoist-api-python = callPackage ../development/python-modules/todoist-api-python { };
