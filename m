From: "Peter Pentchev" <roam@ringlet.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.typedload: init at 2.37
Date: Wed, 07 May 2025 19:46:45 +0000
Message-ID: <405037.patch.0f9707085d65@nixpkgs.nixlore.dev>
In-Reply-To: <405037@nixpkgs.nixlore.dev>
References: <405037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405037/commits/0f9707085d655e1fc51539fb1f0264e5ac48767d
X-GitHub-Login: ppentchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/typedload/default.nix      | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/typedload/default.nix

diff --git a/pkgs/development/python-modules/typedload/default.nix b/pkgs/development/python-modules/typedload/default.nix
new file mode 100644
index 000000000000..59946718f5c1
--- /dev/null
+++ b/pkgs/development/python-modules/typedload/default.nix
@@ -0,0 +1,45 @@
+{
+  attrs,
+  buildPythonPackage,
+  fetchFromGitea,
+  lib,
+  pytestCheckHook,
+  python,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "typedload";
+  version = "2.37";
+  pyproject = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "ltworf";
+    repo = pname;
+    rev = version;
+    hash = "sha256-H7w2+yVsQPnvVD8Ro/Ibx5gECm/odF7ssV26JrXkN6w=";
+  };
+
+  build-system = [ setuptools ];
+
+  preBuild = "python3 gensetup.py --pyproject.toml; rm -rf perftest;";
+
+  nativeCheckInputs = [
+    attrs
+    pytestCheckHook
+  ];
+  disabledTestPaths =
+    [ ]
+    ++ lib.optionals (python.pythonOlder "3.10") [ "tests/test_orunion.py" ]
+    ++ lib.optionals (python.pythonOlder "3.12") [ "tests/test_typealias.py" ];
+
+  pythonImportsCheck = [ "typedload" ];
+
+  meta = with lib; {
+    homepage = "https://ltworf.github.io/typedload/";
+    description = "Load and dump json-like data into typed data structures";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ ppentchev ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6aac78daecee..2e7526c20e5a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18095,6 +18095,8 @@ self: super: with self; {
 
   typed-settings = callPackage ../development/python-modules/typed-settings { };
 
+  typedload = callPackage ../development/python-modules/typedload { };
+
   typedunits = callPackage ../development/python-modules/typedunits { };
 
   typeguard = callPackage ../development/python-modules/typeguard { };
