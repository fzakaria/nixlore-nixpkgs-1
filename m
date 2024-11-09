From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/34] python3Packages.ulid-py: init at 1.1.0
Date: Sat, 09 Nov 2024 20:02:29 +0000
Message-ID: <354836.patch.0478e4015834@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/0478e401583400cb9e962e56bfbfbc6dd9bf506b
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ulid-py/default.nix        | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/ulid-py/default.nix

diff --git a/pkgs/development/python-modules/ulid-py/default.nix b/pkgs/development/python-modules/ulid-py/default.nix
new file mode 100644
index 000000000000..fcda426a4198
--- /dev/null
+++ b/pkgs/development/python-modules/ulid-py/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  pytest-cov-stub,
+  pytest-mock,
+}:
+
+buildPythonPackage rec {
+  pname = "ulid-py";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ahawker";
+    repo = "ulid";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-A+Pc1fkjez6FWqj5L84115GDkeDwGKQ9GbIB95MPSlY=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+    pytest-mock
+  ];
+
+  disabledTestPaths = [
+    # We don't need to benchmark the library
+    "tests/benchmarks/test_creation.py"
+  ];
+
+  pythonImportsCheck = [ "ulid" ];
+
+  meta = {
+    description = "Universally Unique Lexicographically Sortable Identifier (ULID) in Python 3";
+    homepage = "https://github.com/ahawker/ulid";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fcac85825370..f83ca1218f9b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17468,6 +17468,8 @@ self: super: with self; {
 
   ukpostcodeparser = callPackage ../development/python-modules/ukpostcodeparser { };
 
+  ulid-py = callPackage ../development/python-modules/ulid-py { };
+
   ulid-transform = callPackage ../development/python-modules/ulid-transform { };
 
   ultraheat-api = callPackage ../development/python-modules/ultraheat-api { };
