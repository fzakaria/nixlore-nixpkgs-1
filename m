From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/49] python312Packages.pyvicare-neo: init at 0.3.0
Date: Sun, 01 Sep 2024 02:37:00 +0000
Message-ID: <338722.patch.8430312facb9@nixpkgs.nixlore.dev>
In-Reply-To: <338722@nixpkgs.nixlore.dev>
References: <338722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338722/commits/8430312facb9e7913c2a9ddfe92cf5b276ef7422
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyvicare-neo/default.nix   | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyvicare-neo/default.nix

diff --git a/pkgs/development/python-modules/pyvicare-neo/default.nix b/pkgs/development/python-modules/pyvicare-neo/default.nix
new file mode 100644
index 000000000000..5980fca223f2
--- /dev/null
+++ b/pkgs/development/python-modules/pyvicare-neo/default.nix
@@ -0,0 +1,43 @@
+{
+  authlib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  poetry-core,
+  pytestCheckHook,
+  requests,
+  types-requests,
+}:
+
+buildPythonPackage rec {
+  pname = "pyvicare-neo";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "CFenner";
+    repo = "PyViCare";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-QjFrBf58uM5OProKsesyY43MuE1MnIVIVqs5rWUTmes=";
+  };
+
+  build-system = [ poetry-core ];
+
+  propagatedBuildInputs = [
+    authlib
+    requests
+    types-requests
+  ];
+
+  pythonImportsCheck = [ "PyViCare" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    changelog = "https://github.com/CFenner/PyViCare/releases/tag/v${version}";
+    description = "Library to communicate with the Viessmann ViCare API";
+    homepage = "https://github.com/CFenner/PyViCare";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c084ca5a4249..7cedba6de5d6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12942,6 +12942,8 @@ self: super: with self; {
 
   pyvicare = callPackage ../development/python-modules/pyvicare { };
 
+  pyvicare-neo = callPackage ../development/python-modules/pyvicare-neo { };
+
   pyvirtualdisplay = callPackage ../development/python-modules/pyvirtualdisplay { };
 
   pyvis = callPackage ../development/python-modules/pyvis { };
