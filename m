From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.ourgroceries: init at 1.5.4
Date: Mon, 03 Feb 2025 02:33:35 +0000
Message-ID: <379005.patch.aafb1fbd857e@nixpkgs.nixlore.dev>
In-Reply-To: <379005@nixpkgs.nixlore.dev>
References: <379005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379005/commits/aafb1fbd857e02d9e13cdf5eef50f4be6f1d927f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ourgroceries/default.nix   | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/ourgroceries/default.nix

diff --git a/pkgs/development/python-modules/ourgroceries/default.nix b/pkgs/development/python-modules/ourgroceries/default.nix
new file mode 100644
index 000000000000..833f6072ae5b
--- /dev/null
+++ b/pkgs/development/python-modules/ourgroceries/default.nix
@@ -0,0 +1,41 @@
+{
+  aiohttp,
+  beautifulsoup4,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "ourgroceries";
+  version = "1.5.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ljmerza";
+    repo = "py-our-groceries";
+    tag = version;
+    hash = "sha256-tlgctQvbR2YzM6Q1A/P1i40LSt4/2hsetlDeO07RBPE=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    beautifulsoup4
+  ];
+
+  pythonImportsCheck = [ "ourgroceries" ];
+
+  # tests require credentials
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/ljmerza/py-our-groceries/releases/tag/${src.tag}";
+    description = "Unofficial Python Wrapper for Our Groceries";
+    homepage = "https://github.com/ljmerza/py-our-groceries";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d366c45cd051..f5a79f0b2636 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9958,6 +9958,8 @@ self: super: with self; {
 
   ots-python = callPackage ../development/python-modules/ots-python { };
 
+  ourgroceries = callPackage ../development/python-modules/ourgroceries { };
+
   outcome = callPackage ../development/python-modules/outcome { };
 
   outdated = callPackage ../development/python-modules/outdated { };
