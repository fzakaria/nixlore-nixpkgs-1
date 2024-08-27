From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.idasen-ha: init at 2.6.2
Date: Tue, 27 Aug 2024 20:35:01 +0000
Message-ID: <337793.patch.5c82f4d9355d@nixpkgs.nixlore.dev>
In-Reply-To: <337793@nixpkgs.nixlore.dev>
References: <337793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337793/commits/5c82f4d9355d4e900595aded155bd404b1f8d27e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/idasen-ha/default.nix      | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/idasen-ha/default.nix

diff --git a/pkgs/development/python-modules/idasen-ha/default.nix b/pkgs/development/python-modules/idasen-ha/default.nix
new file mode 100644
index 000000000000..2c93133cf6ad
--- /dev/null
+++ b/pkgs/development/python-modules/idasen-ha/default.nix
@@ -0,0 +1,41 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  idasen,
+  lib,
+  pytest-asyncio,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "idasen-ha";
+  version = "2.6.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "abmantis";
+    repo = "idasen-ha";
+    rev = "refs/tags/${version}";
+    hash = "sha256-lqqSx4jxQVq2pjVv9lvaX6nNK6OqtMjPqOtLMLpVMUU=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ idasen ];
+
+  pythonImportsCheck = [ "idasen_ha" ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/abmantis/idasen-ha/releases/tag/${version}";
+    description = "Home Assistant helper lib for the IKEA Idasen Desk integration";
+    homepage = "https://github.com/abmantis/idasen-ha";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index adf16544281c..dc8e53b991b7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5884,6 +5884,8 @@ self: super: with self; {
 
   idasen = callPackage ../development/python-modules/idasen { };
 
+  idasen-ha = callPackage ../development/python-modules/idasen-ha { };
+
   icoextract = toPythonModule (pkgs.icoextract.override {
     python3Packages = self;
   });
