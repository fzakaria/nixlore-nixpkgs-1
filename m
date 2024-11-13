From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] python312Packages.catkin-tools: init at 0.9.4
Date: Wed, 13 Nov 2024 09:09:03 +0000
Message-ID: <355629.patch.dd5d1a9cbce7@nixpkgs.nixlore.dev>
In-Reply-To: <355629@nixpkgs.nixlore.dev>
References: <355629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355629/commits/dd5d1a9cbce70077f8d6e3fb3509816dc5237008
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/catkin-tools/default.nix   | 79 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/development/python-modules/catkin-tools/default.nix

diff --git a/pkgs/development/python-modules/catkin-tools/default.nix b/pkgs/development/python-modules/catkin-tools/default.nix
new file mode 100644
index 000000000000..3e4a5039f6f8
--- /dev/null
+++ b/pkgs/development/python-modules/catkin-tools/default.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  catkin-tools,
+  setuptools,
+  osrf-pycommon,
+  pyyaml,
+  catkin-pkg,
+  mock,
+  pytestCheckHook,
+  nix-update-script,
+  testers,
+}:
+
+buildPythonPackage rec {
+  pname = "catkin-tools";
+  version = "0.9.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "catkin";
+    repo = "catkin_tools";
+    tag = version;
+    hash = "sha256-8OQbN58zaCbxg/TEGJGwbBsfmSfpN+jjT7zf1eG2Dnc=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    osrf-pycommon
+    pyyaml
+    catkin-pkg
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+    mock
+  ];
+
+  pythonImportsCheck = [ "catkin_tools" ];
+
+  disabledTestPaths = [
+    # Has duplicate basenames which causes issues
+    "tests/system"
+    # Can't find flake8 even when installed. Also not necessary to test functionality.
+    "tests/test_code_format.py"
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      versionTest = testers.testVersion {
+        package = catkin-tools;
+        command = "HOME=$(mktemp -d) catkin --version";
+        version = version;
+      };
+      helpTest = testers.runCommand {
+        name = "catkin-tools";
+        script = ''
+          HOME=$(mktemp -d) catkin --help
+          touch $out
+        '';
+        nativeBuildInputs = [ catkin-tools ];
+      };
+    };
+  };
+
+  meta = {
+    description = "Command line tools for working with catkin";
+    homepage = "https://catkin-tools.readthedocs.io/";
+    mainProgram = "catkin";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      pandapip1
+      lopsided98
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 495b15272e94..3934894cf319 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2117,6 +2117,8 @@ self: super: with self; {
 
   catkin-pkg = callPackage ../development/python-modules/catkin-pkg { };
 
+  catkin-tools = callPackage ../development/python-modules/catkin-tools { };
+
   catppuccin = callPackage ../development/python-modules/catppuccin { };
 
   cattrs = callPackage ../development/python-modules/cattrs { };
