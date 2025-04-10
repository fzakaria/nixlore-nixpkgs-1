From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.colcon-notification: init at 0.3.0
Date: Thu, 10 Apr 2025 09:51:19 +0000
Message-ID: <397636.patch.ebd02c0cb508@nixpkgs.nixlore.dev>
In-Reply-To: <397636@nixpkgs.nixlore.dev>
References: <397636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397636/commits/ebd02c0cb50878a9ee94b12086a2d67bb43bafae
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../colcon-notification/default.nix           | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-notification/default.nix

diff --git a/pkgs/development/python-modules/colcon-notification/default.nix b/pkgs/development/python-modules/colcon-notification/default.nix
new file mode 100644
index 000000000000..688348b52857
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-notification/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  colcon,
+  notify2,
+  pytestCheckHook,
+  scspell,
+  setuptools,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage rec {
+  pname = "colcon-notification";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "colcon";
+    repo = "colcon-notification";
+    tag = version;
+    hash = "sha256-78LruNk3KlHFgwujSbnbkjC24IN6jGnfRN+qdjvZh+k=";
+  };
+  build-system = [ setuptools ];
+  dependencies = [
+    colcon
+    notify2
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    scspell
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [
+    "colcon_notification"
+  ];
+
+  disabledTestPaths = [
+    # Linting/formatting tests are not relevant and would require extra dependencies
+    "test/test_flake8.py"
+  ];
+
+  meta = {
+    description = "Extension for colcon-core to provide status notifications";
+    homepage = "https://github.com/colcon/colcon-notification";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a8cd8cf40b74..b158c2b21768 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2667,6 +2667,8 @@ self: super: with self; {
 
   colcon-defaults = callPackage ../development/python-modules/colcon-defaults { };
 
+  colcon-notification = callPackage ../development/python-modules/colcon-notification { };
+
   collections-extended = callPackage ../development/python-modules/collections-extended { };
 
   collidoscope = callPackage ../development/python-modules/collidoscope { };
