From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] python312Packages.py-madvr2: init at 1.6.29
Date: Mon, 12 Aug 2024 21:35:27 +0000
Message-ID: <334241.patch.e5d572be2b84@nixpkgs.nixlore.dev>
In-Reply-To: <334241@nixpkgs.nixlore.dev>
References: <334241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334241/commits/e5d572be2b84096a94c359f528a70b829c53b3c2
X-GitHub-Login: iplusplus42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/py-madvr2/default.nix      | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/py-madvr2/default.nix

diff --git a/pkgs/development/python-modules/py-madvr2/default.nix b/pkgs/development/python-modules/py-madvr2/default.nix
new file mode 100644
index 000000000000..1018978cd338
--- /dev/null
+++ b/pkgs/development/python-modules/py-madvr2/default.nix
@@ -0,0 +1,41 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pytest-asyncio,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "py-madvr2";
+  version = "1.6.29";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "iloveicedgreentea";
+    repo = "py-madvr";
+    rev = "refs/tags/${version}";
+    hash = "sha256-ibgmUpHSmOr5glSZPIJXTBDlEnQoWtmJzmEGsggQxnk=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "madvr" ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  # https://github.com/iloveicedgreentea/py-madvr/issues/12
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/iloveicedgreentea/py-madvr/releases/tag/${version}";
+    description = "Control MadVR Envy over IP";
+    homepage = "https://github.com/iloveicedgreentea/py-madvr";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9c61aad1c16e..355b5b610d0f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10922,6 +10922,8 @@ self: super: with self; {
 
   py-dormakaba-dkey = callPackage ../development/python-modules/py-dormakaba-dkey { };
 
+  py-madvr2 = callPackage ../development/python-modules/py-madvr2 { };
+
   py-nightscout = callPackage ../development/python-modules/py-nightscout { };
 
   py-partiql-parser = callPackage ../development/python-modules/py-partiql-parser { };
