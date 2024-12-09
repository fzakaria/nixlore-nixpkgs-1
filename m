From: =?utf-8?q?Viorel-C=C4=83t=C4=83lin_R=C4=83pi=C8=9Beanu?= <rapiteanu.catalin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zephyr-test-management: init at 0.2.1
Date: Mon, 09 Dec 2024 19:07:51 +0000
Message-ID: <363689.patch.29d54e56a49d@nixpkgs.nixlore.dev>
In-Reply-To: <363689@nixpkgs.nixlore.dev>
References: <363689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363689/commits/29d54e56a49d4d72c04d9d47f0577b85fdf01b77
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python module that wraps all Zephyr Test Management variants for
all versions (cloud and server).
---
 .../zephyr-test-management/default.nix        | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/zephyr-test-management/default.nix

diff --git a/pkgs/development/python-modules/zephyr-test-management/default.nix b/pkgs/development/python-modules/zephyr-test-management/default.nix
new file mode 100644
index 000000000000..4a4482207813
--- /dev/null
+++ b/pkgs/development/python-modules/zephyr-test-management/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  requests,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "zephyr-test-management";
+  version = "0.2.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "zephyr_test_management";
+    inherit version;
+    hash = "sha256-bzRtiDoNbMfUKeHgVVomcX+RHaY2D0gAsWFuGahykVE=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ requests ];
+
+  # No tests in archive
+  doCheck = false;
+
+  pythonImportsCheck = [ "zephyr" ];
+
+  meta = {
+    homepage = "https://github.com/Steinhagen/zephyr-test-management";
+    description = "Wrappers for both Zephyr Scale and Zephyr Squad (TM4J) REST APIs";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ rapiteanu ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fecbbeecaa84..b76466f705be 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18286,6 +18286,8 @@ self: super: with self; {
 
   zephyr-python-api = callPackage ../development/python-modules/zephyr-python-api { };
 
+  zephyr-test-management = callPackage ../development/python-modules/zephyr-test-management { };
+
   zeroc-ice = callPackage ../development/python-modules/zeroc-ice { };
 
   zeroconf = callPackage ../development/python-modules/zeroconf { };
