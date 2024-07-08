From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] python311Packages.deprecation-alias: init at 0.3.2
Date: Mon, 08 Jul 2024 11:31:11 +0000
Message-ID: <325516.patch.33075ca407e2@nixpkgs.nixlore.dev>
In-Reply-To: <325516@nixpkgs.nixlore.dev>
References: <325516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325516/commits/33075ca407e222cf09072642c1c19e19afe14c78
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deprecation-alias/default.nix             | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/deprecation-alias/default.nix

diff --git a/pkgs/development/python-modules/deprecation-alias/default.nix b/pkgs/development/python-modules/deprecation-alias/default.nix
new file mode 100644
index 000000000000..a40c29c6a38d
--- /dev/null
+++ b/pkgs/development/python-modules/deprecation-alias/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchFromGitHub
+, setuptools
+, deprecation
+, packaging
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "deprecation-alias";
+  version = "0.3.2";
+  pyproject = true;
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "domdfcoding";
+    repo = "deprecation-alias";
+    rev = "v${version}";
+    hash = "sha256-9kuTRjtlSwwnF8YT58Lo+hL/Y2g/IvvxrSImueVQOsk=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    deprecation
+    packaging
+  ];
+
+  pythonImportsCheck = [ "deprecation_alias" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # requires coincidence which hasn't been packaged yet
+  doCheck = false;
+
+  meta = {
+    description = "A wrapper around 'deprecation' providing support for deprecated aliases";
+    homepage = "https://github.com/domdfcoding/deprecation-alias";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 290dd77b901f..4eff888f4997 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2898,6 +2898,8 @@ self: super: with self; {
 
   deprecation = callPackage ../development/python-modules/deprecation { };
 
+  deprecation-alias = callPackage ../development/python-modules/deprecation-alias { };
+
   derpconf = callPackage ../development/python-modules/derpconf { };
 
   desktop-entry-lib = callPackage ../development/python-modules/desktop-entry-lib { };
