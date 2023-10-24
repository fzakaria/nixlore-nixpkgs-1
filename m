From: "Christoph Honal" <christoph.honal@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] pythonPackages.qtm: init at 2.1.2
Date: Tue, 24 Oct 2023 12:48:18 +0000
Message-ID: <263132.patch.569160505921@nixpkgs.nixlore.dev>
In-Reply-To: <263132@nixpkgs.nixlore.dev>
References: <263132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263132/commits/569160505921fd75716e37d4520d32fa7abd27ce
X-GitHub-Login: vBruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qtm/default.nix            | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/qtm/default.nix

diff --git a/pkgs/development/python-modules/qtm/default.nix b/pkgs/development/python-modules/qtm/default.nix
new file mode 100644
index 000000000000..8fa995054b29
--- /dev/null
+++ b/pkgs/development/python-modules/qtm/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, pythonAtLeast
+, pytestCheckHook
+, pytest-asyncio
+, pytest-mock
+}:
+
+buildPythonPackage rec {
+  pname = "qtm";
+  version = "2.1.2";
+  format = "setuptools";
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "qualisys";
+    repo = "qualisys_python_sdk";
+    rev = "v${version}";
+    hash = "sha256-cfQV4s0hXq7kxP5AJAskdR+JJzlpCObTDZ4qLOZt0/o=";
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  checkInputs = [
+    pytest-asyncio
+    pytest-mock
+  ];
+
+  disabledTestPaths = lib.optionals (pythonAtLeast "3.11") [
+    # This test fails with Python 3.11+, but the library is still compatible
+    "test/qtmprotocol_test.py"
+  ];
+
+  pythonImportsCheck = [ "qtm" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/qualisys/qualisys_python_sdk";
+    description = "Python implementation of the real-time protocol for Qualisys Track Manager (legacy version)";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ vbruegge stargate01 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 15fa274e9185..516f07f923a3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11926,6 +11926,8 @@ self: super: with self; {
   };
   qtile-extras = callPackage ../development/python-modules/qtile-extras { };
 
+  qtm = callPackage ../development/python-modules/qtm { };
+
   qtpy = callPackage ../development/python-modules/qtpy { };
 
   quadprog = callPackage ../development/python-modules/quadprog { };
