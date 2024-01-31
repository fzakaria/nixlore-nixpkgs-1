From: "Alex Kireeff" <alexkireeff@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] * added pettingzoo
Date: Wed, 31 Jan 2024 23:44:14 +0000
Message-ID: <285389.patch.1f76fe068926@nixpkgs.nixlore.dev>
In-Reply-To: <285389@nixpkgs.nixlore.dev>
References: <285389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285389/commits/1f76fe0689267d8829eb8b064ca886e016a23779
X-GitHub-Login: alexkireeff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pettingzoo/default.nix     | 75 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 77 insertions(+)
 create mode 100644 pkgs/development/python-modules/pettingzoo/default.nix

diff --git a/pkgs/development/python-modules/pettingzoo/default.nix b/pkgs/development/python-modules/pettingzoo/default.nix
new file mode 100644
index 000000000000..80f955199a94
--- /dev/null
+++ b/pkgs/development/python-modules/pettingzoo/default.nix
@@ -0,0 +1,75 @@
+{ lib
+, buildPythonPackage
+, chess
+, fetchFromGitHub
+, gymnasium
+, numpy
+, pillow
+, pybox2d
+, pygame
+, pymunk
+, pytest-cov
+, pytest-markdown-docs
+, pytest-xdist
+, pytestCheckHook
+, rlcard
+, scipy
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "pettingzoo";
+  version = "1.24.3";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "Farama-Foundation";
+    repo = "pettingzoo";
+    rev = "refs/tags/${version}";
+    hash = "sha256-TVM4MrA4W6AIWEdBIecI85ahJAAc21f27OzCxSpOoZU=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    gymnasium
+    numpy
+  ];
+
+  pythonImportsCheck = [
+    "pettingzoo"
+  ];
+
+  nativeCheckInputs = [
+    chess
+    pillow
+    pybox2d
+    pygame
+    pymunk
+    pytest-cov
+    pytest-markdown-docs
+    pytest-xdist
+    pytestCheckHook
+    rlcard
+    scipy
+  ];
+
+  disabledTestPaths = [
+    # These tests need to write on the filesystem.
+    "test/pickle_test.py"
+
+    # These tests need all the environments to work.
+    "test/all_parameter_combs_test.py"
+    "test/unwrapped_test.py"
+    "test/wrapper_test.py"
+  ];
+
+  meta = with lib; {
+    description = "Gymnasium for multi-agent reinforcement learning.";
+    homepage = "https://github.com/Farama-Foundation/PettingZoo";
+    license = licenses.mit;
+    maintainers = with maintainers; [ alexkireeff ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 936a349f974a..055bb71e0548 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9202,6 +9202,8 @@ self: super: with self; {
 
   pescea = callPackage ../development/python-modules/pescea { };
 
+  pettingzoo = callPackage ../development/python-modules/pettingzoo { };
+
   pex = callPackage ../development/python-modules/pex { };
 
   pexif = callPackage ../development/python-modules/pexif { };
