From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.colcon-ros-domain-id-coordinator: init at 0.2.1
Date: Wed, 09 Apr 2025 20:51:23 +0000
Message-ID: <397484.patch.db35a5cdaa02@nixpkgs.nixlore.dev>
In-Reply-To: <397484@nixpkgs.nixlore.dev>
References: <397484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397484/commits/db35a5cdaa024753eab204fd601c905804cc2bc9
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-ros-domain-id-coordinator/default.nix

diff --git a/pkgs/development/python-modules/colcon-ros-domain-id-coordinator/default.nix b/pkgs/development/python-modules/colcon-ros-domain-id-coordinator/default.nix
new file mode 100644
index 000000000000..cf3c58ee1142
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-ros-domain-id-coordinator/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  colcon,
+  fetchFromGitHub,
+  pytestCheckHook,
+  pytest-cov,
+  pytest-repeat,
+  pytest-rerunfailures,
+  scspell,
+  setuptools,
+  writableTmpDirAsHomeHook,
+}:
+buildPythonPackage {
+  pname = "colcon-ros-domain-id-coordinator";
+  version = "0.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "colcon";
+    repo = "colcon-ros-domain-id-coordinator";
+    tag = "0.2.1";
+    hash = "sha256-8DTpixa5ZGuSOpmwoeJgxLQI+17XheLxPWcJymE0GqM=";
+  };
+  build-system = [ setuptools ];
+
+  dependencies = [
+    colcon
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov
+    pytest-repeat
+    pytest-rerunfailures
+    scspell
+    writableTmpDirAsHomeHook
+  ];
+
+  disabledTestPaths = [
+    "test/test_flake8.py"
+  ];
+
+  pythonImportsCheck = [
+    "colcon_ros_domain_id_coordinator"
+  ];
+
+  meta = {
+    description = "An extension for colcon-core to coordinate ROS_DOMAIN_ID values across multiple terminals";
+    homepage = "https://github.com/colcon/colcon-ros-domain-id-coordinator";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 52952d3da035..74d7ab6588b5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2693,6 +2693,10 @@ self: super: with self; {
 
   colcon-parallel-executor = callPackage ../development/python-modules/colcon-parallel-executor { };
 
+  colcon-ros-domain-id-coordinator =
+    callPackage ../development/python-modules/colcon-ros-domain-id-coordinator
+      { };
+
   collections-extended = callPackage ../development/python-modules/collections-extended { };
 
   collidoscope = callPackage ../development/python-modules/collidoscope { };
