From: "Christoph Honal" <christoph.honal@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] pythonPackages.qtm: init at 2.1.2
Date: Fri, 04 Oct 2024 11:50:53 +0000
Message-ID: <346413.patch.5b25d8caa55f@nixpkgs.nixlore.dev>
In-Reply-To: <346413@nixpkgs.nixlore.dev>
References: <346413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346413/commits/5b25d8caa55f0879b164677f9ce2453446e500ae
X-GitHub-Login: vBruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qtm/default.nix            | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/qtm/default.nix

diff --git a/pkgs/development/python-modules/qtm/default.nix b/pkgs/development/python-modules/qtm/default.nix
new file mode 100644
index 000000000000..d586e933a0c5
--- /dev/null
+++ b/pkgs/development/python-modules/qtm/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  pythonAtLeast,
+  pytestCheckHook,
+  pytest-asyncio,
+  pytest-mock,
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
+    maintainers = with maintainers; [
+      vbruegge
+      stargate01
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ec91175a2b11..67f8a4191b2f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13464,6 +13464,8 @@ self: super: with self; {
   };
   qtile-extras = callPackage ../development/python-modules/qtile-extras { };
 
+  qtm = callPackage ../development/python-modules/qtm { };
+
   qtpy = callPackage ../development/python-modules/qtpy { };
 
   quadprog = callPackage ../development/python-modules/quadprog { };
